From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: migrate python 3 packages to by-name
Date: Sat, 10 Jan 2026 21:01:27 +0000
Message-ID: <478818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478818
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors several Python package definitions to use the `python3Packages` attribute set and moves them to the `pkgs/by-name` directory. It also updates the way dependencies are specified and removes redundant package references from `all-packages.nix`. These changes help standardize Python packaging and improve maintainability.

**Python packaging refactor:**

* Updated package definitions (`namespaced-openvpn`, `pdd`, `persistent-evdev`, `tautulli`) to use `python3Packages.buildPythonPackage` or `python3Packages.buildPythonApplication` instead of the older `buildPythonPackage`/`buildPythonApplication` functions, and moved them to the `pkgs/by-name` directory.
* Updated dependency declarations in these packages to use the `python3Packages.<dependency>` format for better clarity and reliability.

**Improvements to package expression details:**

* Replaced usage of `sha256` with `hash` in `fetchFromGitHub` calls, and improved string interpolation for version and tag references.

* Updated maintainer and license fields for consistency and correctness.

**Top-level package cleanup:**

* Removed now-redundant explicit references to the moved packages in `all-packages.nix`, relying instead on the new locations and attribute sets.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/478818
base-commit: fb791e04cd73eb00e7b12c72cfe0285b33e5c6b3
