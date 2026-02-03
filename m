From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Tue, 03 Feb 2026 14:26:31 +0000
Message-ID: <486572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get an installer ISO recognised on some systems (PowerMacs for sure, prolly other CHRP-using POWER machines as well), it must be made with certain flags to xorriso that make it accessible as an HFS+ partition. (Changes for that will be submitted at a later date.)

When such an image is booted (DVD/USB, doesn't matter), GRUB works fine, but the kernel gets stuck. Undoing these flags and booting the resulting image (via firmware commands) goes all the way to the shell without issues.

Building the HFS+ module into the kernel seems to fix this.

Some older machines are also unable to read HFS+ and instead need HFS. Such a disc setup can't be produced with xorriso, and I don't have one of those machines to test anything on, but I assume it would also run into this issue. So build in HFS support too.

---

On PowerMacs, the graphical boot manager doesn't acknowledge USB drives, so a disc must be used to boot the installer.

The disc drives on PowerMacs are connected via IDE, and the kernel will get stuck while booting unless support for IDE (/ATA/whatever you want to call it) is built-in. There is also a config option for handling the specific controller used on these systems, so enable that as well.

---

https://github.com/user-attachments/assets/3a1a7ac7-2f08-40dd-99ef-3235273f90e6

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/486572
base-commit: ea3f2a5944fd762d535271b5e712d05af6c5ccb0
