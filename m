From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/44] various: migrate i3 window managers to by-name, modernize derivations
Date: Wed, 18 Feb 2026 16:32:47 +0000
Message-ID: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors and modernizes the packaging of various i3-related utilities in the Nixpkgs repository. The main focus is on migrating package definitions to a new directory structure, updating to newer Nix packaging conventions, and improving dependency handling for Python and Rust packages. Several hash attributes are also updated for improved consistency.

**Migration and Refactoring:**

* All i3-related package definitions are moved from `pkgs/applications/window-managers/i3/` to the new `pkgs/by-name/i3/` directory, and files are renamed for consistency.

* Package expressions are updated to use the `finalAttrs` pattern and function application style instead of the older `rec` attribute set style, aligning with modern Nixpkgs best practices.

**Python Packaging Improvements:**

* Python packages now use `python3Packages.buildPythonPackage` or `buildPythonApplication` with the `pyproject` flag and explicit dependency lists, replacing legacy patterns. This makes dependency management clearer and more robust.

**Rust and C Packaging Updates:**

* Rust and C package expressions are modernized to use the `finalAttrs` style and update attribute names from `sha256` to `hash` for source integrity checks.

**Dependency and Build Improvements:**

* Some build inputs and install flags are updated to use values from `finalAttrs`, ensuring correct versioning and reproducibility.

* The `cairo` dependency in `i3lock` is now overridden to enable `xcbSupport`, ensuring proper build functionality.

**Hash Attribute Standardization:**

* All package sources and patches now consistently use the `hash` attribute instead of `sha256`, and values are updated as needed for correctness.

These changes collectively bring the i3-related packaging up to date with current Nixpkgs standards, improve maintainability, and ensure more reliable builds.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491803
base-commit: c1829b74d8b9875605d8a9fbd0d7bb815f6f69ed
