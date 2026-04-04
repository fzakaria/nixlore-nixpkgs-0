From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] boomerang: migrate to by-name, modernize derivation
Date: Sat, 04 Apr 2026 14:08:08 +0000
Message-ID: <506637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506637
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging and location of the `boomerang` decompiler in the Nixpkgs repository, modernizing its expression and updating dependencies to use the `libsForQt5` set. The changes also improve the package's maintainability by relocating it to the `by-name` directory structure.

Key changes:

**Package relocation and modernization:**
* Moved the `boomerang` package from `pkgs/development/tools/boomerang/default.nix` to `pkgs/by-name/bo/boomerang/package.nix`, aligning with the by-name directory convention.
* Updated the package expression to use the `finalAttrs` argument style instead of `rec`, improving consistency with modern Nixpkgs practices.

**Dependency and build improvements:**
* Switched dependencies from `qtbase` and `wrapQtAppsHook` to `libsForQt5.qtbase` and `libsForQt5.wrapQtAppsHook`, ensuring compatibility with the Qt5 ecosystem and simplifying dependency management.

* Updated the source fetcher to use the `tag` and `hash` attributes, and explicitly set the repository name, improving clarity and reproducibility.

**Repository maintenance:**
* Removed the old reference to `boomerang` from `pkgs/top-level/all-packages.nix`, as the package is now managed via the by-name directory.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506637
base-commit: 5c6966bdd57fe30e8d7c9db0290543700969bcff
