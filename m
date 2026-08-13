From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aseprite: Fails to compile due to "error: no member named 'format' in namespace 'fmt'"
Date: Thu, 13 Aug 2026 05:54:10 +0000
Message-ID: <552132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552132
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hitting a compilation error with aseprite 1.3.18.1:
```
aseprite> /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang++ -DCLIP_ENABLE_IMAGE=1 -DENABLE_DATA_RECOVERY -DENABLE_NEWS -DENABLE_SAVE -DENABLE_SCRIPTING -DENABLE_WEBP -DENABLE_WEBSOCKET -DFMT_SHARED -DHAVE_CONFIG_H -DHAVE_CONFIG_OVERRIDE_H=1 -DIXWEBSOCKET_USE_ZLIB -DLAF_FREETYPE -DLAF_LINUX -DLAF_SKIA -DLAF_WITH_CLIP -DLAF_WITH_REGION -DLIBARCHIVE_STATIC -DLUA_FLOORN2I=F2Ifloor -DLUA_USE_LINUX=1 -DNDEBUG -DOBSERVABLE_FAST_LIST -DPNG_NO_MMX_CODE -DSK_ALLOW_STATIC_GLOBAL_INITIALIZERS=1 -DSK_BUILD_FOR_UNIX -DSK_ENABLE_SKSL=1 -DSK_GAMMA_APPLY_TO_A8 -DSK_GAMMA_SRGB -DSK_GL=1 -DSK_INTERNAL -DSK_R32_SHIFT=16 -DSK_SCALAR_TO_FLOAT_EXCLUDED -DSK_SHAPER_HARFBUZZ_AVAILABLE -DSK_SUPPORT_GPU=1 -DSK_UNICODE_AVAILABLE -D_FILE_OFFSET_BITS=64 -I/build/source/third_party/tinyxml2 -I/build/source/third_party/TinyEXIF -I/nix/store/7lwzk9b6030k49f0pfgwk8qapd7nmkjh-pixman-0.46.4/include/pixman-1 -I/build/source/third_party/simpleini -I/build/source/src/observable -I/nix/store/6ibjf5myh9iwmgf3kslhagzs341s1k4c-freetype-2.14.3-dev/include/freetype2 -I/nix/store/zsddj67sr11gnq8lm370shjr2nxqdfa5-harfbuzz-13.2.1-dev/include/harfbuzz -I/build/source/build/src/app -I/build/source/third_party/lua -I/build/source/third_party/IXWebSocket -I/build/source/laf -I/build/source/build/laf -I/build/source/src -I/build/source/laf/clip -I/build/source/src/doc/.. -I/nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b -I/build/source/src/fixmath/.. -I/build/source/third_party/cityhash/src -I/build/source/src/dio/.. -I/build/source/src/observable/. -I/build/source/third_party/json11 -I/build/source/third_party/libarchive/libarchive/. -I/build/source/third_party/libarchive/libarchive -I/build/source/third_party/tinyexpr -I/build/source/third_party/qoi -Wall -Wno-switch -Wimplicit-fallthrough -O3 -DNDEBUG -std=c++17   -Wno-sign-compare -MD -MT src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o -MF src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o.d -o src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o -c /build/source/src/app/commands/cmd_set_color_selector.cpp
aseprite> /build/source/src/app/commands/cmd_set_color_selector.cpp:99:10: error: no member named 'format' in namespace 'fmt'; did you mean 'Strings::Format'?
aseprite>    99 |   return fmt::format("{0}: {1}", Command::onGetFriendlyName(), type);
aseprite>       |          ^~~~~~~~~~~
aseprite>       |          Strings::Format
aseprite> /build/source/src/app/i18n/strings.h:56:22: note: 'Strings::Format' declared here
aseprite>    56 |   static std::string Format(const char* id, Args&&... args)
aseprite>       |                      ^
aseprite> 1 error generated.
aseprite> [1103/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o
aseprite> FAILED: [code=1] src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o
aseprite> /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang++ -DCLIP_ENABLE_IMAGE=1 -DENABLE_DATA_RECOVERY -DENABLE_NEWS -DENABLE_SAVE -DENABLE_SCRIPTING -DENABLE_WEBP -DENABLE_WEBSOCKET -DFMT_SHARED -DHAVE_CONFIG_H -DHAVE_CONFIG_OVERRIDE_H=1 -DIXWEBSOCKET_USE_ZLIB -DLAF_FREETYPE -DLAF_LINUX -DLAF_SKIA -DLAF_WITH_CLIP -DLAF_WITH_REGION -DLIBARCHIVE_STATIC -DLUA_FLOORN2I=F2Ifloor -DLUA_USE_LINUX=1 -DNDEBUG -DOBSERVABLE_FAST_LIST -DPNG_NO_MMX_CODE -DSK_ALLOW_STATIC_GLOBAL_INITIALIZERS=1 -DSK_BUILD_FOR_UNIX -DSK_ENABLE_SKSL=1 -DSK_GAMMA_APPLY_TO_A8 -DSK_GAMMA_SRGB -DSK_GL=1 -DSK_INTERNAL -DSK_R32_SHIFT=16 -DSK_SCALAR_TO_FLOAT_EXCLUDED -DSK_SHAPER_HARFBUZZ_AVAILABLE -DSK_SUPPORT_GPU=1 -DSK_UNICODE_AVAILABLE -D_FILE_OFFSET_BITS=64 -I/build/source/third_party/tinyxml2 -I/build/source/third_party/TinyEXIF -I/nix/store/7lwzk9b6030k49f0pfgwk8qapd7nmkjh-pixman-0.46.4/include/pixman-1 -I/build/source/third_party/simpleini -I/build/source/src/observable -I/nix/store/6ibjf5myh9iwmgf3kslhagzs341s1k4c-freetype-2.14.3-dev/include/freetype2 -I/nix/store/zsddj67sr11gnq8lm370shjr2nxqdfa5-harfbuzz-13.2.1-dev/include/harfbuzz -I/build/source/build/src/app -I/build/source/third_party/lua -I/build/source/third_party/IXWebSocket -I/build/source/laf -I/build/source/build/laf -I/build/source/src -I/build/source/laf/clip -I/build/source/src/doc/.. -I/nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b -I/build/source/src/fixmath/.. -I/build/source/third_party/cityhash/src -I/build/source/src/dio/.. -I/build/source/src/observable/. -I/build/source/third_party/json11 -I/build/source/third_party/libarchive/libarchive/. -I/build/source/third_party/libarchive/libarchive -I/build/source/third_party/tinyexpr -I/build/source/third_party/qoi -Wall -Wno-switch -Wimplicit-fallthrough -O3 -DNDEBUG -std=c++17   -Wno-sign-compare -MD -MT src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o -MF src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o.d -o src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o -c /build/source/src/app/commands/cmd_run_command.cpp
aseprite> /build/source/src/app/commands/cmd_run_command.cpp:414:35: error: no member named 'format' in namespace 'fmt'; did you mean 'Strings::Format'?
aseprite>   414 |       expressionResult()->setText(fmt::format(" = {}", v));
aseprite>       |                                   ^~~~~~~~~~~
aseprite>       |                                   Strings::Format
aseprite> /build/source/src/app/i18n/strings.h:56:22: note: 'Strings::Format' declared here
aseprite>    56 |   static std::string Format(const char* id, Args&&... args)
aseprite>       |                      ^
aseprite> 1 error generated.
```
Unable to build the latest version, though I suspect this seems to be more about the environment of aseprite than aseprite itself?

