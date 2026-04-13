From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {ikwiki,ikiwiki-full,imagemagick_light}: migrate to by-name
Date: Mon, 13 Apr 2026 18:10:32 +0000
Message-ID: <509652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509652
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors how the `ikiwiki-full` and `imagemagick_light` packages are defined by moving their configurations into separate files under `pkgs/by-name/`, and updates the main package set accordingly. It also improves the way `ImageMagick` is overridden for `ikiwiki` to use a larger variant.

**Package refactoring and relocation:**

* Moved the `ikiwiki` package definition from `pkgs/applications/misc/ikiwiki/default.nix` to `pkgs/by-name/ik/ikiwiki/package.nix`, and updated the way `ImageMagick` is injected using an override to select `imagemagickBig` for better compatibility.
* Moved the `ikiwiki-full` package configuration to a new file `pkgs/by-name/ik/ikiwiki-full/package.nix`, now using the override mechanism and removing the previous in-place definition from `all-packages.nix`.

* Moved the `imagemagick_light` package configuration to a new file `pkgs/by-name/im/imagemagick_light/package.nix`, encapsulating the override logic and removing its definition from `all-packages.nix`.

**Cleanup in package set:**

* Removed inline definitions of `ikiwiki`, `ikiwiki-full`, and `imagemagick_light` from `pkgs/top-level/all-packages.nix` to rely on the new modular package files.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509652
base-commit: b54790c8e15a53b2a656fef8e2f07f22c7526975
