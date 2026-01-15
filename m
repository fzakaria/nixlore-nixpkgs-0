From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] formiko: migrate to by-name, switch to PEP 517, and update GTK deps
Date: Thu, 15 Jan 2026 15:22:27 +0000
Message-ID: <480394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480394
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging for the `formiko` Python application to modernize its build approach and move it to the new package set structure. The changes migrate the package to use `python3Packages`, update dependencies, and relocate the package file for consistency with the repository's organization.

**Migration to new package set and build system:**
- Moved the `formiko` package definition from `pkgs/applications/editors/formiko/default.nix` to `pkgs/by-name/fo/formiko/package.nix`, aligning it with the new by-name package structure.
- Updated the build process to use `python3Packages.buildPythonApplication` with `pyproject` support, and switched to using the `python3Packages` set for dependencies.
- Changed the dependency from `gtksourceview` to `gtksourceview4`, and added `python3Packages.pygobject3` as a dependency in the new format.

**Repository organization and cleanup:**
- Removed the old `formiko` package entry from `pkgs/top-level/all-packages.nix` as it is now managed under the new structure.

**Syntax and structure updates:**
- Updated the Nix expression syntax to use the new function style and attributes, improving maintainability and consistency.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/480394
base-commit: b375bb9ee861a2d7890c87d661f24bdd41c11a52
