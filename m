From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maxima,maxima-ecl: migrate derivation to by-name, migrate override
Date: Wed, 25 Mar 2026 13:41:28 +0000
Message-ID: <503378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503378
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors how the `maxima` and `maxima-ecl` packages are defined and configured, improving maintainability and consistency. The main changes involve moving and updating the `maxima` package definition, introducing a new package file for `maxima-ecl`, and cleaning up package references in the top-level package list.

**Refactoring and package definition improvements:**

* Moved the `maxima` package definition from `pkgs/applications/science/math/maxima/default.nix` to `pkgs/by-name/ma/maxima/package.nix`, updated it to use `sbcl` as the default `lisp-compiler`, and made `lisp-compiler` an optional argument.
* Added a new package file `pkgs/by-name/ma/maxima-ecl/package.nix` that defines `maxima-ecl` as a variant of `maxima` using `ecl` as the `lisp-compiler`.

**Top-level package list cleanup:**

* Removed the old direct definitions of `maxima` and `maxima-ecl` from `pkgs/top-level/all-packages.nix` to align with the new package locations and definitions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503378
base-commit: a483ad68229c51cb4bc22152d0916be5bfa40982
