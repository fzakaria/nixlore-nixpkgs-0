From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] accuweather: migrate accuweather to by name
Date: Tue, 02 Dec 2025 14:39:20 +0000
Message-ID: <467146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467146
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `accuweather` Python module to use the standardized `by-name` directory structure and updates its usage of Python package dependencies. The changes improve maintainability and consistency with modern Nixpkgs practices.

**Package relocation and refactoring:**

* Moved the `accuweather` package from `pkgs/development/python-modules/accuweather/default.nix` to `pkgs/by-name/ac/accuweather/package.nix`, aligning with the by-name packaging convention.

**Dependency management improvements:**

* Updated all dependencies and build inputs to reference `python3Packages` (e.g., `python3Packages.aiohttp` instead of `aiohttp`), ensuring compatibility with the Python 3.12+ environment and reducing potential dependency resolution issues.

**Python version compatibility:**

* Changed the version check to use `python3Packages.pythonOlder` for disabling the package on unsupported Python versions, improving reliability.

**Metadata and maintainers:**

* Updated the maintainers list to use the correct attribute path (`[ lib.maintainers.jamiemagee ]`), fixing a minor syntax issue.

**Top-level package set cleanup:**

* Removed the old reference to `accuweather` from `pkgs/top-level/python-packages.nix`, as it is now managed via the by-name directory.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467146
base-commit: 00f088c2fe4aae69181cddf918515e8f87bf7380
