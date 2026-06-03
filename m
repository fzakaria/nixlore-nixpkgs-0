From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 08:37:48 +0000
Message-ID: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After switching to `boot.initrd.systemd.enable = true;` my system no longer boots. After entering the correct LUKS password I'm thrown into emergency mode. Dismissing the message puts me into an eternal “A start job is running”, see the screenshot.

### Steps to reproduce

I built a minimal QEMU VM based on the latest NixOS 26.05 image using the script below, which initially sets `boot.initrd.systemd.enable = false;`  after the first (successful) boot with the old script stage 1, I changed to `boot.initrd.systemd.enable = true;`  and removed `boot.initrd.postMountCommands` for now. This results in an unbootable system.

`nixos-encrypted-zfs.sh`
```bash
#!/usr/bin/env bash

set -eux

DEVICE="/dev/sda"

sgdisk -og "${DEVICE}"
sgdisk -n 0:0:+2048M -t 0:ef00 "${DEVICE}"
sgdisk -n 0:0:+64M -t 0:8309 "${DEVICE}"
sgdisk -n 0:0:+8192M -t 0:8309 "${DEVICE}"
sgdisk -n 0:0:0 -t 0:a504 "${DEVICE}"

# Format boot
mkfs.vfat -F32 -n BOOT "${DEVICE}1"

# Format and open cryptkey
cryptsetup luksFormat "${DEVICE}2"
cryptsetup open "${DEVICE}2" cryptkey

# Generate key
echo "" > newline
dd if=/dev/zero bs=1 count=1 seek=1 of=newline
dd if=/dev/urandom bs=32 count=1 | od -A none -t x | tr -d '[:space:]' | cat - newline > hdd.key
dd if=hdd.key of=/dev/mapper/cryptkey 
dd if=/dev/mapper/cryptkey bs=64 count=1

# Format and open swap
cryptsetup luksFormat --key-file=/dev/mapper/cryptkey --keyfile-size=64 "${DEVICE}3"
cryptsetup open --key-file=/dev/mapper/cryptkey --keyfile-size=64 "${DEVICE}3" cryptswap
mkswap /dev/mapper/cryptswap
swapon /dev/mapper/cryptswap

# Format and open root
zpool create -f \
	-o ashift=12 \
	-O compression=zstd-3 \
	-O encryption=aes-256-gcm \
	-O keyformat=hex \
	-O keylocation=file:///dev/mapper/cryptkey \
	-O mountpoint=none \
	-O acltype=posixacl \
	-O xattr=sa \
	-O atime=off \
	-R /mnt rpool "${DEVICE}4"

# Make datasets
mount -t tmpfs none -o defaults,size=8G,mode=755 /mnt
mkdir -pv /mnt/{boot,nix,root,home,persist,opt,scratch,var/lib,var/log}
mount -o umask=077 "${DEVICE}1" /mnt/boot/
zfs create -p -o mountpoint=legacy rpool/local/nix
mount -t zfs rpool/local/nix /mnt/nix
zfs create -p -o mountpoint=legacy rpool/local/home
mount -t zfs rpool/local/home /mnt/home
zfs create -p -o mountpoint=legacy rpool/local/root
mount -t zfs rpool/local/root /mnt/root
zfs create -p -o mountpoint=legacy rpool/local/persist
mount -t zfs rpool/local/persist /mnt/persist
zfs create -p -o mountpoint=legacy rpool/local/opt
mount -t zfs rpool/local/opt /mnt/opt
zfs create -p -o mountpoint=legacy rpool/local/scratch
mount -t zfs rpool/local/scratch /mnt/scratch
zfs create -p -o mountpoint=legacy rpool/local/var/lib
mount -t zfs rpool/local/var/lib /mnt/var/lib
zfs create -p -o mountpoint=legacy rpool/local/var/log
mount -t zfs rpool/local/var/log /mnt/var/log

# Generate config
nixos-generate-config --root /mnt

CRYPTKEY="$(blkid -o export "${DEVICE}2" | grep "^UUID=")"
CRYPTKEY="${CRYPTKEY#UUID=*}"

CRYPTSWAP="$(blkid -o export "${DEVICE}3" | grep "^UUID=")"
CRYPTSWAP="${CRYPTSWAP#UUID=*}"

HOSTID="$(dd if=/dev/urandom bs=4 count=1 | od -A none -t x | tr -d '[:space:]')"

cat > /mnt/etc/nixos/luks-configuration.nix <<EOF
{ lib, ... }:

{
  boot.initrd.availableKernelModules = [ "aesni_intel" "cryptd" ];
  networking.hostId = "$HOSTID";
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.devNodes = "/dev/disk/by-partuuid";
  boot.initrd.luks.devices = {
    cryptkey = {
      device = "/dev/disk/by-uuid/$CRYPTKEY";
    };

    cryptswap = {
      device = "/dev/disk/by-uuid/$CRYPTSWAP";
      keyFile = "/dev/mapper/cryptkey";
      keyFileSize = 64;
    };
  };

  boot.initrd.postMountCommands = ''
    # Don't keep the cryptkey available all the time.
    cryptsetup close /dev/mapper/cryptkey
  '';  
  boot.initrd.systemd.enable = false;

  boot.zfs.forceImportRoot = true;
  boot.zfs.requestEncryptionCredentials = [ "rpool" ];

  fileSystems."/var/log".neededForBoot = true;

  users.mutableUsers = false;
  users.users.root.initialHashedPassword = "";
}
EOF
sed -i'' -e'/hardware-configuration.nix/a\' -e'      ./luks-configuration.nix' /mnt/etc/nixos/configuration.nix
sed -i'' -e'/fsType = "tmpfs"/a\' -e'      options = [ "defaults" "size=8G" "mode=755" ];' /mnt/etc/nixos/hardware-configuration.nix
cp -rv /mnt/etc/nixos /mnt/root/nixos
rm -r /mnt/etc/nixos
ln -s /mnt/root/nixos /mnt/etc/nixos
```
These are the contents of the NixOS configuration after switching to `boot.initrd.systemd.enable = true;` with comments and empty lines removed.

