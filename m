From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libavif: fix MinGW cross build
Date: Fri, 02 Jan 2026 20:11:43 +0000
Message-ID: <476353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476353
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MinGW/Windows cross-compilation support for libavif.

## Dependencies

- #476339 
- #476344 

## Changes

### Cross build hygiene
- Use `buildPackages.*` for build-time tooling (`cmake`, `pkg-config`)
- Gate `makeWrapper` usage to native builds only (cross builds don't need wrapper scripts)
- Disable apps and tests in cross builds (can't execute target binaries on the build machine)

### MinGW import library detection
- Fix `cmake/Modules/Findaom.cmake` to recognize MinGW import libraries (`libaom.dll.a`)
- Upstream's CMake module treats any file ending in `.a` as static, causing linker failures on MinGW with bogus `*-NOTFOUND` tokens

### gdk-pixbuf loader cache updates
- For native builds: update cache directly using `gdk-pixbuf-query-loaders`
- For cross builds with emulator (wine): attempt cache update via emulator; make non-fatal (`|| true`) since wine may be incomplete in the build environment
- For cross builds without emulator: skip cache update

## Motivation

libavif is a key component of the image processing stack. MinGW support is needed to enable Windows cross builds for applications that depend on AVIF image format support (e.g., via gdk-pixbuf).

The primary blockers were:
1. **Evaluation failure**: wrapper hooks pulled in target `bash`, which is unsupported on Windows
2. **Build failure**: CMake's `Findaom.cmake` module misidentified MinGW import libraries as static archives
3. **Install failure**: attempting to run target binaries directly in cross builds

Reference: MSYS2 `mingw-w64-libavif` packaging

This depends on `mingw-libyuv` and `mingw-gdk-pixbuf`.

## Validation
### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.libavif --no-link -L`

### Native build (regression check)
`nix build .#libavif --no-link -L`

## Things done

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
- [x] Tested basic functionality of all binary files (library builds; apps/tests disabled in cross builds).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476353
base-commit: 7f85202eea1eb6e97ae362bd203c51d11559ca77
