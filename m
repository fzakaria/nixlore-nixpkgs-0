From: "as3ii" <as3ii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stage-1-init: looks for swap before mounting filesystems when hibernation is configured
Date: Mon, 12 Jan 2026 20:56:15 +0000
Message-ID: <479485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479485
X-GitHub-Login: as3ii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using a swapfile in a btrfs subvolume configured for hibernation, stage-1-init wait for the swapfile to appear before the root FS and other subvolumes are mounted, wasting 20s in the boot process. I don't know if it is relevant, but I'm using systemd-boot


### Steps to reproduce

- setup a btrfs root FS with various subvolumes
- in a `swap` subvolume setup a swapfile (using `btrfs filesystem mkswapfile`)
- in `hardware-configuration.nix` setup the swapfile, for hibernation use:
```
  swapDevices = [{ device = "/swap/swapfile"; }];
  boot.resumeDevice = "/swap/swapfile";
  boot.kernelParams = [ "resume_offset=103867648" ];
  powerManagement.enable = true;
```
- switch and reboot


### Expected behaviour

lookup for swapfiles after the containing FS and subvolumes are mounted

### Screenshots

_No response_

### Relevant log output

```console
loading module amdgpu...
loading module btrfs...
loading module dm_mod...
running udev...
Starting systemd-udevd version 258.2
Passphrase for /dev/disk/by-uuid/${LUKS_UUID}:
Verifying passphrase for /dev/disk/by-uuid/${LUKS_UUID}... - success
starting device mapper and LVM...
Scanning for Btrfs filesystems
registered: /dev/mapper/cryptroot
waiting for device /swap/swapfile to appear.......................
mounting /dev/disk/by-uuid/${BTRFS_UUID} on /...
mounting /dev/disk/by-uuid/${BTRFS_UUID} on /nix...
```

### Additional context

this is my current (cencored) `hardware-configuration.nix`:
```nix
{ config, lib, modulesPath, ... }:

{
  imports =
    [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "thunderbolt" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" "ntsync" ];
  boot.extraModulePackages = [ ];

  # root luks FS
  boot.initrd.luks.devices."cryptroot".device = "/dev/disk/by-uuid/LUKS_UUID";

  fileSystems."/" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "compress=zstd:2" "autodefrag" "subvol=@" ];
    };

  fileSystems."/btrfs_root" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "autodefrag" ];
    };

  fileSystems."/snapshot" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "compress=zstd:2" "autodefrag" "subvol=@snapshot" ];
    };

  fileSystems."/home" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "compress=zstd:2" "autodefrag" "subvol=@home" ];
    };

  fileSystems."/root" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "compress=zstd:2" "autodefrag" "subvol=@root" ];
    };

  fileSystems."/nix" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "compress=zstd:2" "autodefrag" "subvol=@nix" ];
    };

  fileSystems."/swap" =
    {
      device = "/dev/disk/by-uuid/ROOT_UUID";
      fsType = "btrfs";
      options = [ "discard=async" "noatime" "autodefrag" "subvol=@swap" ];
    };

  fileSystems."/boot" =
    {
      device = "/dev/disk/by-uuid/BOOT_UUID";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };

  swapDevices = [{ device = "/swap/swapfile"; }];
  # Hibernation stuff
  boot.resumeDevice = "/swap/swapfile";
  boot.kernelParams = [ "resume_offset=103867648" ];
  powerManagement.enable = true;

  zramSwap = {
    enable = true;
    priority = 10;
    algorithm = "zstd";
  };
  # Drastically reduce latency and increase IOPS (but reduces raw speed) when using zram+zstd
  # This may reduce the performance of on-disk swap
  # See: https://notes.xeome.dev/notes/Zram#conclusion
  boot.kernel.sysctl."vm.page-cluster" = 0; # Default value: 3

  # Some default options
  networking.useDHCP = lib.mkDefault true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}

```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@JulienMalka 
@ElvishJerricco 
sorry if I mentioned the wrong maintainers, many boot-related modules don't have any `meta.maintainers` attribute

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479485
