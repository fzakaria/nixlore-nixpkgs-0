From: "dump247" <dump247@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sd-image: the non-installer image modules import the installation-CD profile, enabling ZFS by default
Date: Sat, 12 Sep 2026 18:58:06 +0000
Message-ID: <562666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562666
X-GitHub-Login: dump247
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Every non-installer SD-card image module imports `profiles/base.nix` — `sd-image-aarch64.nix`, `sd-image-armv7l-multiplatform.nix`, `sd-image-x86_64.nix` and `sd-image-riscv64-qemu.nix` all begin the same way:

```nix
  imports = [
    ../../profiles/base.nix
    ./sd-image.nix
  ];
```

That profile describes itself as the installation CD's package set:

```nix
# This module defines the software packages included in the "minimal"
# installation CD. It might be useful elsewhere.
```

Among other things it turns on ZFS wherever the platform supports it, and picks a host id so ZFS will work:

```nix
  boot.supportedFilesystems = lib.mkMerge [
    [ "ext2" "ext3" "ext4" "btrfs" "cifs" "f2fs" "ntfs" "vfat" "xfs" ]
    (lib.mkIf (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) {
      zfs = lib.mkDefault true;
    })
  ];

  # Configure host id for ZFS to work
  networking.hostId = lib.mkDefault "8425e349";
```

The image module is not the installer, though. The installer is a separate module that layers onto it:

```nix
# sd-image-aarch64-installer.nix
{
  imports = [
    ../../profiles/installation-device.nix
    ./sd-image-aarch64.nix
  ];

  # the installation media is also the installation target,
  # so we don't want to provide the installation configuration.nix.
  installer.cloneConfig = false;
}
```

And `profiles/installation-device.nix` does not import `profiles/base.nix`; it imports `installer/scan/detected.nix`, `installer/scan/not-detected.nix`, `clone-config.nix` and `installer/cd-dvd/channel.nix`. So the installation-CD package set reaches the installer *through* the plain image module, and every deployed SD-card system inherits it as a side effect.

Evaluating a configuration built on `sd-image-aarch64.nix`, with nothing overriding it:

```
$ nix eval --json ....config.boot.supportedFilesystems
{"btrfs":true,"cifs":true,"ext2":true,"ext3":true,"ext4":true,"f2fs":true,"ntfs":true,"vfat":true,"xfs":true,"zfs":true}

$ nix eval --raw ....config.networking.hostId
8425e349

$ nix eval --raw ....config.boot.zfs.modulePackage.drvPath
/nix/store/afw33x8iayj7sawjfdcg0bwqb5g0pvip-zfs-kernel-2.4.4-6.18.49.drv
```

### Why ZFS in particular matters

ZFS is out of tree, and its kernel module is marked broken outside a supported kernel window (`pkgs/os-specific/linux/zfs/generic.nix`):

```nix
      kernelIsCompatible =
        kernel:
        (lib.versionAtLeast kernel.version kernelMinSupportedMajorMinor)
        && (lib.versionAtLeast kernelMaxSupportedMajorMinor (lib.versions.majorMinor kernel.version));
```

```nix
        broken = buildKernel && !((kernelIsCompatible kernel) || enableUnsupportedExperimentalKernel);
```

With the default `allowBroken = false`, referring to a broken package is an evaluation failure rather than a warning. So a deployed image's buildability is coupled to ZFS supporting whatever kernel the configuration uses, over a filesystem such an image typically never mounts. An installer has good reason to recognize every filesystem it might encounter; a single-purpose board booting one ext4 card does not.

### This collision is already visible upstream

The module list in `nixos/modules/installer/sd-card/` contains a four-module chain that exists because of this. `sd-image-aarch64-new-kernel.nix` moves to the latest kernel:

```nix
{ pkgs, ... }:

{
  imports = [ ./sd-image-aarch64.nix ];

  boot.kernelPackages = pkgs.linuxPackages_latest;
}
```

which is exactly the configuration most likely to outrun ZFS's supported window. And then there is `sd-image-aarch64-new-kernel-no-zfs-installer.nix`, in full:

```nix
{ lib, ... }:

{
  imports = [ ./sd-image-aarch64-new-kernel-installer.nix ];

  boot.supportedFilesystems.zfs = lib.mkForce false;
}
```

That module's only purpose is to undo the default the `profiles/base.nix` import creates. The variant set has grown combinatorially along the same axis — `-new-kernel`, `-installer`, `-new-kernel-installer`, `-new-kernel-no-zfs-installer` — rather than the layering being changed.

### What does not currently reproduce

To be clear about what I did and did not observe: on `nixos-26.05` as pinned, ZFS supports the kernel, so no build fails today.

```
$ nix eval ....config.boot.zfs.modulePackage.meta.broken
false
$ nix eval --raw ....config.boot.zfs.modulePackage.name
zfs-kernel-2.4.4-6.18.49
```

The build failure is conditional on the configured kernel moving outside ZFS's supported window, which is the situation `-new-kernel-no-zfs-installer` was added for. I have not reproduced that failure myself; I am reporting the coupling that produces it.

What is true unconditionally today is the rest of it — the ZFS kernel module and userspace are in the closure of a plain SD-card image, the installer tooling from `profiles/base.nix` is in `environment.systemPackages`, and every such system shares the same default `networking.hostId`.

### Expected behavior

A non-installer SD-card image module should produce a deployable system rather than carry the installation CD's package set. Enabling ZFS and choosing a host id should be the installer's business, or the user's.

### Possible fixes

- **Move `profiles/base.nix` into the `-installer` variants**, or into `profiles/installation-device.nix`, leaving the plain modules with `sd-image.nix` and their board-specific configuration. The `-no-zfs-` variant then has nothing left to undo.
- **Narrower alternative** — keep `profiles/base.nix` where it is but stop defaulting ZFS on for these modules, leaving the rest of the filesystem set alone.

The first is a visible change for anyone who currently relies on an SD-card image shipping `parted`, `testdisk`, `smartmontools` and the rest of that list, which is worth weighing; the second leaves the installation-CD package set on deployed images but fixes the part that can break a build.

I have not tested either upstream, only the local workaround below.

### Workaround

The same one upstream's own no-zfs variant uses:

```nix
boot.supportedFilesystems.zfs = lib.mkForce false;
```

### Metadata

`nixos-26.05`, nixpkgs `c25784012c9982bca5b3e0de87e90bbdac8927d3`, kernel 6.18.49, ZFS 2.4.4, aarch64-linux, Raspberry Pi 3B.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562666