### Steps to reproduce

In my particular case:

`sudo nixos-rebuild --debug --verbose --flake . switch`

With my flake.lock containing:
```json
    "nixpkgs": {
      "locked": {
        "lastModified": 1781577229,
        "narHash": "sha256-lrp67w8AulE9Ks53n27I45ADSzbOCn4H+CNW1Ck8B+8=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "567a49d1913ce81ac6e9582e3553dd90a955875f",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
But you can also see it with:
```
NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#aseprite
```
### Expected behaviour

Compile.

### Screenshots

_No response_

### Relevant log output
```console
aseprite> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/d7xpx2dj2xxfqpbw007x4hyhb7fz93lp-aseprite-1.3.18.1.drv' failed with exit code 1;
       last 25 log lines:
       >       |                                   ^~~~~~~~~~~
       >       |                                   Strings::Format
       > /build/source/src/app/i18n/strings.h:56:22: note: 'Strings::Format' declared here
       >    56 |   static std::string Format(const char* id, Args&&... args)
       >       |                      ^
       > 1 error generated.
       > [1104/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_select_tile.cpp.o
       > [1105/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_select_palette.cpp.o
       > [1106/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_save_file.cpp.o
       > [1107/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_palette.cpp.o
       > [1108/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_palette_entry_size.cpp.o
       > [1109/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_ink_type.cpp.o
       > [1110/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_loop_section.cpp.o
       > [1111/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_show.cpp.o
       > [1112/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_same_ink.cpp.o
       > [1113/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_slice_properties.cpp.o
       > [1114/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_tiled_mode.cpp.o
       > [1115/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_switch_colors.cpp.o
       > [1116/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_symmetry_mode.cpp.o
       > [1117/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_swap_checkerboard_colors.cpp.o
       > [1118/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_sprite_size.cpp.o
       > [1119/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_timeline.cpp.o
       > [1120/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_options.cpp.o
       > [1121/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_sprite_properties.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
             nix log /nix/store/d7xpx2dj2xxfqpbw007x4hyhb7fz93lp-aseprite-1.3.18.1.drv
error: 1 dependencies of derivation '/nix/store/55zx5xgcnphxz3c4gpciw5bhil4vfrdw-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3fggv7pxa5rf21ri747ld9wihlz088si-aseprite-1.3.18.1-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sid856zclwnqssfgikmkq2dx3mzkn8xs-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1ggvi657a2rfh3kcsmp59a1vq9mgf87h-user-environment.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mw3fg6q7xnc4qd42wfy5nffc048m6v3q-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0bn1gmyaaiwf275xkl75q9s2b3zz1bny-hm_hmfontconfigfonts.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qfr47zf84734p6ssqabcdavc3wrfh599-crystal-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqfv2rgjbzkvhp91azbhgzs0m4ncical-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rzbbj3hvdkcd1xv046nddh4dgxs3fgam-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i7ih603i076c2sczpgnwvrxxsvnilc39-unit-home-manager-crystal.service.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6ykd8fy3nnx8kjb6q3816s3qiwmzxims-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kh52jdhh5h2ffv0ywvl4d2ch37p649j1-hm_.manpath.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1fliiydx2mpi2iag4cawqx4fb9za1b0h-activate.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kvg4ix5pq2j0iwaklqwd3b25rm3yn38d-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s1wgqpl6p4y0d4f85dncmx3k0ssfklbp-nixos-system-seafoam-26.11.20260812.867dcbc.drv' failed to build
Traceback (most recent call last):
  File "/nix/store/mx2db45d7nlkfbb2xvqb8ifqy3b76dxj-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/__init__.py", line 443, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/mx2db45d7nlkfbb2xvqb8ifqy3b76dxj-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/__init__.py", line 406, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<6 lines>...
        grouped_nix_args=grouped_nix_args,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/mx2db45d7nlkfbb2xvqb8ifqy3b76dxj-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/services.py", line 313, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<5 lines>...
        grouped_nix_args=grouped_nix_args,
    )
  File "/nix/store/mx2db45d7nlkfbb2xvqb8ifqy3b76dxj-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/services.py", line 172, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<3 lines>...
        | grouped_nix_args.flake_eval_flags,
    )
  File "/nix/store/mx2db45d7nlkfbb2xvqb8ifqy3b76dxj-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/nix.py", line 94, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/mx2db45d7nlkfbb2xvqb8ifqy3b76dxj-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/process.py", line 182, in run_wrapper
    r = subprocess.run(
        final_args,
    ...<5 lines>...
        **kwargs,
    )
  File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/subprocess.py", line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."seafoam".config.system.build.toplevel', '--no-link', '-v']' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

Current system metadata (without the switch):
```bash
crystal@seafoam ~/nixos (main)> nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/f9r5519g4jvbkbvmbwnryhacg7vblsir-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.11 (Zokor), 26.11.20260812.867dcbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/crystal/.config/nix/nix.conf:/nix/store/fp16fy7f0wig3hzvasfn1wy548im8kq7-plasma-workspace-6.7.3/etc/xdg/nix/nix.conf:/nix/store/mdjd1c24dfb85hxhldzwx7zid3421m7p-kglobalacceld-6.7.3/etc/xdg/nix/nix.conf:/nix/store/rcdyzhqldppmx2vnzdc1zkdwpbybwpmw-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/crystal/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/crystal/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/crystal/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/crystal/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x15b0ykc29vpllra7s7vz20li7bbwbkw-lix-2.95.2/share`
 - nixpkgs: `/nix/store/f9r5519g4jvbkbvmbwnryhacg7vblsir-source`
```
### Notify maintainers

@iamanaws

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552132
