From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] evilwm: migrate to by-name, use strictDeps and structuredAttrs
Date: Mon, 13 Apr 2026 14:27:14 +0000
Message-ID: <509588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509588
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and modernizes the packaging of the `evilwm` window manager. The package definition is moved to the new by-name directory, and the package expression is updated to use the latest Nix conventions. The way patches are handled is also improved for better configurability.

Key changes:

**Package location and structure updates:**
* Moved the `evilwm` package definition from `pkgs/applications/window-managers/evilwm/default.nix` to `pkgs/by-name/ev/evilwm/package.nix`, aligning with the by-name directory structure.

**Modernization and patch handling:**
* Updated the package to use the `mkDerivation` lambda form (`mkDerivation (finalAttrs: { ... })`) and replaced direct string interpolation with `finalAttrs.version` for clarity and consistency.
* Improved patch handling by combining user-specified patches from `config.evilwm.patches` with the default `patches` argument, making it more flexible and idiomatic.

* Removed the explicit inheritance of `patches` in favor of the new patch handling approach.

**Top-level package cleanup:**
* Removed the now-unnecessary explicit patch configuration for `evilwm` in `all-packages.nix`, since patch handling is now encapsulated in the package definition itself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509588
base-commit: b3ea70d6d2b4912d54beffbf4cce9739581e8ed3
