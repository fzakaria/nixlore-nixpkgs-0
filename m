From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 13 Aug 2026 11:05:30 +0000
Message-ID: <549709.c5279585851@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5279585851
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on macOS doesn't work for me

Error log
```
❯ ./result/bin/esphome run ~/Downloads/bluetooth-proxy-bett.yaml
INFO ESPHome 2026.7.4
INFO Reading configuration /Users/kb/Downloads/bluetooth-proxy-bett.yaml...
INFO Generating C++ source...
INFO Setting CONFIG_LWIP_MAX_SOCKETS to 12 (TCP=6 [api=3, captive_portal=3], UDP=3 [captive_portal=1, mdns=2], TCP_LISTEN=3 [api=1, ota=1, web_server_base=1])
WARNING esphome->platformio_options->board_build.f_flash is ignored when building with the native ESP-IDF toolchain
WARNING esphome->platformio_options->board_build.flash_mode is ignored when building with the native ESP-IDF toolchain
WARNING esphome->platformio_options->board_build.flash_size is ignored when building with the native ESP-IDF toolchain
Traceback (most recent call last):
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/__main__.py", line 2637, in main
    return run_esphome(sys.argv)
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/__main__.py", line 2629, in run_esphome
    return POST_CONFIG_ACTIONS[args.command](args, config)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/__main__.py", line 1624, in command_run
    exit_code = write_cpp(config)
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/__main__.py", line 737, in write_cpp
    return write_cpp_file()
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/__main__.py", line 757, in write_cpp_file
    writer.write_cpp(code_s)
    ~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/writer.py", line 484, in write_cpp
    copy_src_tree()
    ~~~~~~~~~~~~~^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/writer.py", line 380, in copy_src_tree
    copy_files()
    ~~~~~~~~~~^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/components/esp32/__init__.py", line 3032, in copy_files
    _write_idf_component_yml()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/components/esp32/__init__.py", line 3004, in _write_idf_component_yml
    for component in generate_idf_components(libraries):
                     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/espidf/component.py", line 298, in generate_idf_components
    return convert_libraries(libraries, backend)
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/platformio/library.py", line 662, in convert_libraries
    owner, name, version, url = _resolve_registry_version(
                                ~~~~~~~~~~~~~~~~~~~~~~~~~^
        node.owner, node.pkgname, node.requirements
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/kq603jq7ymzismfl1bk4acbsk6zxc20w-esphome-2026.7.4/lib/python3.14/site-packages/esphome/platformio/library.py", line 460, in _resolve_registry_version
    from platformio.package.meta import PackageSpec
ModuleNotFoundError: No module named 'platformio'
```
I remember a similar issue some time back, I will dig into it later today
