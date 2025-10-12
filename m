From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos: non-functioning micro-sd card slot on intel compute stick (STCK1A8LFC)
Date: Sun, 12 Oct 2025 14:38:04 +0000
Message-ID: <451361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451361
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I recently deployed nixos on this tiny x86 (Intel Baytrail) device, and while most things that I need seem to function well, I cannot get the micro SD card slot to work.

`dmesg` gives the following clue:
```
[    2.018443] sdhci: Secure Digital Host Controller Interface driver
[    2.018454] sdhci: Copyright(c) Pierre Ossman
[    2.028090] mmc0: SDHCI controller on ACPI [INT33BB:00] using ADMA
[    2.037648] mmc1: SDHCI controller on ACPI [80860F14:00] using ADMA
[    2.037750] sdhci-acpi 80860F14:02: failed to setup card detect gpio
[    2.038290] mmc2: SDHCI controller on ACPI [80860F14:02] using ADMA
...
[    2.076378] mmc0: new high speed SDIO card at address 0001
[    2.100460] stage-1-init: [Sun Oct 12 12:21:35 UTC 2025] starting device mapper and LVM...
[    2.241967] mmc1: new HS200 MMC card at address 0001
[    2.290932] mmcblk1: mmc1:0001 S10008 7.13 GiB
[    2.298413]  mmcblk1: p1 p2 p3
[    2.299240] mmcblk1boot0: mmc1:0001 S10008 4.00 MiB
[    2.300239] usb 1-1: new high-speed USB device number 2 using ehci-pci
[    2.303151] mmcblk1boot1: mmc1:0001 S10008 4.00 MiB
[    2.309973] mmcblk1rpmb: mmc1:0001 S10008 4.00 MiB, chardev (247:0)
```

Since [`PINCTRL_BAYTRAIL` is already enabled in the kernel build](https://github.com/NixOS/nixpkgs/blob/579d5c76c1821021b07768c06c5798bd83d74a9d/pkgs/os-specific/linux/kernel/common-config.nix#L1245), I am not sure what other options I could try to get this working.





### Steps to reproduce

1. Install nixos (25.05) on a STCK1A8LFC intel compute stick
2. Insert a micro SD card into the slot
3. lsblk (will return nothing for the external mmc device)

### Expected behaviour

The card is detected and recognised as a mmc block storage device

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.05 (Warbler), 25.05.20251002.879bd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0nbi6czi98333gr66azq5lkjb2wfhql7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/56v4q2b2yvbcx4abv2g9cvm64kl4lhsv-hhg7xrkgh6y3w89cx80qczcm9qm5xsv3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451361