`configuration.nix`
```nix
{ config, lib, pkgs, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./luks-configuration.nix
    ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.networkmanager.enable = true;
  system.stateVersion = "26.05"; # Did you read the comment?
}
```
`hardware-configuration.nix`
```nix
{ config, lib, pkgs, modulesPath, ... }:
{
  imports =
    [ (modulesPath + "/profiles/qemu-guest.nix")
    ];
  boot.initrd.availableKernelModules = [ "ata_piix" "floppy" "sd_mod" "sr_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
  fileSystems."/" =
    { device = "none";
      fsType = "tmpfs";
      options = [ "defaults" "size=8G" "mode=755" ];
    };
  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/C915-995D";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
  fileSystems."/nix" =
    { device = "rpool/local/nix";
      fsType = "zfs";
    };
  fileSystems."/home" =
    { device = "rpool/local/home";
      fsType = "zfs";
    };
  fileSystems."/root" =
    { device = "rpool/local/root";
      fsType = "zfs";
    };
  fileSystems."/persist" =
    { device = "rpool/local/persist";
      fsType = "zfs";
    };
  fileSystems."/opt" =
    { device = "rpool/local/opt";
      fsType = "zfs";
    };
  fileSystems."/scratch" =
    { device = "rpool/local/scratch";
      fsType = "zfs";
    };
  fileSystems."/var/lib" =
    { device = "rpool/local/var/lib";
      fsType = "zfs";
    };
  fileSystems."/var/log" =
    { device = "rpool/local/var/log";
      fsType = "zfs";
    };
  swapDevices =
    [ { device = "/dev/mapper/cryptswap"; }
    ];
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
```
`luks-configuration.nix`
```nix
{ lib, ... }:
{
  boot.initrd.availableKernelModules = [ "aesni_intel" "cryptd" ];
  networking.hostId = "f59e4645";
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.devNodes = "/dev/disk/by-partuuid";
  boot.initrd.luks.devices = {
    cryptkey = {
      device = "/dev/disk/by-uuid/b30acd0c-64b7-41e1-bbfb-9ff8aeeae9a3";
    };
    cryptswap = {
      device = "/dev/disk/by-uuid/f6f497fa-d783-4f58-80a8-77f536afa906";
      keyFile = "/dev/mapper/cryptkey";
      keyFileSize = 64;
    };
  };
  boot.initrd.systemd.enable = true;
  boot.zfs.forceImportRoot = true;
  boot.zfs.requestEncryptionCredentials = [ "rpool" ];
  fileSystems."/var/log".neededForBoot = true;
  users.mutableUsers = false;
  users.users.root.initialHashedPassword = "";
}
```
### Expected behaviour

