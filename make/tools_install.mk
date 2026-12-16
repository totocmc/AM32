# rules to download and install the tools for windows and linux

# download location for tools
WINDOWS_TOOLS=https://firmware.ardupilot.org/Tools/AM32-tools/windows-tools.zip
LINUX_TOOLS=https://firmware.ardupilot.org/Tools/AM32-tools/linux-tools.tar.gz
MACOS_TOOLS=https://firmware.ardupilot.org/Tools/AM32-tools/macos-tools.tar.gz
MACOS_ARM64_XPACK_URL=https://github.com/xpack-dev-tools/arm-none-eabi-gcc-xpack/releases/download/v$(MACOS_XPACK_ARM64_VERSION)/xpack-arm-none-eabi-gcc-$(MACOS_XPACK_ARM64_VERSION)-darwin-arm64.tar.gz

ifeq ($(OS),Windows_NT)

arm_sdk_install:
	@echo Installing windows tools
	@echo downloading windows-tools.zip
	@powershell -Command "& { (New-Object System.Net.WebClient).DownloadFile('$(WINDOWS_TOOLS)', 'windows-tools.zip') }"
	@echo unpacking windows-tools.zip
	@powershell -Command "Expand-Archive -Path windows-tools.zip -Force -DestinationPath ."
	@echo windows tools install done

else
# MacOS and Linux
UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Darwin)

arm_sdk_install:
	@echo Installing macos tools
	@if [ "$$(uname -m)" = "arm64" ]; then \
		echo downloading xpack-arm-none-eabi-gcc-$(MACOS_XPACK_ARM64_VERSION) for Apple Silicon; \
		mkdir -p tools/macos; \
		wget -O tools/macos/xpack-arm-none-eabi-gcc-$(MACOS_XPACK_ARM64_VERSION)-darwin-arm64.tar.gz "$(MACOS_ARM64_XPACK_URL)"; \
		tar -C tools/macos -xzf tools/macos/xpack-arm-none-eabi-gcc-$(MACOS_XPACK_ARM64_VERSION)-darwin-arm64.tar.gz; \
		rm -f tools/macos/xpack-arm-none-eabi-gcc-$(MACOS_XPACK_ARM64_VERSION)-darwin-arm64.tar.gz; \
	else \
		wget $(MACOS_TOOLS); \
		tar xzf macos-tools.tar.gz; \
	fi
	@echo macos tools install done

else

arm_sdk_install:
	@echo Installing linux tools
	@wget $(LINUX_TOOLS)
	@tar xzf linux-tools.tar.gz
	@echo linux tools install done

endif
endif
