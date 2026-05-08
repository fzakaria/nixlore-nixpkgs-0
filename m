From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/39] various: switch to python3Packages set #1
Date: Fri, 08 May 2026 15:49:33 +0000
Message-ID: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors several Python package definitions to consistently use the `python3Packages` attribute set instead of the older `python3.pkgs` and `python3` references. This change helps standardize package definitions and improves maintainability across the codebase. All affected files in the `pkgs/by-name` directory now use `python3Packages` for build functions, dependencies, and native inputs.

**Refactoring to use `python3Packages`:**

* Updated all occurrences of `python3.pkgs.buildPythonApplication` and `python3.pkgs.buildPythonPackage` to use `python3Packages.buildPythonApplication` and `python3Packages.buildPythonPackage` respectively.

* Updated all dependency, build-system, native input, and propagated input references from `python3.pkgs` to `python3Packages`.

**Other related improvements:**

* In `pkgs/by-name/ac/ac-library/package.nix`, updated `nativeBuildInputs` and `nativeInstallCheckInputs` to use `python3Packages` instead of `python3.pkgs`.

* Added `python3Packages` to the argument list where necessary for consistency.

This refactor ensures all Python package expressions use the modern and consistent `python3Packages` attribute set, which is the recommended approach in Nixpkgs.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/518115
base-commit: 51aa5a0f8fcf8bfce8bc34501553116e3d39a4ea
