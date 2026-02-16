From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zcash: migrate to by-name, modernize derivation
Date: Mon, 16 Feb 2026 15:40:37 +0000
Message-ID: <491082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491082
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `zcash` by moving its Nix expression to a new location and updating its build configuration. The main changes improve maintainability and consistency with Nixpkgs conventions.

**Refactoring and Relocation:**

* Moved the `zcash` package definition from `pkgs/applications/blockchains/zcash/default.nix` to `pkgs/by-name/zc/zcash/package.nix` to follow the by-name directory structure.

**Build System Improvements:**

* Updated the build to use `llvmPackages.stdenv` by default within the package definition, removing the need to override `stdenv` externally.
* Changed the `fetchFromGitHub` attribute from `rev` to `tag` for improved clarity and correctness, and updated attribute access to use `finalAttrs`.

* Updated the `cargoDeps` call to inherit attributes from `finalAttrs` for better consistency.
* Refactored the derivation to use the lambda style (`stdenv.mkDerivation (finalAttrs: { ... })`) for improved clarity and maintainability.

**Top-level Package Set Cleanup:**

* Removed the explicit `zcash` entry from `pkgs/top-level/all-packages.nix`, as it is now handled via the by-name structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491082
base-commit: 76040dbcaa8171e46dec06d55b80a45c695668ab
