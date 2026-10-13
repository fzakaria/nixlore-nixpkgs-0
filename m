From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.installer.{simpleUefiGrub,simpleUefiGrubSpecialisation}: Raise ESP size
Date: Tue, 13 Oct 2026 12:41:24 +0000
Message-ID: <573582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573582
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes both tests on aarch64-linux.

https://hydra.nixos.org/job/nixos/unstable/nixos.tests.installer-systemd-stage-1.simpleUefiGrub.aarch64-linux/all
https://hydra.nixos.org/job/nixos/unstable/nixos.tests.installer-systemd-stage-1.simpleUefiGrubSpecialisation.aarch64-linux/all
```
installer # installing the GRUB 2 boot loader into /boot...
installer # Installing for arm64-efi platform.
installer # /nix/store/l1xgj2jjaqxk01047fxz39wqcg8k0vfs-grub-2.14/sbin/grub-install: error: cannot copy `/nix/store/l1xgj2jjaqxk01047fxz39wqcg8k0vfs-grub-2.14/lib/grub/arm64-efi/erofs.mod' to `/boot/grub/arm64-efi/erofs.mod': No space left on device.
installer # /nix/store/1mlnz2lw3rhlx1y1b0kjbpsi1c484laz-install-grub.pl: installation of GRUB EFI into /boot failed: No such file or directory
installer # Failed to install bootloader
```
Same fix has been done for `nixosTests.installer-systemd-stage-1.simpleUefiSystemdBoot` in the past: https://github.com/NixOS/nixpkgs/commit/b0c47926f51f7d331150adc8d87b990faef45400

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573582
base-commit: b98edf16ea6a92209468ceaedd1ff8ad175935a7
