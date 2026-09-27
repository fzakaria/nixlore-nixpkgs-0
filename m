From: "dotdoom" <dotdoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Sun, 27 Sep 2026 08:55:39 +0000
Message-ID: <549709.c5854404104@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5854404104
X-GitHub-Login: dotdoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am consistently having the same problem as @jf-uu does.  Looks like esphome switched away from platformio esp-idf and supplies its own binaries now.

esphome run
```
% rm -rf .esphome ~/.platformio
% esphome run --no-logs --device OTA shadow-udmp.yaml
INFO ESPHome 2026.8.0
INFO Reading configuration shadow-udmp.yaml...
INFO Core config or version changed, cleaning build files...
INFO Generating C++ source...
INFO Compiling app... Build path: /home/artem/src/esphome/.esphome/build/shadow-udmp
INFO Discovering available ESP-IDF components...
INFO Checking ESP-IDF 5.5.5 framework ...
INFO Installing ESP-IDF 5.5.5 framework ...
Selected targets are: esp32
Current system platform: linux-amd64
Installing tools: cmake, ninja, xtensa-esp-elf, esp-rom-elfs
Installing cmake@3.30.2
file cmake-3.30.2-linux-x86_64.tar.gz is already downloaded
Extracting /home/artem/.cache/esphome/idf/dist/cmake-3.30.2-linux-x86_64.tar.gz to /home/artem/.cache/esphome/idf/tools/cmake/3.30.2
ERROR: tool cmake version 3.30.2 is installed, but getting error: Tool cmake not found with error: [Errno 2] No such file or directory: '/home/artem/.cache/esphome/idf/tools/cmak
e/3.30.2/bin/cmake'
ERROR: Failed to check the tool while installed. Removing directory /home/artem/.cache/esphome/idf/tools/cmake/3.30.2
ERROR ESP-IDF 5.5.5 framework installation - failed (returncode=1)
ERROR libusb-1.0.so.0 was not found on this system. If the error above mentions it (openocd fails its install check without it), install the libusb 1.0 package, e.g. libusb-1.0-0
 (Debian/Ubuntu), libusb1 (Fedora) or libusb (Alpine/Arch), then run the build again.
Traceback (most recent call last):
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 2777, in main
    return run_esphome(sys.argv)
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 2769, in run_esphome
    return POST_CONFIG_ACTIONS[args.command](args, config)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 1711, in command_run
    exit_code = compile_program(args, config)
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 850, in compile_program
    rc = toolchain.run_compile(config, CORE.verbose)
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 383, in run_compile
    rc = run_reconfigure()
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 256, in run_reconfigure
    return run_idf_py(*_get_sdkconfig_args(), "reconfigure")
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 198, in run_idf_py
    idf_path = _get_idf_path()
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 103, in _get_idf_path
    return Path(_get_esphome_esp_idf_paths(version)[0])
                ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 90, in _get_esphome_esp_idf_paths
    paths[version] = check_esp_idf_install(
                     ~~~~~~~~~~~~~~~~~~~~~^
        version,
        ^^^^^^^^
        targets=_get_configured_targets(),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        source_url=_get_framework_source_override(),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/framework.py", line 1128, in check_esp_idf_install
    framework_path, fresh_extract = _check_esphome_idf_framework_install(
                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        version, targets, tools, force=force, env=env, source_url=source_url
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/cav9rdsqdzva2vsmmrz5sq1fkm3gvpv6-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/framework.py", line 935, in _check_esphome_idf_framework_install
    raise RuntimeError(f"ESP-IDF {version} framework installation failure")
RuntimeError: ESP-IDF 5.5.5 framework installation failure
```
Are you folks all having programs.nix-ld enabled, or use FHS devshell or something?
