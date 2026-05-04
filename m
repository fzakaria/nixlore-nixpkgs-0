From: "fortydeux" <fortydeux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wf-config
Date: Mon, 04 May 2026 21:28:09 +0000
Message-ID: <516641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516641
X-GitHub-Login: fortydeux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

To reproduce: 
1. `nix flake update` to latest nixos-unstable version of nixpkgs 

>  `Updated input 'nixpkgs':
>     'github:NixOS/nixpkgs/b12141ef619e0a9c1c84dc8c684040326f27cdcc?narHash=sha256-ZSK0NL4a1BwVbbTBoSnWgbJy9HeZFXLYQizjb2DPF24%3D' (2026-04-18)
>   → 'github:NixOS/nixpkgs/15f4ee454b1dce334612fa6843b3e05cf546efab?narHash=sha256-Ad49moKWeXtKBJNy2ebiTQUEgdLyvGmTeykAQ9xM%2BZ4%3D' (2026-04-30)`

2. Run `nixos-rebuild switch --flake .` 

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326929565

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/w5aafjhl43jbi4a78ng870g606kl9rb7-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0 --libdir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/lib --libexecdir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/libexec --bindir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/bin --sbindir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/sbin --includedir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/include --mandir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/share/man --infodir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/share/info --localedir=/nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dtests=enabled
The Meson build system
Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: wf-config
Project version: 0.10.0
C++ compiler for the host machine: g++ (gcc 15.2.0 "g++ (GCC) 15.2.0")
C++ linker for the host machine: g++ ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/v7mjkia7ki79s5i24ldbzq1khalhgzk0-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glm found: YES 1.0.2
Run-time dependency libevdev found: YES 1.13.6
Run-time dependency libxml-2.0 found: YES 2.15.1
Found pkg-config: YES (/nix/store/v7mjkia7ki79s5i24ldbzq1khalhgzk0-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency doctest found: YES 2.5.0
Build targets in project: 12

wf-config 0.10.0

  User defined options
    auto_features: enabled
    bindir       : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/bin
    buildtype    : plain
    includedir   : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/include
    infodir      : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/share/info
    libdir       : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/lib
    libexecdir   : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/libexec
    localedir    : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/share/locale
    mandir       : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/share/man
    prefix       : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0
    sbindir      : /nix/store/k4nbhl818wicdidmvv6hs21mp5xq3prh-wf-config-0.10.0/sbin
    tests        : enabled
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/vvg707j9xgklk7j4yqa8s8zxzpgwypsq-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
[1/33] Compiling C++ object libwf-config.so.0.10.0.p/src_option.cpp.o
[2/33] Compiling C++ object libwf-config.so.0.10.0.p/src_section.cpp.o
[3/33] Compiling C++ object libwf-config.so.0.10.0.p/src_types.cpp.o
[4/33] Compiling C++ object libwf-config.so.0.10.0.p/src_log.cpp.o
[5/33] Compiling C++ object libwf-config.so.0.10.0.p/src_config-manager.cpp.o
[6/33] Compiling C++ object libwf-config.so.0.10.0.p/src_xml.cpp.o
[7/33] Compiling C++ object libwf-config.so.0.10.0.p/src_file.cpp.o
[8/33] Compiling C++ object libwf-config.so.0.10.0.p/src_duration.cpp.o
[9/33] Compiling C++ object libwf-config.so.0.10.0.p/src_compound-option.cpp.o
[10/33] Linking target libwf-config.so.0.10.0
[11/33] Generating symbol file libwf-config.so.0.10.0.p/libwf-config.so.0.10.0.symbols
[12/33] Compiling C++ object test/option_base_test.p/option_base_test.cpp.o
[13/33] Compiling C++ object test/types_test.p/types_test.cpp.o
[14/33] Compiling C++ object test/option_wrapper_test.p/option_wrapper_test.cpp.o
[15/33] Compiling C++ object test/option_test.p/option_test.cpp.o
[16/33] Compiling C++ object test/section_test.p/section_test.cpp.o
[17/33] Compiling C++ object test/xml_test.p/xml_test.cpp.o
[18/33] Compiling C++ object test/config_manager_test.p/config_manager_test.cpp.o
[19/33] Compiling C++ object test/file_test.p/file_test.cpp.o
[20/33] Compiling C++ object test/log_test.p/log_test.cpp.o
[21/33] Compiling C++ object test/duration_test.p/duration_test.cpp.o
[22/33] Linking target test/types_test
FAILED: [code=1] test/types_test 
g++  -o test/types_test test/types_test.p/types_test.cpp.o -Wl,--as-needed -Wl,--no-undefined '-Wl,-rpath,$ORIGIN/..' -Wl,--start-group libwf-config.so.0.10.0 -L/nix/store/k3xmbic33n5gbd68ss6ll4rsc74mv9jx-doctest-2.5.0/lib -ldoctest -Wl,--end-group
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: cannot find -ldoctest: No such file or directory
collect2: error: ld returned 1 exit status
[23/33] Compiling C++ object test/number_locale_test.p/number_locale_test.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

Causes build issue in Wayfire as well, due to missing dependency [Hydra build 327821567](https://hydra.nixos.org/build/327821567)

Was able to build locally by setting `-Dtests=disabled` for both wf-config and wayfire: 

 ```
11 +      nixpkgs.overlays = [ 
12 +        (final: prev: {
13 +          wf-config = prev.wf-config.overrideAttrs (old: {
14 +            mesonFlags = (old.mesonFlags or []) ++ [ "-Dtests=disabled" ];
15 +          });
16 +          wayfire = prev.wayfire.overrideAttrs (old: {
17 +            mesonFlags = (old.mesonFlags or []) ++ [ "-Dtests=disabled" ];
18 +            postPatch = (old.postPatch or "") + ''
19 +              sed -i "s|subdir('test')|#subdir('test')|g" subprojects/wf-touch/meson.build
20 +            '';
21 +          });
22 +        })
23 +      ];
`

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260418.b12141e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`
```

### Notify maintainers

@teatwig 
@wucke13 
@wineee 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516641
