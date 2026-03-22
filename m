From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub2,grub2_{efi,ieee1275,light,pvgrub_image,xen,xen_pvh}: migrate to by-name
Date: Sun, 22 Mar 2026 22:48:40 +0000
Message-ID: <502332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502332
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of several `grub2` variants by moving their configuration from the monolithic `all-packages.nix` file into individual package definition files. This change improves maintainability and modularity by isolating each variant's configuration.

**Refactoring and modularization of grub2 variants:**

* Removed direct `grub2` variant definitions from `all-packages.nix`, reducing duplication and centralizing configuration.
* Added new package definition files for each `grub2` variant, each using `grub2.override` with the appropriate options:
  - `grub2_efi` now defined with `efiSupport = true;` in `grub2_efi/package.nix`
  - `grub2_ieee1275` now defined with `ieee1275Support = true;` in `grub2_ieee1275/package.nix`
  - `grub2_light` now defined with `zfsSupport = false;` in `grub2_light/package.nix`
  - `grub2_xen` now defined with `xenSupport = true;` in `grub2_xen/package.nix`
  - `grub2_xen_pvh` now defined with `xenPvhSupport = true;` in `grub2_xen_pvh/package.nix`
  - `grub2_pvgrub_image` now defined with `grubPlatform = "xen";` in `grub2_pvgrub_image/package.nix`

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502332
base-commit: 92d057c90ecc4e69c8a251c9c691f90e9149263a
