From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 27 Aug 2026 15:53:30 +0000
Message-ID: <549709.c5441700036@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5441700036
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails for me with this YAML:
```yaml
esp32:
  variant: esp32c6

esphome:
  name: example
```
Builds fine with current unstable `esphome`, but I get an error using this branch (for some reason it's downloading its own copy of cmake):
```text
INFO ESPHome 2026.8.0
INFO Reading configuration example.yaml...
INFO Generating C++ source...
INFO Compiling app... Build path: .esphome/build/example
INFO Discovering available ESP-IDF components...
INFO Checking ESP-IDF 5.5.5 framework ...
INFO Installing ESP-IDF 5.5.5 framework ...
ERROR: tool cmake version 3.30.2 is installed, but getting error: non-zero exit code (127) with message: Could not start dynamically linked executable: ~/.cache/esphome/idf/tools/cmake/3.30.2/bin/cmake
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

ERROR: Failed to check the tool while installed. Removing directory ~/.cache/esphome/idf/tools/cmake/3.30.2
Selected targets are: esp32c6
Current system platform: linux-amd64
Installing tools: cmake, ninja, riscv32-esp-elf, esp-rom-elfs
Installing cmake@3.30.2
file cmake-3.30.2-linux-x86_64.tar.gz is already downloaded
Extracting ~/.cache/esphome/idf/dist/cmake-3.30.2-linux-x86_64.tar.gz to ~/.cache/esphome/idf/tools/cmake/3.30.2
ERROR ESP-IDF 5.5.5 framework installation - failed (returncode=1)
ERROR libusb-1.0.so.0 was not found on this system. If the error above mentions it (openocd fails its install check without it), install the libusb 1.0 package, e.g. libusb-1.0-0 (Debian/Ubuntu), libusb1 (Fedora) or libusb (Alpine/Arch), then run the build again.
Traceback (most recent call last):
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 2777, in main
    return run_esphome(sys.argv)
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 2769, in run_esphome
    return POST_CONFIG_ACTIONS[args.command](args, config)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 1654, in command_compile
    exit_code = compile_program(args, config)
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/__main__.py", line 850, in compile_program
    rc = toolchain.run_compile(config, CORE.verbose)
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 383, in run_compile
    rc = run_reconfigure()
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 256, in run_reconfigure
    return run_idf_py(*_get_sdkconfig_args(), "reconfigure")
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 198, in run_idf_py
    idf_path = _get_idf_path()
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 103, in _get_idf_path
    return Path(_get_esphome_esp_idf_paths(version)[0])
                ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 90, in _get_esphome_esp_idf_paths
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
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/framework.py", line 1128, in check_esp_idf_install
    framework_path, fresh_extract = _check_esphome_idf_framework_install(
                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        version, targets, tools, force=force, env=env, source_url=source_url
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/xik2zvwbajxh695cc53lqi5qw4wvgib3-esphome-2026.8.0/lib/python3.14/site-packages/esphome/espidf/framework.py", line 935, in _check_esphome_idf_framework_install
    raise RuntimeError(f"ESP-IDF {version} framework installation failure")
RuntimeError: ESP-IDF 5.5.5 framework installation failure
```
