From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] krunvm: migrate to by-name, switch to finalAttrs, strictDeps, and structuredAttrs
Date: Sat, 13 Jun 2026 18:14:51 +0000
Message-ID: <531432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531432
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging and inclusion of the `krunvm` package in the codebase. The main changes involve moving the package to a new location, updating its build setup for improved maintainability and compatibility, and removing a redundant package reference from the top-level package list.

**Package refactoring and improvements:**

* Moved the `krunvm` package definition from `pkgs/applications/virtualization/krunvm/default.nix` to `pkgs/by-name/kr/krunvm/package.nix`, aligning with the new package organization structure.
* Updated the derivation to use the new `stdenv.mkDerivation (finalAttrs: { ... })` syntax, ensuring more structured and future-proof attribute handling. [[1]](diffhunk://#diff-22d87ff78960053aed6fd00db84bd2cc58ea974ddc0ee01dab00475e766eb099R10-R43) [[2]](diffhunk://#diff-22d87ff78960053aed6fd00db84bd2cc58ea974ddc0ee01dab00475e766eb099L80-R83)
* Changed the way the GitHub source is fetched by using the `tag` attribute instead of `rev`, and updated attribute inheritance for better clarity and correctness.
* Improved Darwin support by referencing `darwin.sigtool` directly in `nativeBuildInputs` and removing the explicit inheritance of `sigtool` in the top-level package list. [[1]](diffhunk://#diff-22d87ff78960053aed6fd00db84bd2cc58ea974ddc0ee01dab00475e766eb099R10-R43) [[2]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L2481-L2484)

**Top-level package list cleanup:**

* Removed the explicit `krunvm` entry from `pkgs/top-level/all-packages.nix`, as the package is now handled through the new structure.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531432
base-commit: b294847af6c20e265ff41a9279238010cb2e45e6
