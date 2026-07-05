From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install, grub: Failed to install on legacy BIOS machine if root is XFS
Date: Sun, 05 Jul 2026 14:59:35 +0000
Message-ID: <538695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538695
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When installing to legacy BIOS machines using the LiveCD and the standard `nixos-install` method, `grub-install` will fail in the end, if the `/` is XFS.
```
installing the boot loader...
setting up /etc...
Not checking switch inhibitors (action = boot)
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/vda...
Installing for i386-pc platform.
/nix/store/vx3l94jmflz9nfmqngv6gp15hj7z4l0n-grub-2.12/sbin/grub-install: error: unknown filesystem.
/nix/store/n6af8sp59mw7izcq8nb2svnc8s21h12g-install-grub.pl: installation of GRUB on /dev/vda failed: No such file or directory
Failed to install bootloader
```
### Steps to reproduce

Just follow the instructions in the [Legacy Boot (MBR)](https://nixos.org/manual/nixos/stable/#sec-installation-manual-partitioning-MBR) section of the NixOS manual, except using XFS as the root filesystem:
```
parted /dev/vda -- mklabel msdos
parted /dev/vda -- mkpart primary 1MB -2GB
parted /dev/vda -- set 1 boot on
parted /dev/vda -- mkpart primary linux-swap -2GB 100%
mkfs.xfs -L nixos /dev/vda1
mkswap -L swap /dev/vda2
mount /dev/disk/by-label/nixos /mnt
swapon /dev/disk/by-label/swap
nixos-generate-config --root /mnt
vi /mnt/etc/nixos/configuration.nix # and uncomment the `boot.loader.grub.device` line and fill in the device name
nixos-install --no-root-password
```
### Expected behaviour

Get a booting NixOS installation.

### Screenshots

https://github.com/user-attachments/assets/fa83bd38-cfa1-48d5-b11e-ae5b52b1c269

### Relevant log output
```console

```
### Additional context

This wasn't an issue in previous stable releases. In 26.05, the default behavior of `mkfs.xfs` is changed, and the old Grub 2.12 cannot handle it anymore. If we emulate the old behavior of `mkfs.xfs` by adding `-f -n parent=0 -i exchange=0` when formatting, then the Grub installation step can success without problems.

XFS filesystem formatted by some older versions of `mkfs.xfs`:
```
[root@nixos:~]# xfs_info /
meta-data=/dev/mapper/pool-root  isize=512    agcount=48, agsize=1310720 blks
         =                       sectsz=512   attr=2, projid32bit=1
         =                       crc=1        finobt=1, sparse=1, rmapbt=1
         =                       reflink=1    bigtime=1 inobtcount=1 nrext64=1
         =                       exchange=0   metadir=0
data     =                       bsize=4096   blocks=62914560, imaxpct=25
         =                       sunit=0      swidth=0 blks
naming   =version 2              bsize=4096   ascii-ci=0, ftype=1, parent=0
log      =internal log           bsize=4096   blocks=76950, version=2
         =                       sectsz=512   sunit=0 blks, lazy-count=1
realtime =none                   extsz=4096   blocks=0, rtextents=0
         =                       rgcount=0    rgsize=0 extents
         =                       zoned=0      start=0 reserved=0
```
With `mkfs.xfs` shipped with 26.05:
```
[root@nixos:~]# xfs_info /mnt
meta-data=/dev/vda1              isize=512    agcount=4, agsize=1843968 blks
         =                       sectsz=512   attr=2, projid32bit=1
         =                       crc=1        finobt=1, sparse=1, rmapbt=1
         =                       reflink=1    bigtime=1 inobtcount=1 nrext64=1
         =                       exchange=1   metadir=0
data     =                       bsize=4096   blocks=7375872, imaxpct=25
         =                       sunit=0      swidth=0 blks
naming   =version 2              bsize=4096   ascii-ci=0, ftype=1, parent=1
log      =internal log           bsize=4096   blocks=16384, version=2
         =                       sectsz=512   sunit=0 blks, lazy-count=1
realtime =none                   extsz=4096   blocks=0, rtextents=0
         =                       rgcount=0    rgsize=0 extents
         =                       zoned=0      start=0 reserved=0
```
Also, I can confirm that [#481112](https://github.com/NixOS/nixpkgs/pull/481112) can solve this cleanly. By picking the 2.14 PR and replacing the `nixos` channel shipped by the LiveCD, the installation can succeed.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05beta-295941.gfedcba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05beta-295941.gfedcba"`
 - nixpkgs: `/nix/store/ym1m4y1lffk339wip83xmfgzx2pgsjdy-nixos-26.05beta-295941.gfedcba/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538695
