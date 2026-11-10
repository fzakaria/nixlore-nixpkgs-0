From: "sam-mosleh" <sam-mosleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iso-image: append a real GPT ESP so UEFI-only USB boot works
Date: Tue, 10 Nov 2026 17:47:06 +0000
Message-ID: <586283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586283
X-GitHub-Login: sam-mosleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

NixOS installation ISOs are not bootable from USB on UEFI firmware that requires a real EFI System Partition. These images use an overlapping hybrid partition table, which xorriso itself describes as an invalid GPT. This PR appends the EFI system partition after the ISO and records it in a valid GPT and replaces flags with the layout xorriso documents as a UEFI 2.4 compatible. CD boot still uses El Torito, and BIOS USB boot still uses the isohybrid MBR. I also built the minimal ISO from this tree, flashed it with `dd` to a USB stick, and installed NixOS from it on a bare metal with N150 CPU.

Fixes #359140, #427235 and other [similar ones](https://discourse.nixos.org/t/is-it-possible-to-generate-a-usb-boot-image-with-gpt-partitioning/30162).

Question 1: Not related to this PR but what about using GRUB2 instead of isolinux (syslinux isohybrid) MBR for legacy BIOS?

NOTE: This PR is LLM-assisted for investigation and proofreading.

## Workaround

My Intel Processor N150 is UEFI-only and has no legacy BIOS. I managed to repair the stick by running this:
```bash
> sudo fdisk -d /dev/rdisk4
0,0,0x00,-,0,0,0,0,0,0
284,6144,0xEF,-,1023,254,63,1023,254,63
0,0,0x00,-,0,0,0,0,0,0
0,0,0x00,-,0,0,0,0,0,0
> diskutil unmountDisk /dev/disk4
> sudo sgdisk -Z /dev/rdisk4
> sudo sgdisk -a 1 -n 1:284:6427 -t 1:EF00 /dev/rdisk4
> sudo sgdisk -p /dev/rdisk4
```
I’m documenting this workaround here in case this PR is not accepted, so that others having the same issue can find it.

### References
- [xorrisofs](https://manpages.debian.org/testing/xorriso/xorrisofs.1.en.html): More compliant with UEFI-2.4 is to decide for either MBR or GPT and to append a copy of the EFI System Partition in order to avoid overlap of ISO partition and EFI partition...

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586283
base-commit: f2269ab12b364086e1b5935581cb8c7413ae9088
