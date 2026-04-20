From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] trace-cmd: migrate to by-name, modernize derivation
Date: Mon, 20 Apr 2026 19:36:21 +0000
Message-ID: <511847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511847
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This pull request refactors the packaging of the `trace-cmd` utility by moving its package definition to a new location and updating its implementation to follow modern Nix packaging practices. The main goal is to improve maintainability and consistency with other packages.

**Package refactoring and modernization:**

* Moved the `trace-cmd` package definition from `pkgs/os-specific/linux/trace-cmd/default.nix` to `pkgs/by-name/tr/trace-cmd/package.nix` to follow the new directory structure.
* Updated the package to use the `finalAttrs` argument in `stdenv.mkDerivation` for better attribute handling and future extensibility.
* Changed the source URL to reference `finalAttrs.version` instead of a hardcoded `version`, improving maintainability.
* Updated the closing of the derivation from `rec { ... }` to `(finalAttrs: { ... })` to match the new packaging style.

**Top-level package set update:**

* Removed the old reference to `trace-cmd` from `pkgs/top-level/all-packages.nix`, reflecting its migration to the new location and possibly a new inclusion mechanism.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511847
base-commit: 0f148f09406103ddd24749bdea08fcecfb8bf6eb
