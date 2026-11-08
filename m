From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xdelta: 3.1.0 -> 3.2.2
Date: Sun, 08 Nov 2026 21:18:04 +0000
Message-ID: <585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585119
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates xdelta from 3.1.0 to 3.2.2. the old source (jmacd/xdelta-gpl) is a frozen fork that stopped at v3.1.0 in 2018, 3.2.x only exists in jmacd/xdelta, so the src moves there. heads up: upstream relicensed from gpl2Plus to Apache-2.0 so `meta.license` changes to `asl20`, and the build system is now cmake instead of autotools

Changelog: https://github.com/jmacd/xdelta/releases/tag/v3.2.2

Changes:
- `src` now points to `jmacd/xdelta` instead of `jmacd/xdelta-gpl`
- Version 3.1.0 -> 3.2.2
- Migrate from `autoreconfHook` to `cmake` (`sourceRoot = "${finalAttrs.src.name}/xdelta3"`), drop the custom `checkPhase`/`installPhase`, the upstream tests now run through ctest
- `lzmaSupport` now maps to `XD3_LZMA_MODE`
- Armor mode needs BLAKE3, which upstream pulls with `FetchContent` (no network in the sandbox), so it is fed from `libblake3.src` with `FETCHCONTENT_SOURCE_DIR_BLAKE3` and `FETCHCONTENT_FULLY_DISCONNECTED`. note libblake3 is 1.8.7 and upstream pins 1.8.5
- Fix the broken `xdelta3.pc` (upstream template assumes a relative `CMAKE_INSTALL_LIBDIR`, nixpkgs passes an absolute one) with a `substituteInPlace` in `postPatch`
- `meta.license`: `gpl2Plus` -> `asl20`
- `meta.homepage` updated to https://jmacd.github.io/xdelta/ and added `meta.changelog`
- Add myself as maintainer

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585119
base-commit: 9167ed1cdfadf83ab7077a64ca3cf159dc7f0a99
