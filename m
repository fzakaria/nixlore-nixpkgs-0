From: "timblaktu" <timblaktu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] nixos/qemu-vm: add bootDiskAdditionalSpace option for bootloader-enabled VMs
Date: Wed, 04 Feb 2026 01:05:59 +0000
Message-ID: <486788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486788
X-GitHub-Login: timblaktu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `virtualisation.bootDiskAdditionalSpace` option to configure additional disk space beyond the NixOS closure when `useBootLoader = true`.

## Problem

When `virtualisation.useBootLoader = true`, `qemu-vm.nix` creates a `systemImage` via `make-disk-image.nix` with `additionalSpace = "0M"` hardcoded. This means the backing disk image is sized *exactly* to fit the NixOS closure with zero free space.

**Consequence:** Any runtime writes fail with `ENOSPC` (no space left on device):
- NixOS integration tests that write runtime data
- Container runtimes pulling images (Docker, Podman)
- Databases writing journals or data files
- Applications creating logs or temporary files

**The existing `virtualisation.diskSize`** only controls the qcow2 *overlay* size, not the backing `systemImage`. This distinction is subtle and undocumented, leading users to expect `diskSize` to control total available space.

## Related Context

The pattern of needing configurable disk space is well-established:
- **VirtualBox module** exposes `virtualisation.virtualbox.guest.baseImageFreeSpace` for the same purpose
- **make-disk-image.nix** defaults to `additionalSpace = "512M"`, suggesting this headroom is expected—qemu-vm.nix overriding to "0M" appears unintentional

## Changes

- **New option:** `virtualisation.bootDiskAdditionalSpace` (type: string, default: "512M")
- **Wiring:** Passes configured value to `make-disk-image.nix` `additionalSpace` parameter
- **Test:** New `qemu-vm-bootdisk-space` test validating the option works

## Test plan

- [x] Existing `nixosTests.systemd-boot.basic` passes
- [x] New `nixosTests.qemu-vm-bootdisk-space` passes (tests default 512M, custom 1G, minimal 64M configurations)

## Notes for reviewers

**Behavioral change:** Default increases from "0M" to "512M" additional space. This matches `make-disk-image.nix`'s own default and provides reasonable headroom. Users wanting the old behavior can set `bootDiskAdditionalSpace = "0M"`.

**Why a new option vs. respecting `diskSize`?** The existing `virtualisation.diskSize` controls the qcow2 overlay size, not the backing systemImage. Overloading it would conflate two distinct concepts. A dedicated option is clearer and doesn't change overlay behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486788
base-commit: 15051cd1652ce24da5f2e32d5e8623735d39d3b1
