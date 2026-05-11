From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/43] various: migrate python3 packages to by-name
Date: Mon, 11 May 2026 22:15:25 +0000
Message-ID: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors multiple Python package definitions to consistently use the `python3Packages` attribute set for all Python dependencies and build helpers, instead of importing individual packages directly. This change improves maintainability, ensures all dependencies come from the same Python environment, and aligns with best practices for packaging in Nixpkgs. Additionally, several files have been moved to new locations, likely for organizational reasons.

The most important changes are:

**Python Dependency Refactoring:**

* All instances of direct imports of Python dependencies and build helpers (such as `buildPythonApplication`, `buildPythonPackage`, and individual Python packages like `click`, `psutil`, etc.) have been replaced with their equivalents from `python3Packages` in package definitions.

**File Reorganizations:**

* Multiple package definition files have been renamed and moved to new directory structures, reflecting a reorganization of the package tree for clarity and maintainability.

**Build Input Consistency:**

* All native and propagated build inputs for Python packages are now consistently sourced from `python3Packages`, reducing the risk of dependency mismatches and improving reproducibility.

**Special Handling and Comments:**

* Some packages now include comments or let-bindings to address special cases, such as ensuring compatibility with specific LLVM versions.

**No Functional Changes:**

* There are no changes to package versions, build logic, or functionality—this is a structural and dependency management refactor only.

These changes collectively improve the maintainability and reliability of Python package builds in the repository.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519173
base-commit: 0a94140b818fb7ad285830d9eab177514c1d24dc
