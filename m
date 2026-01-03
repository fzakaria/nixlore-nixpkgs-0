From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sat, 03 Jan 2026 16:07:32 +0000
Message-ID: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable `ffmpeg` cross-compilation by fixing its dependency chain.

This PR enables FFmpeg to build under MinGW cross-compilation by addressing platform gating (`meta.platforms`), pthread linkage, and build system issues in FFmpeg's dependency tree. All changes use MSYS2 MINGW-packages as the reference implementation.

This is submitted as a large PR because this was a required sidequest to get qt6 packages cross compiling, in this case `qt3d` consumes `qtmultimedia` which consumes `ffmpeg`).

## Dependencies
- #476272
-  #476281
- #476314
- #476269
- #476343

## Changes

### FFmpeg
- Remove `meta.broken` gate for MinGW
- Add `zvbi.dev` to inputs for pkg-config discovery

### Dependency fixes (ordered by dependency depth)

**termcap**: Fix K&R-style function prototypes for modern compilers (GCC 14+)

**db** (Berkeley DB): Enable MinGW builds
- Add `--enable-mingw` and winpthreads support
- Fix Windows header case sensitivity (`WinIoCtl.h` → `winioctl.h`)
- Disable replication on MinGW (MSYS2-aligned)

**tre**: Enable MinGW builds with MSYS2 patch stack

**libsystre**: Add new package (POSIX `regex.h` wrapper for MinGW, required by jack2)

**jack2**: Enable MinGW builds
- Apply MSYS2 patch stack
- Add libsystre, winpthreads, and format-security fix

**libevent**: Enable MinGW builds
- Switch to CMake+Ninja for MinGW (MSYS2 approach)
- Apply MSYS2 patch stack (8 patches)
- Disable tests/samples/mbedtls on MinGW

**unbound**: Disable libevent on MinGW (MSYS2-aligned; avoids callback type mismatch)

**mbedtls**: Add winpthreads on MinGW; relax `-Werror=format`

**librist**: Enable MinGW builds
- Add winpthreads and `-Dhave_mingw_pthreads=true`
- Fix `clock_gettime` redefinition clash with winpthreads

**zvbi**: Enable MinGW builds
- Add winpthreads (propagated for downstream `<pthread.h>` includes)
- Apply `-no-undefined` patch for libtool shared libs
- Disable tests/examples on MinGW

**xvidcore**: Fix MinGW import library naming (`libxvidcore.dll.a`)

**openapv**: Enable MinGW builds; fix winpthreads and pkg-config paths

**cjson**: Enable MinGW builds; disable `-Werror` custom flags

**fribidi**: Allow Windows platforms; gate tests on executable host

**libbluray**: Allow Windows platforms

**portaudio**: Allow Windows platforms; gate Unix-only backends

**libopenmpt**: Allow Windows platforms

**libsamplerate**: Enable MinGW builds (CMake+Ninja approach)

## Motivation

As I said, Qt6's multimedia stack (`qt3d -> qtmultimedia -> ffmpeg`) requires FFmpeg to cross-compile for MinGW. MSYS2 ships all these packages for mingw-w64, so I used them as reference.

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.ffmpeg --no-link -L`
`nix build .#pkgsCross.mingwW64.{libevent,unbound,gnutls,zvbi,libbluray,jack2,librist,openapv,cjson} --no-link -L`

### Native build (regression check)
`nix build .#ffmpeg --no-link -L`
`nix build .#{libevent,unbound,gnutls,zvbi,libbluray,jack2,librist,openapv,cjson} --no-link -L`

- Built on platform:
  - [x] x86_64-linux (cross to mingwW64)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476638
base-commit: 08008e2e9cb08722df3eacb8697936e6c8bf82b3
