From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gscrabble: migrate to by-name, update to 1.6+ordissimo1
Date: Thu, 15 Jan 2026 17:03:27 +0000
Message-ID: <480420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480420
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates and modernizes the packaging of the `gscrabble` game for Nixpkgs. The package has been moved to the `by-name` directory, updated to a newer upstream version, migrated to GTK4, and its build inputs and installation logic have been improved for better compatibility and maintainability.

Key changes:

**Package update and migration:**
* Updated `gscrabble` to version 1.6 from a new upstream repository and tag, replacing the old unstable version and owner.
* Migrated the package from `pkgs/games/gscrabble/default.nix` to `pkgs/by-name/gs/gscrabble/package.nix` as part of the by-name reorganization.

**Build system and dependencies:**
* Switched from using `buildPythonApplication` directly to `python3Packages.buildPythonApplication` and updated the build format and dependency handling (`dependencies` instead of `propagatedBuildInputs`).

* Updated dependencies to use GTK4 instead of GTK3 and referenced Python dependencies from `python3Packages`.

**Installation and packaging improvements:**
* Added a custom `installPhase` to ensure files are installed into appropriate locations and the executable is properly set up.
* Removed the `broken = true;` meta attribute, as the package is now updated and buildable.

**Top-level package list cleanup:**
* Removed the old top-level reference to `gscrabble` from `all-packages.nix`, as the package is now handled via the by-name mechanism.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480420
base-commit: 7ced29ccdf8211897b7e6bdfa3ea6295c007aad5
