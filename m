From: "bYeo15" <bYeo15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glpaper-unstable
Date: Sat, 31 Jan 2026 23:31:53 +0000
Message-ID: <485769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485769
X-GitHub-Login: bYeo15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Attempt to build `glpaper` while using unstable `nixpkgs` (I am doing this in a REPL, since this issue is blocking my system rebuild, but I can also recreate it by attempting to build my home-manager config)
2. Build fails due to warnings for glpaper with new compiler version

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319712513

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/a0dabc7azw5rvs1nwx5x9bf6vciswaml-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15 --libdir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/lib --libexecdir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/libexec --bindir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/bin --sbindir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/sbin --includedir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/include --mandir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/share/man --infodir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/share/info --localedir=/nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.9.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: glpaper
Project version: undefined
C compiler for the host machine: gcc (gcc 15.2.0 "gcc (GCC) 15.2.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/rvp7qlpf5jqvdckjy1afjb6aha6j8dxg-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency wayland-client found: YES 1.24.0
Run-time dependency wayland-egl found: YES 18.1.0
Run-time dependency egl found: YES 1.5
Build targets in project: 1

glpaper undefined

  User defined options
    auto_features: enabled
    bindir       : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/bin
    buildtype    : plain
    includedir   : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/include
    infodir      : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/share/info
    libdir       : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/lib
    libexecdir   : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/libexec
    localedir    : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/share/locale
    mandir       : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/share/man
    prefix       : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15
    sbindir      : /nix/store/gyjc03qcbirsis6yirbwn11582c4gsnh-glpaper-unstable-2022-05-15/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/wc7a9w61k9bqvdnksx7mfj49x55nl8i8-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j24
[1/8] Compiling C object glpaper.p/proto_xdg-output-unstable-v1-protocol.c.o
[2/8] Compiling C object glpaper.p/proto_wlr-layer-shell-unstable-v1-protocol.c.o
[3/8] Compiling C object glpaper.p/src_utils.c.o
[4/8] Compiling C object glpaper.p/proto_xdg-shell-protocol.c.o
[5/8] Compiling C object glpaper.p/src_main.c.o
[6/8] Compiling C object glpaper.p/src_paper.c.o
FAILED: [code=1] glpaper.p/src_paper.c.o 
gcc -Iglpaper.p -I. -I.. -I../inc -I/nix/store/py742dlf2lknyw7p25xh6jc2vkappw5f-wayland-1.24.0-dev/include -I/nix/store/q9fb1ps2fxa8p4n13mbsijz9w0svhsd4-libglvnd-1.7.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -MD -MQ glpaper.p/src_paper.c.o -MF glpaper.p/src_paper.c.o.d -o glpaper.p/src_paper.c.o -c ../src/paper.c
../src/paper.c: In function 'paper_init':
../src/paper.c:191:34: error: initialization of 'void (*)(void *, struct wl_registry *, uint32_t)' {aka 'void (*)(void *, struct wl_registry *, unsigned int)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  191 |                 .global_remove = nop
      |                                  ^~~
../src/paper.c:191:34: note: (near initialization for 'reg_listener.global_remove')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:201:40: error: initialization of 'void (*)(void *, struct zxdg_output_v1 *, const char *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  201 |                         .description = nop,
      |                                        ^~~
../src/paper.c:201:40: note: (near initialization for 'xdg_listener.description')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:202:33: error: initialization of 'void (*)(void *, struct zxdg_output_v1 *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  202 |                         .done = nop,
      |                                 ^~~
../src/paper.c:202:33: note: (near initialization for 'xdg_listener.done')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:203:45: error: initialization of 'void (*)(void *, struct zxdg_output_v1 *, int32_t,  int32_t)' {aka 'void (*)(void *, struct zxdg_output_v1 *, int,  int)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  203 |                         .logical_position = nop,
      |                                             ^~~
../src/paper.c:203:45: note: (near initialization for 'xdg_listener.logical_position')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:204:41: error: initialization of 'void (*)(void *, struct zxdg_output_v1 *, int32_t,  int32_t)' {aka 'void (*)(void *, struct zxdg_output_v1 *, int,  int)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  204 |                         .logical_size = nop,
      |                                         ^~~
../src/paper.c:204:41: note: (near initialization for 'xdg_listener.logical_size')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:210:33: error: initialization of 'void (*)(void *, struct wl_output *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  210 |                         .done = nop,
      |                                 ^~~
../src/paper.c:210:33: note: (near initialization for 'out_listener.done')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:211:37: error: initialization of 'void (*)(void *, struct wl_output *, int32_t,  int32_t,  int32_t,  int32_t,  int32_t,  const char *, const char *, int32_t)' {aka 'void (*)(void *, struct wl_output *, int,  int,  int,  int,  int,  const char *, const char *, int)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  211 |                         .geometry = nop,
      |                                     ^~~
../src/paper.c:211:37: note: (near initialization for 'out_listener.geometry')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:213:34: error: initialization of 'void (*)(void *, struct wl_output *, int32_t)' {aka 'void (*)(void *, struct wl_output *, int)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  213 |                         .scale = nop,
      |                                  ^~~
../src/paper.c:213:34: note: (near initialization for 'out_listener.scale')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:214:33: error: initialization of 'void (*)(void *, struct wl_output *, const char *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  214 |                         .name = nop,
      |                                 ^~~
../src/paper.c:214:33: note: (near initialization for 'out_listener.name')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:215:40: error: initialization of 'void (*)(void *, struct wl_output *, const char *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  215 |                         .description = nop
      |                                        ^~~
../src/paper.c:215:40: note: (near initialization for 'out_listener.description')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:254:27: error: initialization of 'void (*)(void *, struct zwlr_layer_surface_v1 *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  254 |                 .closed = nop,
      |                           ^~~
../src/paper.c:254:27: note: (near initialization for 'surface_listener.closed')
../src/paper.c:52:13: note: 'nop' declared here
   52 | static void nop() {}
      |             ^~~
../src/paper.c:361:9: warning: ignoring return value of 'fread' declared with attribute 'warn_unused_result' [-Wunused-result]
  361 |         fread((void*) frag_data[0], 1, f_size, f);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[7/8] Compiling C object glpaper.p/glad_glad.c.o
ninja: build stopped: subcommand failed.
```

### Additional context

glpaper is (seemingly) no longer being updated. It works as-is, but trips warnings with newer compilers (probably part of the larger GCC-15 issues)

### System metadata

Note: This is outdated, since the glpaper failure is blocking my rebuild against a later version of nixpkgs
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251202.418468a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xsdf4r7hl94n1a1kjj02ibs611jnmadn-source`
```

### Notify maintainers


@ccellado 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/485769
