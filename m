From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `mame` on `*-darwin` (missing `sdl3`)
Date: Sun, 01 Mar 2026 05:38:06 +0000
Message-ID: <495438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495438
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```console
$ # On macOS, either:
$ nix-build '<nixpkgs>' -A mame
$ # or:
$ nix build 'nixpkgs#mame'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

[`x86_64`](https://hydra.nixos.org/build/322988757), [`aarch64`](https://hydra.nixos.org/build/322988759)

### Relevant log output
```console
[…]
sh: sw_vers: command not found
Package sdl3 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sdl3.pc'
to the PKG_CONFIG_PATH environment variable
No package 'sdl3' found
Package sdl3 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sdl3.pc'
to the PKG_CONFIG_PATH environment variable
No package 'sdl3' found
Package sdl3 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sdl3.pc'
to the PKG_CONFIG_PATH environment variable
No package 'sdl3' found
Package sdl3 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sdl3.pc'
to the PKG_CONFIG_PATH environment variable
No package 'sdl3' found
Package sdl3 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sdl3.pc'
to the PKG_CONFIG_PATH environment variable
No package 'sdl3' found
[…]
Compiling src/osd/modules/input/input_common.cpp...
Compiling src/devices/bus/a800/sic.cpp...
Compiling src/devices/bus/a800/sparta.cpp...
../../../../../src/osd/modules/input/input_common.cpp:32:10: fatal error: 'SDL3/SDL.h' file not found
   32 | #include <SDL3/SDL.h>
      |          ^~~~~~~~~~~~
1 error generated.
make[2]: *** [osd_sdl3.make:1292: ../../../../osx_clang/obj/x64/Release/osd_sdl3/src/osd/modules/input/input_common.o] Error 1
make[1]: *** [Makefile:19: osd_sdl3] Error 2
make[1]: *** Waiting for unfinished jobs....
[…]
```
### Additional context

The most recent version of MAME ([0.286](https://github.com/mamedev/mame/releases/tag/mame0286), which was added to Nixpkgs in #494243) adds support for SDL3. For some reason, the derivation seems to end up trying to build the SDL3 variant of MAME instead of the SDL2 variant, even though `buildInputs` still only contains `SDL2` (a.k.a. `sdl2-compat`), and fails because it can't find `SDL3/SDL.h`.

The Linux builds ([`x86_64`](https://hydra.nixos.org/build/322988761), [`aarch64`](https://hydra.nixos.org/build/322988763)) seem to end up building the SDL3 version of MAME as well, but are actually succeeding. ~~I guess enough of `sdl3` is making it into the path through `sdl2-compat` to make it work. Not sure why that's different between the two platforms.~~ **Edit**: Nope - This is actually because upstream only changed the default OSD to `sdl3` on macOS, and left it on `sdl` for other platforms. See https://github.com/NixOS/nixpkgs/pull/495586#issuecomment-3982066609.

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/5xgk3f6y9b8nlq99v3p18yfs11xjjjq6-nixpkgs/nixpkgs`
   - Note: the channel above isn't on the failing version yet, but I can reproduce when manually checking out #494243 or later, or using the flake.

### Notify maintainers

`mame` maintainers: @thiagokokada @DimitarNestorov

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495438
