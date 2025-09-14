From: "sevenpkgs" <sevenpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dwm
Date: Sun, 14 Sep 2025 08:54:41 +0000
Message-ID: <442855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442855
X-GitHub-Login: sevenpkgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Use the 'swallow' patch, https://dwm.suckless.org/patches/swallow/ (the 6.3 version) and try to build dwm.
```
  services.xserver.windowManager.dwm.package = pkgs.dwm.override {
    patches = [
      ./dwm-swallow-6.3.diff
    ];
  };
```
It is important to use this patch as it depends on `libxcb`, which isn't getting installed automatically for some reason. **This wasn't a problem until about a week ago.**

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307084744

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ql46y2s41nzili533cqrps70jijfs64x-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/33h9v0pkr6mz7vjamdqbsxll3mg3l3wb-dwm-swallow-6.3.diff
patching file config.def.h
Hunk #1 succeeded at 4 with fuzz 2 (offset 1 line).
Hunk #2 succeeded at 28 (offset 1 line).
patching file config.mk
Hunk #1 succeeded at 20 with fuzz 1.
patching file dwm.c
Hunk #2 succeeded at 97 (offset -1 lines).
Hunk #8 succeeded at 724 (offset 1 line).
Hunk #9 succeeded at 1103 (offset 11 lines).
Hunk #10 succeeded at 1124 (offset 11 lines).
Hunk #11 succeeded at 1159 (offset 11 lines).
Hunk #12 succeeded at 1874 (offset 37 lines).
Hunk #13 succeeded at 1903 (offset 37 lines).
Hunk #14 succeeded at 2172 (offset 37 lines).
Hunk #15 succeeded at 2391 (offset 37 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash PREFIX=/nix/store/59r5ry62f0yryld96hhyfkq855m6yp99-dwm-6.6 CC=gcc
cp config.def.h config.h
gcc -c -std=c99 -pedantic -Wall -Wno-deprecated-declarations -Os -I/usr/X11R6/include -I/usr/include/freetype2 -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_XOPEN_SOURCE=700L -DVERSION=\"6.6\" -DXINERAM>
gcc -c -std=c99 -pedantic -Wall -Wno-deprecated-declarations -Os -I/usr/X11R6/include -I/usr/include/freetype2 -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_XOPEN_SOURCE=700L -DVERSION=\"6.6\" -DXINERAM>
In file included from dwm.c:43:
/nix/store/ag8kgh3z3wflc7gx17x2qpx5rm5sxx9d-libx11-1.8.12-dev/include/X11/Xlib-xcb.h:7:10: fatal error: xcb/xcb.h: No such file or directory
    7 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [Makefile:12: dwm.o] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442855
