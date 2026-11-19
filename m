From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] nixos/amazon-image: add amazonImage.root
Date: Thu, 19 Nov 2026 21:21:41 +0000
Message-ID: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the commits of #590246, #590219, #590244 and #590320, which should be merged first. The last 2 commits are new.

`amazonImage.root = "first-boot"` builds an image without a root partition. systemd-repart creates root in the initrd on first boot, at the volume's full size. Root is never grown at runtime, so XFS works as a root file system: `amazonImage.rootFsType = "xfs"`.

It needs `amazonImage.store = "erofs"` and `nix.enable = false`. The image gets only a little smaller: 32 MiB less raw size and 4 MB less data in the VHD.

- `amazonImage.root` is `"image"`, the default and today's layout, or `"first-boot"`.
- `amazonImage.rootFsType` is ext4, the default, or xfs.
- Root is mounted by its GPT partition label.
- systemd-repart doesn't discard the new partition, since a new EBS volume already reads as zeros.
- `image-info.json` has no `partitions.root` for these images.

systemd-repart creates root on the disk that has the `nix-store` partition. A volume cloned from the image's volume, or from a running instance's root volume, has one too and must not be attached while the instance boots. On every boot, if more than one disk has a `nix-store` partition, the initrd stops in emergency mode before systemd-repart runs and writes to neither disk. Images with `root = "image"` and an erofs store have no such check. Their initrd mounts the store and root by label, so it can mount either from a clone. The README now says so.

What the image no longer writes into root:

- the Nix database, since Nix is off
- the system profile, now a tmpfiles link to `/run/booted-system`
- root's channel and `.nix-defexpr`, already off without Nix
- `/etc/nixos/configuration.nix`, since nothing can rebuild without Nix
- `amazonImage.contents`, now copied by tmpfiles on every boot where a file is missing

`/etc/NIXOS` and amazon-init's state are written at runtime, as before.

Boot time in QEMU:

| 10 GB disk | initrd | userspace | total |
|---|---|---|---|
| `"image"`, 1 boot | 3.68 s | 11.95 s | 18.64 s |
| `"first-boot"`, ext4, 3 boots | 4.86 to 5.23 s | 10.63 to 12.38 s | 18.56 to 20.64 s |

The initrd takes about 1.2 s longer, mostly waiting for udev to report the new partition. Its event arrives while systemd-repart holds the disk's lock, and then while udev re-reads the partition table. udevd retries locked events on a timer that allows 1 s of slack. Ordering systemd-repart after the image's partitions doesn't help, since the event that waits is the new partition's own. Userspace varies by about 2 s between boots, so the totals show no clear difference.

Time systemd-repart takes in the initrd, and the part of it mkfs takes:

| Disk | ext4 repart | ext4 mkfs | xfs repart | xfs mkfs |
|---|---|---|---|---|
| 20 GB | 342 ms | 69 ms | 550 ms | 64 ms |
| 100 GB | 432 ms | 160 ms | 788 ms | 82 ms |

These are QEMU numbers with discard off, the new default for `"first-boot"`. With discard on, QEMU took 2 to 14 ms to discard the partition. The repart times vary by about 200 ms between boots.

A tmpfs root with only `/var` on disk would need more than an option here. A kubeadm node writes `/etc/kubernetes`, `/etc/cni`, `/opt/cni`, SSH host keys and the machine ID outside `/var`, and each needs its own bind mount. That fits a separate profile better.

Tests:

- `ec2-image-root-first-boot`, `-xfs` and `-bios` check that root is created at boot with the expected partition label, file system label and type. They check that root fills the disk and survives a reboot with the same UUIDs, and that systemd-repart does nothing on the second boot. They also check that the other partitions are as built and that no units failed.
- `ec2-image-root-first-boot-two-disks` boots with systemd-boot and an empty disk that enumerates first. Root is created on the boot disk, and the other disk is left untouched.
- `ec2-image-root-first-boot-clone` boots with a clone of the image's volume at first boot, and with a clone of the booted volume at a later boot. Both times the initrd stops in emergency mode before systemd-repart runs, and neither disk changes.
- The existing `ec2-image` variants, `ec2-image-resize`, `ec2-image-root-growth`, `ec2-image-store-compression` and `ec2-nixops` pass.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590611
base-commit: f9049db6bf22140acbba6eb6cff398f8c4a941b0
