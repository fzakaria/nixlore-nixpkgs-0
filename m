From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/esphome: esp-idf firmware fails to compile
Date: Fri, 04 Dec 2026 20:02:01 +0000
Message-ID: <596913.c7422729188@nixpkgs.nixlore.dev>
In-Reply-To: <596913@nixpkgs.nixlore.dev>
References: <596913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596913#issuecomment-7422729188
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding:
```nix
systemd.services."esphome".path = [pkgs.cmake];
```
causes it to use that instead, now it fails on `xtensa-esp-elf` and `esp-rom-elfs`. I suspect providing those would make it work, as the log output shows it no longer tries to install `cmake`. They don't seem to be available in nixpkgs however.
```
INFO ESPHome 2026.10.2
INFO Reading configuration /var/lib/esphome/ruud-hvac.yaml...
INFO Skipping update for https://github.com/esphome-econet/esphome-econet@main, will refresh on the next run after 23h 53min (refresh: 1d); use refresh: always to update now
INFO Skipping update for https://github.com/esphome-econet/esphome-econet@main, will refresh on the next run after 23h 53min (refresh: 1d); use refresh: always to update now
INFO Skipping update for https://github.com/esphome-econet/esphome-econet.git@main, will refresh on the next run after 23h 53min (refresh: 1d); use refresh: always to update now
WARNING 'ota' password wastes significant flash and RAM; using 'encryption' instead is recommended - see https://esphome.io/components/ota/esphome/#configuration-variables
INFO Generating C++ source...
INFO Setting CONFIG_LWIP_MAX_SOCKETS to 12 (TCP=6 [api=3, captive_portal=3], UDP=3 [captive_portal=1, mdns=2], TCP_LISTEN=3 [api=1, ota=1, web_server_base=1])
INFO Compiling app... Build path: /var/lib/esphome/.esphome/build/ruud-hvac
INFO Checking ESP-IDF 5.5.6 framework ...
INFO Installing ESP-IDF 5.5.6 framework ...
INFO Downloading 1 ESP-IDF tool archive(s) (1 cached, verifying): xtensa-esp-elf@esp-14.2.0_20260121
Downloading ESP-IDF tools: [============================================================] 100% Done...
1 prefetched tool archive(s); leaving them to the installer
Selected targets are: esp32
Current system platform: linux-amd64
Installing tools: xtensa-esp-elf, esp-rom-elfs
Installing xtensa-esp-elf@esp-14.2.0_20260121
file xtensa-esp-elf-14.2.0_20260121-x86_64-linux-gnu.tar.xz is already downloaded
Extracting /var/lib/esphome/.cache/esphome/idf/dist/xtensa-esp-elf-14.2.0_20260121-x86_64-linux-gnu.tar.xz to /var/lib/esphome/.cache/esphome/idf/tools/xtensa-esp-elf/esp-14.2.0_20260121
ERROR: tool xtensa-esp-elf version esp-14.2.0_20260121 is installed, but getting error: non-zero exit code (127) with message: Could not start dynamically linked executable: /var/lib/esphome/.cache/esphome/idf/tools/xtensa-esp-elf/esp-14.2.0_20260121/xtensa-esp-elf/bin/xtensa-esp-elf-gcc
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
ERROR: Failed to check the tool while installed. Removing directory /var/lib/esphome/.cache/esphome/idf/tools/xtensa-esp-elf/esp-14.2.0_20260121
ERROR ESP-IDF 5.5.6 framework installation - failed (returncode=1)
ERROR libusb-1.0.so.0 was not found on this system. If the error above mentions it (openocd fails its install check without it), install the libusb 1.0 package, e.g. libusb-1.0-0 (Debian/Ubuntu), libusb1 (Fedora) or libusb (Alpine/Arch), then run the build again.
Traceback (most recent call last):
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/__main__.py", line 2776, in main
    return run_esphome(sys.argv)
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/__main__.py", line 2768, in run_esphome
    return POST_CONFIG_ACTIONS[args.command](args, config)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/__main__.py", line 1730, in command_compile
    exit_code = compile_program(args, config)
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/__main__.py", line 865, in compile_program
    rc = toolchain.run_compile(config, CORE.verbose)
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 870, in run_compile
    if (rc := _configure_project(verbose)) != 0:
              ~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 651, in _configure_project
    if (cached := load_cached_builtin_components()) is not None:
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 597, in load_cached_builtin_components
    if (path := _builtin_component_cache_path()) is None:
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 587, in _builtin_component_cache_path
    _get_idf_path() / ".esphome_component_lists" / f"{target}-{excluded_key}.json"
    ~~~~~~~~~~~~~^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 113, in _get_idf_path
    return Path(_get_esphome_esp_idf_paths(version)[0])
                ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/toolchain.py", line 100, in _get_esphome_esp_idf_paths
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
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/framework.py", line 1295, in check_esp_idf_install
    framework_path, fresh_extract = _check_esphome_idf_framework_install(
                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        version, targets, tools, force=force, env=env, source_url=source_url
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/n0lzgmw3044frgzn7nypqy6qvm887sab-esphome-2026.10.2/lib/python3.14/site-packages/esphome/espidf/framework.py", line 1087, in _check_esphome_idf_framework_install
    raise RuntimeError(f"ESP-IDF {version} framework installation failure")
RuntimeError: ESP-IDF 5.5.6 framework installation failure
```
