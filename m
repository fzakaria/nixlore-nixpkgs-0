From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Sat, 04 Apr 2026 03:54:27 +0000
Message-ID: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

I added `duckdb`'s C++ libraries as a build dependency for `duckdb-ffi`, in similar manner as `libtorch-ffi`. This should help with https://github.com/Tritlo/duckdb-haskell/issues/4.

There is a test that fails, that will be fixed upstream (https://github.com/Tritlo/duckdb-haskell/issues/8). Disabled that test for now, since a PR (https://github.com/Tritlo/duckdb-haskell/pull/9) will be fixing that soon.

- ~~updated `duckdb` to v1.5.1 to support `duckdb-ffi` v1.5; `duckdb` follows semantic versioning so this should not break anything~~ already updated in `master`
- ~~patched `duckdb-simple` (https://github.com/Tritlo/duckdb-haskell/pull/11) and `beam-duckdb` (https://github.com/haskell-beam/beam/pull/790) to work with `duckdb` v1.5~~
- pinned `duckdb-simple` to `< 0.1.5`  to avoid some breaking changes in 0.1.5 above

- Built on platform:
  - [X] x86_64-linux (wsl)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [X] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (see section above)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506489
base-commit: c49734eefc608da54f72ff8534492b500a3c1bf9
