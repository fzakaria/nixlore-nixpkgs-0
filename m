From: "cplir-c" <cplir-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: --channel anything --flake gets killed by the kernel for OOM'ing on aarch64-linux
Date: Fri, 13 Nov 2026 01:41:53 +0000
Message-ID: <587464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587464
X-GitHub-Login: cplir-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I run the command `nixos-install --channel nixos-unstable --flake /mnt/etc/nixos#hostname` (with the right hostname, and /mnt setup as a btrfs partition with /, /nix, and /home subvolumes), it lists many renames of packages while the memory usage increases until the kernel kills it.

### Steps to reproduce

What I did (not all steps might be necessary)
1. Flash https://hydra.nixos.org/build/351574854 to an SD card
2. Boot it on a Raspberry Pi 4b
3. `nix-shell -p neovim` to use all the extra root/nix store disk space
4. `sudo rm /nix/var/nix/db/db.sqlite` to delete the host system's nix database, and free up some disk space
5. `sudo mkdir /usr/tmp`, `sudo mount -t tmpfs / /usr/tmp` to make a tmpfs available
6. `sudo mkdir /tmp-new`, `sudo mount -t tmpfs / /tmp-new`, `sudo cp -r /tmp* /tmp-new`, `sudo bind --rbind /tmp-new /tmp` to make the /tmp a real tmpfs
7. Create a btrfs partition ending at 12GB on your SD card, and starting the sector after the previous one (rounding up to the nearest 2048s multiple if needed): `sudo parted /dev/mmcblk0 unit s print`, `sudo parted /dev/mmcblk0 mkpart primary btrfs <number>s 12GB`, `sudo mkfs.btrfs --csum xxhash /dev/mmcblk0/`
8. Mount the btrfs partition: `sudo mount -t btrfs /dev/mmcblk0p3 /mnt -o compress=zstd:1`
9. Create subvolumes in the btrfs partition for /home and /nix: `sudo btrfs sub create /mnt /nix /home`
10. Create host configuration with a flake: `nixos-generate-config --flake`
11. Edit the hardware-configuration.nix to reflect the btrfs partition we just created, and its subvolumes
12. `sudo mkdir -p /mnt/etc/nixos`, `sudo cp /etc/nixos/* /mnt/etc/nixos`
13. `cd /`, `nixos-install --channel nixos-unstable-invalidtag --flake /mnt/etc/nixos#hostname` (with the right hostname)

### Minimal reproducer
```nix

```
### Expected Behavior

`nix-install` installs based on my flake and configuration.nix, consulting the host system as little as possible (what's this channel thing for ? I'm using flakes).

### Problematic Behavior

`nix-env` runs, accumulating something and listing package-set renames (starting with deprecated `coq-packages` -> `rocq-packages`), until the kernel kills it for OOM'ing

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I first posted this to the nix repo as https://github.com/NixOS/nix/issues/16808, but the description there is less organized.

### System metadata

I do not have a web browser on that computer (except for w3m), and so I can't paste into Github from there. Do I need to redirect some files to a flash drive and then copy/paste them into here?

### Notify maintainers

`maintainerless`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587464
