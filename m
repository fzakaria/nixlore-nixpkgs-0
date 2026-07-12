From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kicad
Date: Sun, 12 Jul 2026 14:43:28 +0000
Message-ID: <541062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541062
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build kicad

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337387199

### Relevant log output

```console
In file included from /nix/store/9bpdf8r3rlrffl5y5188xd8mb879vpb8-glibc-2.42-67-dev/include/string.h:548,
                 from /build/source/thirdparty/lemon/lemon.c:11:
In function 'memcpy',
    inlined from 'lemon_addtext' at /build/source/thirdparty/lemon/lemon.c:89:3,
    inlined from 'lemon_vsprintf' at /build/source/thirdparty/lemon/lemon.c:103:7:
/nix/store/9bpdf8r3rlrffl5y5188xd8mb879vpb8-glibc-2.42-67-dev/include/bits/string_fortified.h:29:10: warning: '__builtin_memcpy' specified bound between 18446744071562067968 and 18446744073709551615 exceeds maximum object size 9223372036854775807 [-Wstringop-overflow=]
   29 |   return __builtin___memcpy_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   30 |                                  __glibc_objsize0 (__dest));
      |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
In function 'memcpy',
    inlined from 'lemon_addtext' at /build/source/thirdparty/lemon/lemon.c:89:3,
    inlined from 'lemon_vsprintf' at /build/source/thirdparty/lemon/lemon.c:143:3:
/nix/store/9bpdf8r3rlrffl5y5188xd8mb879vpb8-glibc-2.42-67-dev/include/bits/string_fortified.h:29:10: warning: '__builtin_memcpy' specified bound between 18446744071562067968 and 18446744073709551615 exceeds maximum object size 9223372036854775807 [-Wstringop-overflow=]
   29 |   return __builtin___memcpy_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   30 |                                  __glibc_objsize0 (__dest));
      |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~


FAILED: [code=1] common/CMakeFiles/kicommon.dir/settings/color_settings.cpp.o 
/nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/g++ -DBS_THREAD_POOL_NATIVE_EXTENSIONS=1 -DGLM_FORCE_CTOR_INIT -DHAVE_STDINT_H -DJSON_HAS_FILESYSTEM=0 -DKIAPI_IMPORTEXPORT=APIIMPORT -DKICAD_BUILD_ARCH_X64 -DKICAD_CONFIG_DIR=kicad -DKICAD_IPC_API -DKICAD_SCRIPTING_WXPYTHON -DKICAD_SIGNAL_INTEGRITY -DKICAD_UPDATE_CHECK -DKICAD_WAYLAND -DKICOMMON_DLL=1 -DPROTOBUF_USE_DLLS -DUSINGZ -DWXUSINGDLL -D_FILE_OFFSET_BITS=64 -D__WXGTK__ -Dkicommon_EXPORTS -I/build/source/include -I/build/source/common/. -I/build/source/common/./dialogs -I/build/source/common/./widgets -I/build/source/common/./dialog_about -I/build/source/libs/sexpr/include -I/build/source/resources/bitmaps_png -I/build/source/3d-viewer -I/build/source/pcbnew -I/build/source/kicad -I/build/source/build -I/nix/store/20liixb9sbzlrrmpq48309w88rvpgf7w-python3-3.14.6-env/include/python3.14 -I/build/source/scripting -I/build/source/thirdparty/dynamic_bitset -I/build/source/thirdparty/libpopcnt -I/build/source/thirdparty/magic_enum/magic_enum -I/build/source/thirdparty/pegtl -I/build/source/thirdparty/expected/include -I/build/source/build/api/./cpp -I/build/source/build/api/./cpp/api -I/build/source/thirdparty/picosha2 -I/build/source/thirdparty/json_schema_validator -I/build/source/thirdparty/nlohmann_json -I/build/source/build/common -I/build/source/libs/core/include -I/build/source/libs/kimath/include -I/build/source/thirdparty/clipper2/Clipper2Lib/include -I/build/source/thirdparty/rtree -I/build/source/libs/kiplatform/include -I/build/source/thirdparty/fast_float/include -I/build/source/thirdparty/fmt/include -I/build/source/thirdparty/rapidcsv -I/build/source/thirdparty/glad/include -I/build/source/thirdparty/thread-pool -I/build/source/libs/kinng/include -isystem /build/source/thirdparty/pybind11/include -isystem /nix/store/w62n1ddvi36nk5sl9am3n758cm542q3z-cairo-1.18.4-dev/include/cairo -isystem /nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include/freetype2 -isystem /nix/store/s2ajf5ldi2ja2nldp5s3apcnmzyr8l2d-harfbuzz-13.2.1-dev/include/harfbuzz -isystem /nix/store/zclh38vxwjdnyw90rr2lq7pimxmgcgwl-opencascade-occt-7.6.2/include/opencascade -isystem /nix/store/5aa4ggkyyhvlrzqvkklii356kp4sgirl-wxwidgets-3.2.9/lib/wx/include/gtk3-unicode-3.2 -isystem /nix/store/5aa4ggkyyhvlrzqvkklii356kp4sgirl-wxwidgets-3.2.9/include/wx-3.2 -Wno-attributes -Wno-ignored-attributes -pthread -Wall -Wsuggest-override -Wduplicated-branches -Wduplicated-cond -Werror=vla -Wimplicit-fallthrough=5 -Werror=return-type -Wshadow -Wsign-compare -Wmissing-field-initializers -Wempty-body -Wreorder -Wpessimizing-move -Wredundant-move -Wno-psabi -O3 -DNDEBUG -std=c++20 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -ftrivial-auto-var-init=zero -I/nix/store/dnyi059nwg0fyv3iz2npr578p20mwl0d-wayland-1.25.0-dev/include -Winvalid-pch -include /build/source/build/common/CMakeFiles/kicommon.dir/cmake_pch.hxx -MD -MT common/CMakeFiles/kicommon.dir/settings/color_settings.cpp.o -MF common/CMakeFiles/kicommon.dir/settings/color_settings.cpp.o.d -o common/CMakeFiles/kicommon.dir/settings/color_settings.cpp.o -c /build/source/common/settings/color_settings.cpp
/build/source/common/settings/color_settings.cpp:468:1: fatal error: error writing to /build/ccKnp1hO.s: No space left on device
  468 | }
      | ^
compilation terminated.
[194/2395] Building CXX object common/CMakeFiles/kicommon.dir/settings/json_settings.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11pre1031299.0bb7ec54c848`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/qxw7d65lw7wgadf8jzxs5hhr29ir1kv1-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fvaij8qcyf6pg30yhbl6fhcvd4kid57r-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@korken89 @ryand56 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541062
