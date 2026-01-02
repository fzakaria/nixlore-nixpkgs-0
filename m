From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] icu: fix GCC 15 build on MinGW
Date: Fri, 02 Jan 2026 16:20:01 +0000
Message-ID: <476274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476274
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix ICU build failures on MinGW with GCC 15 caused by strict C++11 mode conflicts.

## Changes

ICU versions < 68 inject `-std=c++11` into MinGW builds when no `-std=` flag is already present in `CXXFLAGS`. With GCC 15's libstdc++ headers, strict C++11 mode trips over `__float128` hex-float literals (with the `Q` suffix) in `<limits>`, causing:
```
error: exponent has no digits
error: unable to find numeric literal operator 'operator""Q'
```
This PR modifies `pkgs/development/libraries/icu/make-icu.nix` to:
- Seed MinGW `CXXFLAGS` with a modern C++ dialect (`-std=gnu++17`) before `configure` runs
- Prevent ICU's `configure` from injecting `-std=c++11` into generated makefiles
- Avoid downgrading newer ICU releases (e.g., ICU 76+) that require C++17+

This fix applies to all ICU versions via the shared `make-icu.nix` builder.

## Validation

### Cross build (MinGW) - test both older and current ICU
`nix build .#pkgsCross.mingwW64.icu67 --no-link -L`

`nix build .#pkgsCross.mingwW64.icu --no-link -L`

### Native build (regression check)
`nix build .#icu67 --no-link -L`

`nix build .#icu --no-link -L`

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476274
base-commit: dd3662ec56b7f6456fbd36e76aefee4d7ccabf12
