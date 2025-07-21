From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprsplit`
Date: Mon, 21 Jul 2025 15:12:39 +0000
Message-ID: <427149.c3097188661@nixpkgs.nixlore.dev>
In-Reply-To: <427149@nixpkgs.nixlore.dev>
References: <427149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427149#issuecomment-3097188661
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if you `nix build github:nixos/nixpkgs/nixos-unstable#hyprlandPlugins.hyprsplit` (if I try it, it just downloads from the cache)? AFAICT [HM doesn't influence the derivation in any way](https://github.com/nix-community/home-manager/blob/13a83d1b6545b7f0e8f7689bad62e7a3b1d63771/modules/services/window-managers/hyprland.nix#L293)

Huh...

```
$ nix log /nix/store/q4fa37ax3h465gz1lfdgxz1yk1pf2n3k-hyprsplit-0.49.0.drv

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/953vnihi1fwm963x6f9fif2jhd78aa84-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0 --libdir=/nix/sto>
The Meson build system
Version: 1.8.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: hyprsplit
Project version: 0.1
C++ compiler for the host machine: g++ (gcc 15.1.0 "g++ (GCC) 15.1.0")
C++ linker for the host machine: g++ ld.mold 2.40.2
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/rxz7i1sj19nrcmyk4sg49i2h1vfaazby-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency hyprland found: YES 0.50.0
Run-time dependency pixman-1 found: YES 0.46.2
Run-time dependency libdrm found: YES 2.4.124
Build targets in project: 1

hyprsplit 0.1

  User defined options
    auto_features: enabled
    bindir       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/bin
    buildtype    : plain
    includedir   : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/include
    infodir      : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/share/info
    libdir       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/lib
    libexecdir   : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/libexec
    localedir    : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/share/locale
    mandir       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/share/man
    prefix       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0
    sbindir      : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/ac8gl7n529sp9684hwxpsbmjbgpjkvf4-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
...skipping...
The Meson build system
Version: 1.8.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: hyprsplit
Project version: 0.1
C++ compiler for the host machine: g++ (gcc 15.1.0 "g++ (GCC) 15.1.0")
C++ linker for the host machine: g++ ld.mold 2.40.2
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/rxz7i1sj19nrcmyk4sg49i2h1vfaazby-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency hyprland found: YES 0.50.0
Run-time dependency pixman-1 found: YES 0.46.2
Run-time dependency libdrm found: YES 2.4.124
Build targets in project: 1

hyprsplit 0.1

  User defined options
    auto_features: enabled
    bindir       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/bin
    buildtype    : plain
    includedir   : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/include
    infodir      : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/share/info
    libdir       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/lib
    libexecdir   : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/libexec
    localedir    : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/share/locale
    mandir       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/share/man
    prefix       : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0
    sbindir      : /nix/store/0dmn0dp0w4jy98ddsg43pg31679pngaj-hyprsplit-0.49.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/ac8gl7n529sp9684hwxpsbmjbgpjkvf4-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/vvnz0cx28sn50nx7z1pylc9716sxm7bp-hyprland-0.50.0-dev/include -I/nix/>
../src/main.cpp: In function 'SDispatchResult swapActiveWorkspaces(std::string)':
../src/main.cpp:209:22: error: 'class CWorkspace' has no member named 'moveToMonitor'
  209 |         PWORKSPACEA->moveToMonitor(PMON2->m_id);
      |                      ^~~~~~~~~~~~~
../src/main.cpp:234:22: error: 'class CWorkspace' has no member named 'moveToMonitor'
  234 |         PWORKSPACEB->moveToMonitor(PMON1->m_id);
      |                      ^~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
```

Same error
