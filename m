From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Fri, 28 Aug 2026 15:55:11 +0000
Message-ID: <549709.c5454699605@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5454699605
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jf-uu I cannot reproduce the failure on my machines, neither NixOS nor nix-darwin. I used the same YAML you posted

NixOS log
```
[nix-shell:~/.cache/nixpkgs-review/pr-549709]$ results/esphome-x86_64-linux/bin/esphome compile ~/esphome-example.yaml
INFO ESPHome 2026.8.0
INFO Reading configuration /home/karl/esphome-example.yaml...
INFO Core config or version changed, cleaning build files...
INFO Generating C++ source...
INFO Compiling app... Build path: /home/karl/.esphome/build/example
INFO Discovering available ESP-IDF components...
INFO Checking ESP-IDF 5.5.5 framework ...
INFO Downloading ESP-IDF 5.5.5 framework ...
Downloading: [============================================================] 100% Done...
INFO Extracting ESP-IDF 5.5.5 framework ...
Extracting: [============================================================] 100% Done...
INFO Patched /home/karl/.cache/esphome/idf/frameworks/5.5.5/tools/tools.json to skip installing tools ESPHome does not use (openocd, gdb, ULP toolchains).
INFO Installing ESP-IDF 5.5.5 framework ...
INFO Downloading cmake@3.30.2 (1/4) ...
Downloading: [============================================================] 100% Done...
INFO Downloading ninja@1.12.1 (2/4) ...
Downloading: [============================================================] 100% Done...
INFO Downloading riscv32-esp-elf@esp-14.2.0_20260121 (3/4) ...
Downloading: [============================================================] 100% Done...
INFO Downloading esp-rom-elfs@20241011 (4/4) ...
Downloading: [============================================================] 100% Done...
Updating /home/karl/.cache/esphome/idf/idf-env.json
Selected targets are: esp32c6
Current system platform: linux-amd64
Installing tools: cmake, ninja, riscv32-esp-elf, esp-rom-elfs
Installing cmake@3.30.2
file cmake-3.30.2-linux-x86_64.tar.gz is already downloaded
Extracting /home/karl/.cache/esphome/idf/dist/cmake-3.30.2-linux-x86_64.tar.gz to /home/karl/.cache/esphome/idf/tools/cmake/3.30.2
Installing ninja@1.12.1
file ninja-linux-v1.12.1.zip is already downloaded
Extracting /home/karl/.cache/esphome/idf/dist/ninja-linux-v1.12.1.zip to /home/karl/.cache/esphome/idf/tools/ninja/1.12.1
Installing riscv32-esp-elf@esp-14.2.0_20260121
file riscv32-esp-elf-14.2.0_20260121-x86_64-linux-gnu.tar.xz is already downloaded
Extracting /home/karl/.cache/esphome/idf/dist/riscv32-esp-elf-14.2.0_20260121-x86_64-linux-gnu.tar.xz to /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121
Installing esp-rom-elfs@20241011
file esp-rom-elfs-20241011.tar.gz is already downloaded
Extracting /home/karl/.cache/esphome/idf/dist/esp-rom-elfs-20241011.tar.gz to /home/karl/.cache/esphome/idf/tools/esp-rom-elfs/20241011
INFO Checking ESP-IDF 5.5.5 Python environment ...
INFO Downloading constraints file for ESP-IDF 5.5 ...
INFO Installing ESP-IDF 5.5.5 Python dependencies ...
Executing action: reconfigure
Running cmake in directory /home/karl/.esphome/build/example/build
Executing "cmake -G Ninja -DPYTHON_DEPS_CHECKED=1 -DPYTHON=/home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python -DESP_PLATFORM=1 -DSDKCONFIG=/home/karl/.esphome/build/example/sdkconfig.example -DCCACHE_ENABLE=0 /home/karl/.esphome/build/example"...
-- Found Git: /nix/store/8yjpgadavqdwphcd2kw4dfvxmgdp5sb3-git-2.55.0/bin/git (found version "2.55.0")
-- Component directory /home/karl/.cache/esphome/idf/frameworks/5.5.5/components/esp_blockdev does not contain a CMakeLists.txt file. No component will be added
-- Minimal build - OFF
-- The C compiler identification is GNU 14.2.0
-- The CXX compiler identification is GNU 14.2.0
-- The ASM compiler identification is GNU
-- Found assembler: /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-gcc
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Building ESP-IDF components for target esp32c6
-- Project sdkconfig file /home/karl/.esphome/build/example/sdkconfig.example
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Found Python3: /home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python (found version "3.14.7") found components: Interpreter
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test C_COMPILER_SUPPORTS_WFORMAT_SIGNEDNESS
-- Performing Test C_COMPILER_SUPPORTS_WFORMAT_SIGNEDNESS - Success
-- USING O3
-- App "example" version: 2026.8.0
-- Configuring done (3.9s)
-- Generating done (0.6s)
-- Build files have been written to: /home/karl/.esphome/build/example/build
INFO Regenerating CMakeLists.txt with discovered components...
Executing action: all (aliases: build)
Running ninja in directory /home/karl/.esphome/build/example/build
Executing "ninja all"...
[1/2] Re-running CMake...
-- Component directory /home/karl/.cache/esphome/idf/frameworks/5.5.5/components/esp_blockdev does not contain a CMakeLists.txt file. No component will be added
-- Minimal build - OFF
-- Building ESP-IDF components for target esp32c6
-- Project sdkconfig file /home/karl/.esphome/build/example/sdkconfig.example
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- USING O3
-- App "example" version: 2026.8.0
-- Configuring done (3.2s)
-- Generating done (0.5s)
-- Build files have been written to: /home/karl/.esphome/build/example/build
[12/1099] Generating ../../partition_table/partition-table.bin
Partition table binary generated. Contents:
*******************************************************************************
# ESP-IDF Partition Table
# Name, Type, SubType, Offset, Size, Flags
otadata,data,ota,0x9000,8K,
phy_init,data,phy,0xb000,4K,
app0,app,ota_0,0x10000,1792K,
app1,app,ota_1,0x1d0000,1792K,
nvs,data,nvs,0x390000,448K,
*******************************************************************************
[1065/1099] Building CXX object esp-idf/src/CMakeFiles/__idf_src.dir/esphome/components/esp32/crash_handler.cpp.obj
/home/karl/.esphome/build/example/src/esphome/components/esp32/crash_handler.cpp:302:20: warning: 'const char* esphome::esp32::get_exception_type()' defined but not used [-Wunused-function]
  302 | static const char *get_exception_type() {
      |                    ^~~~~~~~~~~~~~~~~~
[1070/1099] Performing configure step for 'bootloader'
-- Found Git: /nix/store/8yjpgadavqdwphcd2kw4dfvxmgdp5sb3-git-2.55.0/bin/git (found version "2.55.0")
-- Component directory /home/karl/.cache/esphome/idf/frameworks/5.5.5/components/esp_blockdev does not contain a CMakeLists.txt file. No component will be added
-- Minimal build - OFF
-- The C compiler identification is GNU 14.2.0
-- The CXX compiler identification is GNU 14.2.0
-- The ASM compiler identification is GNU
-- Found assembler: /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-gcc
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /home/karl/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could not use 'git describe' to determine PROJECT_VER.
-- Building ESP-IDF components for target esp32c6
-- Project sdkconfig file /home/karl/.esphome/build/example/sdkconfig.example
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Bootloader project name: "bootloader" version: 1
-- Configuring done (6.2s)
-- Generating done (0.3s)
-- Build files have been written to: /home/karl/.esphome/build/example/build/bootloader
[121/122] Generating binary image from built executable
esptool.py v4.12.0
Creating esp32c6 image...
Merged 2 ELF sections
Successfully created esp32c6 image.
Generated /home/karl/.esphome/build/example/build/bootloader/bootloader.bin
[122/122] cd /home/karl/.esphome/build/example/build/bootloader/esp-idf/esptool_py && /home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python /home/karl/.cache/...f/frameworks/5.5.5/components/partition_table/check_sizes.py --offset 0x8000 bootloader 0x0 /home/karl/.esphome/build/example/build/bootloader/bootloader.bin
Bootloader binary size 0x5660 bytes. 0x29a0 bytes (33%) free.
[1095/1099] Generating binary image from built executable
esptool.py v4.12.0
Creating esp32c6 image...
Merged 2 ELF sections
Successfully created esp32c6 image.
Generated /home/karl/.esphome/build/example/build/example.bin
[1096/1099] cd /home/karl/.esphome/build/example/build/esp-idf/esptool_py && /home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python /home/karl/.cache/esphome/i...t 0x8000 partition --type app /home/karl/.esphome/build/example/build/partition_table/partition-table.bin /home/karl/.esphome/build/example/build/example.bin
example.bin binary size 0x27c70 bytes. Smallest app partition is 0x1c0000 bytes. 0x198390 bytes (91%) free.
Executing action: size
Running ninja in directory /home/karl/.esphome/build/example/build
Executing "ninja all"...
[1/5] cd /home/karl/.esphome/build/example/build/esp-idf/esptool_py && /home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python /home/karl/.cache/esphome/idf/fra...t 0x8000 partition --type app /home/karl/.esphome/build/example/build/partition_table/partition-table.bin /home/karl/.esphome/build/example/build/example.bin
example.bin binary size 0x27c70 bytes. Smallest app partition is 0x1c0000 bytes. 0x198390 bytes (91%) free.
[1/1] cd /home/karl/.esphome/build/example/build/bootloader/esp-idf/esptool_py && /home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python /home/karl/.cache/esph...f/frameworks/5.5.5/components/partition_table/check_sizes.py --offset 0x8000 bootloader 0x0 /home/karl/.esphome/build/example/build/bootloader/bootloader.bin
Bootloader binary size 0x5660 bytes. 0x29a0 bytes (33%) free.
[4/5] Completed 'bootloader'Running ninja in directory /home/karl/.esphome/build/example/build
Executing "ninja size"...
[0/2] Re-checking globbed directories...
[0/2] cd /home/karl/.esphome/build/example/build && /home/karl/.cache/esphome/idf/tools/cmake/3.30.2/bin/cmake -D "IDF_SIZE_TOOL=/home/karl/.cache/esphome/idf/penvs/5.5.5/bin/python;-m;esp_idf_size" -D MAP_FILE=/home/karl/.esphome/build/example/build/example.map -D OUTPUT_JSON= -P /home/karl/.cache/esphome/idf/frameworks/5.5.5/tools/cmake/run_size_tool.cmake
┏━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━┳━━━━━━━━━━┳━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━┓
┃ Memory Type/Section ┃ Used [bytes] ┃ Used [%] ┃ Remain [bytes] ┃ Total [bytes] ┃
┡━━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━╇━━━━━━━━━━╇━━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━┩
│ Flash Code          │       122320 │          │                │               │
│    .text            │        87648 │          │                │               │
│    .rodata          │        34184 │          │                │               │
│    .appdesc         │          256 │          │                │               │
│    .init_array      │          232 │          │                │               │
│ DIRAM               │        53348 │     11.8 │         398764 │        452112 │
│    .text            │        33956 │     7.51 │                │               │
│    .bss             │        12752 │     2.82 │                │               │
│    .data            │         6544 │     1.45 │                │               │
│    .noinit          │           96 │     0.02 │                │               │
│ LP SRAM             │           24 │     0.15 │          16360 │         16384 │
│    .rtc_reserved    │           24 │     0.15 │                │               │
└─────────────────────┴──────────────┴──────────┴────────────────┴───────────────┘
Total image size: 162588 bytes (.bin may be padded larger)
RAM:   [=         ]  11.8% (used 53348 bytes from 452112 bytes)
Flash: [=         ]   8.9% (used 162588 bytes from 1835008 bytes)
INFO Creating factory.bin...
INFO Created: /home/karl/.esphome/build/example/build/firmware.factory.bin
INFO Created: /home/karl/.esphome/build/example/build/firmware.ota.bin
INFO Created: /home/karl/.esphome/build/example/build/firmware.elf
INFO Build Info: config_hash=0xa8160ed9 build_time_str=2026-08-28 17:52:20 +0200
INFO Successfully compiled program.
```
