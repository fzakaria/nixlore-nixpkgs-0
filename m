From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] adwaita-qt: migrate to by-name, refactor
Date: Sun, 30 Nov 2025 14:37:51 +0000
Message-ID: <466580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466580
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `adwaita-qt` theme for Qt5 and Qt6 in Nixpkgs. The main changes include moving and updating the package definition, improving Qt5/Qt6 support, and simplifying the way the Qt6 variant is built.

**Refactoring and package improvements:**

* Moved and renamed the `adwaita-qt` package file from `pkgs/data/themes/adwaita-qt/default.nix` to `pkgs/by-name/ad/adwaita-qt/package.nix`, modernizing the file structure and updating the code to use the latest conventions.
* Updated the package definition to use attribute sets (`finalAttrs`) and improved the use of the `lib` namespace for licenses and platforms.

**Qt5/Qt6 support improvements:**

* Refactored build inputs to explicitly use `qt5.qtbase` for Qt5 and `qt6.qtwayland` for Qt6, and added a `useQt6` flag to toggle between Qt versions [[1]](diffhunk://#diff-6160d1d3777c88511ac39c4c7f11da525d335f8bf217e79091f87b7495a9cb24L37-R36) [[2]](diffhunk://#diff-6160d1d3777c88511ac39c4c7f11da525d335f8bf217e79091f87b7495a9cb24L46-R45).
* Updated the `src` attribute to use `tag` and `hash` instead of `rev` and `sha256` for fetching from GitHub, aligning with modern Nix best practices.

**Simplification of Qt6 variant:**

* Added a new `adwaita-qt6` package definition that simply overrides the main `adwaita-qt` package with `useQt6 = true`, reducing duplication and simplifying maintenance.
* Removed the old `adwaita-qt` and `adwaita-qt6` package definitions from `pkgs/top-level/all-packages.nix`, as the new approach supersedes them.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466580
base-commit: 5799d13c229925f3792fe5465438a01d57abbe1a
