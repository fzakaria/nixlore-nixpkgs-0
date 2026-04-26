From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2026.3.3 -> 2026.4.0
Date: Sun, 26 Apr 2026 13:05:34 +0000
Message-ID: <510390.c4322090001@nixpkgs.nixlore.dev>
In-Reply-To: <510390@nixpkgs.nixlore.dev>
References: <510390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510390#issuecomment-4322090001
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work fine for me locally: `pkgs/by-name/es/esphome/platformio-binary-reference.patch`
```patch
diff --git a/esphome/platformio_api.py b/esphome/platformio_api.py
index fc21977f..e5059f1d 100644
--- a/esphome/platformio_api.py
+++ b/esphome/platformio_api.py
@@ -63,7 +63,7 @@ def run_platformio_cli(*args, **kwargs) -> str | int:
     os.environ.setdefault("PYTHONWARNINGS", "ignore::SyntaxWarning")
     # Increase uv retry count to handle transient network errors (default is 3)
     os.environ.setdefault("UV_HTTP_RETRIES", "10")
-    cmd = [sys.executable, "-m", "esphome.platformio_runner"] + list(args)
+    cmd = ["platformio"] + list(args)

     return run_external_process(*cmd, **kwargs)
```
Build output
```
❯ sudo -u esphome nix shell ./.#esphome -c esphome compile /var/lib/esphome/esp32-blinker.yaml
warning: Git tree '/tmp/nixpkgs-test' is dirty
INFO ESPHome 2026.4.1
INFO Reading configuration /var/lib/esphome/esp32-blinker.yaml...
WARNING The 'custom_components' folder is deprecated and will be removed in 2026.6.0. Please use 'external_components' instead. See https://esphome.io/components/external_components.html for more information.
INFO Generating C++ source...
INFO Setting CONFIG_LWIP_MAX_SOCKETS to 12 (TCP=6 [api=3, captive_portal=3], UDP=3 [captive_portal=1, mdns=2], TCP_LISTEN=3 [api=1, ota=1, web_server_base=1])
INFO Deleting /var/lib/esphome/.esphome/build/esp32-blinker/.pioenvs/esp32-blinker/CMakeCache.txt
INFO Compiling app... Build path: /var/lib/esphome/.esphome/build/esp32-blinker
Processing esp32-blinker (board: esp32-s3-devkitc-1; framework: arduino, espidf; platform: https://github.com/pioarduino/platform-espressif32/releases/download/55.03.38-1/platform-espressif32.zip)
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Verbose mode can be enabled via `-v, --verbose` option
CONFIGURATION: https://docs.platformio.org/page/boards/espressif32/esp32-s3-devkitc-1.html
PLATFORM: Espressif 32 (55.3.38) > Espressif ESP32-S3-DevKitC-1-N8 (8 MB QD, No PSRAM)
HARDWARE: ESP32S3 240MHz, 320KB RAM, 4MB Flash
DEBUG: Current (esp-builtin) On-board (esp-builtin) External (cmsis-dap, esp-bridge, esp-prog, esp-prog-2, iot-bus-jtag, jlink, minimodule, olimex-arm-usb-ocd, olimex-arm-usb-ocd-h, olimex-arm-usb-tiny-h, olimex-jtag-tiny, tumpa)
PACKAGES:
 - contrib-piohome @ 3.4.4
 - framework-arduinoespressif32 @ 3.3.8
 - framework-arduinoespressif32-libs @ 5.5.4
 - framework-espidf @ 3.50504.0 (5.5.4)
 - tool-cmake @ 4.0.3
 - tool-esp-rom-elfs @ 2024.10.11
 - tool-esptoolpy @ 5.2.0
 - tool-ninja @ 1.13.1
 - tool-scons @ 4.40801.0 (4.8.1)
 - tool-xtensa-esp-elf-gdb @ 16.3.0+20250913
 - toolchain-xtensa-esp-elf @ 14.2.0+20260121
Using Python 3.13.12 environment at: /var/lib/esphome/.platformio/penv/.espidf-5.5.4
Reading CMake configuration...
LDF: Library Dependency Finder -> https://bit.ly/configure-pio-ldf
LDF Modes: Finder ~ off, Compatibility ~ strict
Found 47 compatible libraries
Scanning dependencies...
Dependency Graph
|-- noise-c @ 0.1.11
|-- NeoPixelBus @ 2.8.0
Building in release mode
Retrieving maximum program size .pioenvs/esp32-blinker/firmware.elf
Checking size .pioenvs/esp32-blinker/firmware.elf
Advanced Memory Usage is available via "PlatformIO Home > Project Inspect"
RAM:   [=         ]  12.5% (used 41112 bytes from 327680 bytes)
Flash: [=====     ]  51.8% (used 950231 bytes from 1835008 bytes)
================================================================================================ [SUCCESS] Took 12.62 seconds ================================================================================================
INFO Build Info: config_hash=0x5df7d01c build_time_str=2026-04-21 15:41:23 +0200
INFO Successfully compiled program.
```
