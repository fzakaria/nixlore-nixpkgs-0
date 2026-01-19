From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: switch from rec to finalAttrs in buildPythonPackage
Date: Mon, 19 Jan 2026 22:56:56 +0000
Message-ID: <481785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481785
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors several Python package definitions to use the `finalAttrs` argument with `python3Packages.buildPythonPackage` instead of the older `rec` pattern. This change standardizes how attributes like `version`, `pname`, and `src` are referenced within each package, improving consistency and maintainability across the codebase.

Key changes by theme:

**Refactoring to Use `finalAttrs` Pattern:**
* Updated all package definitions to use `python3Packages.buildPythonPackage (finalAttrs: { ... })` instead of the previous `rec { ... }` syntax, enabling more robust and predictable attribute referencing.

**Consistent Attribute Referencing:**
* Replaced direct references to `version`, `pname`, and `src` with `finalAttrs.version`, `finalAttrs.pname`, and `finalAttrs.src` respectively throughout the package files, including in `src`, `tag`, `changelog`, and patch sections.

**Changelog and Metadata Updates:**
* Updated `changelog` and other metadata fields to use `finalAttrs.version` or `finalAttrs.src.tag` for constructing URLs, ensuring that metadata always matches the actual build inputs.

**Patch and Inherit Usage:**
* Changed patch sections and `inherit` statements to use `inherit (finalAttrs) version` or `pname` where appropriate, making sure patches receive the correct version values from the final attributes.

**Consistent Closing Syntax:**
* Updated all package definitions to close with `})` instead of `}` to match the new function argument style.

These changes modernize the packaging style and reduce the risk of attribute mismatches or future refactoring errors.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481785
base-commit: 83b67ce288b942d6e1253075303a5decd7a0b00b