A bootable system.

### Screenshots

https://github.com/user-attachments/assets/49885ba9-8c88-4eaa-8f97-753c24233ad1

### Relevant log output

As also mentioned in **Additional Context** below, removing `cryptswap` from `boot.initrd.luks.devices` and removing `swapDevices` at least lets me boot the system after dismissing the emergency mode. Then I am able to inspect `journalctl -b` and find this around where the disk unlock takes place.
```console
Jun 03 08:41:19 nixos systemd[1]: Mounting /sysroot/run...
Jun 03 08:41:19 nixos systemd[1]: Mounted /sysroot/run.
Jun 03 08:41:19 nixos systemd[1]: Found device QEMU_HARDDISK 2.
Jun 03 08:41:19 nixos systemd[1]: Starting Cryptography Setup for cryptkey...
Jun 03 08:41:19 nixos systemd[1]: Starting Dispatch Password Requests to Console...
Jun 03 08:41:19 nixos systemd[1]: Started Dispatch Password Requests to Console.
Jun 03 08:41:19 nixos systemd-tty-ask-password-agent[430]: Starting password query on /dev/tty1.
Jun 03 08:41:20 nixos zfs-import-rpool-start[555]: Key load error: Failed to open key material file: No such file or directory
Jun 03 08:41:20 nixos systemd[1]: zfs-import-rpool.service: Main process exited, code=exited, status=255/EXCEPTION
Jun 03 08:41:20 nixos systemd[1]: zfs-import-rpool.service: Failed with result 'exit-code'.
Jun 03 08:41:20 nixos systemd[1]: Failed to start Import ZFS pool "rpool".
Jun 03 08:41:20 nixos systemd[1]: Dependency failed for ZFS pool import target.
Jun 03 08:41:20 nixos systemd[1]: zfs-import.target: Job zfs-import.target/start failed with result 'dependency'.
Jun 03 08:41:20 nixos systemd[1]: Dependency failed for /sysroot/var/lib.
Jun 03 08:41:20 nixos systemd[1]: Dependency failed for Initrd File Systems.
Jun 03 08:41:20 nixos systemd[1]: initrd-fs.target: Job initrd-fs.target/start failed with result 'dependency'.
Jun 03 08:41:20 nixos systemd[1]: initrd-fs.target: Triggering OnFailure= dependencies.
Jun 03 08:41:20 nixos systemd[1]: sysroot-var-lib.mount: Job sysroot-var-lib.mount/start failed with result 'dependency'.
Jun 03 08:41:20 nixos systemd[1]: Dependency failed for /sysroot/var/log.
Jun 03 08:41:20 nixos systemd[1]: sysroot-var-log.mount: Job sysroot-var-log.mount/start failed with result 'dependency'.
Jun 03 08:41:20 nixos systemd[1]: Dependency failed for /sysroot/nix.
Jun 03 08:41:20 nixos systemd[1]: Dependency failed for Find NixOS closure.
Jun 03 08:41:20 nixos systemd[1]: initrd-find-nixos-closure.service: Job initrd-find-nixos-closure.service/start failed with result 'dependency'.
Jun 03 08:41:20 nixos systemd[1]: sysroot-nix.mount: Job sysroot-nix.mount/start failed with result 'dependency'.
Jun 03 08:41:20 nixos systemd[1]: Reached target ZFS startup target.
Jun 03 08:41:20 nixos systemd[1]: panic-on-fail.service skipped, no trigger condition checks were met.
Jun 03 08:41:20 nixos systemd[1]: Stopping Dispatch Password Requests to Console...
Jun 03 08:41:20 nixos systemd[1]: Starting Create Volatile Files and Directories in the Real Root...
Jun 03 08:41:20 nixos systemd[1]: Finished Create Volatile Files and Directories in the Real Root.
Jun 03 08:41:20 nixos systemd[1]: sysroot-run-credentials-systemd\x2dtmpfiles\x2dsetup\x2dsysroot.service.mount: Deactivated successfully.
Jun 03 08:41:22 nixos systemd-tty-ask-password-agent[430]: Password query on /dev/tty1 finished successfully.
Jun 03 08:41:22 nixos systemd[1]: systemd-ask-password-console.service: Deactivated successfully.
Jun 03 08:41:22 nixos systemd-cryptsetup[423]: Set cipher aes, mode xts-plain64, key size 512 bits for device /dev/disk/by-uuid/b30acd0c-64b7-41e1-bbfb-9ff8aeeae9a3.
Jun 03 08:41:22 nixos systemd[1]: Stopped Dispatch Password Requests to Console.
Jun 03 08:41:22 nixos systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
Jun 03 08:41:22 nixos systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
Jun 03 08:41:22 nixos systemd[1]: Started Emergency Shell.
Jun 03 08:41:22 nixos systemd[1]: Reached target Emergency Mode.
Jun 03 08:41:25 nixos kernel: Key type encrypted registered
Jun 03 08:41:25 nixos systemd[1]: Finished Cryptography Setup for cryptkey.
Jun 03 08:41:25 nixos systemd[1]: Reached target Local Encrypted Volumes.
Jun 03 08:41:25 nixos (plymouth)[576]: emergency.service: Unable to locate executable 'plymouth': No such file or directory
Jun 03 08:41:25 nixos systemd[1]: Startup finished in 477ms (kernel) + 0 (initrd) + 7.076s (userspace) = 7.554s.
Jun 03 08:41:26 nixos systemd[1]: Reload requested from client PID 599 ('systemd-sulogin') (unit emergency.service)...
Jun 03 08:41:26 nixos systemd[1]: Reloading...
Jun 03 08:41:26 nixos systemd[1]: Reloading finished in 116 ms.
Jun 03 08:41:26 nixos systemd[1]: emergency.service: Deactivated successfully.
Jun 03 08:41:26 nixos systemd[1]: Stopped Emergency Shell.
Jun 03 08:41:26 nixos systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
```
### Additional context

Removing `cryptswap` from `boot.initrd.luks.devices` and removing `swapDevices` at least lets me boot the system after dismissing the emergency mode.
```nix
{
  boot.initrd.luks.devices = {
    cryptswap = {
      device = "/dev/disk/by-uuid/f6f497fa-d783-4f58-80a8-77f536afa906";
      keyFile = "/dev/mapper/cryptkey";
      keyFileSize = 64;
    };
  };
  swapDevices =
    [ { device = "/dev/mapper/cryptswap"; }
    ];
}
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/aglmrkgngasa33hk99i06cxn5rfp1fpk-nixos-26.05.889.b51242d7d436/nixos`

### Notify maintainers

`nixos/modules/system/boot/systemd/initrd.nix` doesn't have `meta.maintainers`, so this is a guess based on commit history to that file.
@ElvishJerricco @dasJ @nikstur @flokli

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527478
