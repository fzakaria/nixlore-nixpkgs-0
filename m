From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apksigcopier: update apksigcopier to use python3Packages, use finalAttrs
Date: Thu, 05 Feb 2026 17:14:22 +0000
Message-ID: <487354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487354
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the `package.nix` file for the `apksigcopier` package to modernize its usage of Python packaging in Nix and improve maintainability. The main changes involve switching to `python3Packages`, updating function syntax, and making variable usage more explicit and robust.

**Python packaging modernization:**
* Switched from using `python3.pkgs.buildPythonApplication rec { ... }` to the more modern `python3Packages.buildPythonApplication (finalAttrs: { ... })` function syntax, improving clarity and maintainability.

* Replaced all references to `python3.pkgs` with `python3Packages` for consistency with current Nixpkgs best practices.

**Variable handling improvements:**
* Updated usage of variables such as `version` and `pname` to use `finalAttrs.version` and hardcoded `apksigcopier` where appropriate, ensuring correctness in build and install scripts.

**Build and install script fixes:**
* Fixed the man page build and install steps to use the correct file name `apksigcopier.1` directly rather than relying on the `pname` variable.
* Updated the install check phase to reference `finalAttrs.version` for more robust version checking.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487354
base-commit: 3d62efcd6295fc8a1347ac119a75115b1226457d
