From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux kernel: no modules installed
Date: Mon, 29 Sep 2025 04:29:44 +0000
Message-ID: <447074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447074
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have this

```
  boot = {
    initrd = {
      availableKernelModules = ["nvme" "xhci_pci" "thunderbolt" "usb_storage" "sd_mod"];
      kernelModules = [];
    };
    kernelModules = ["kvm-amd"];
    kernelPackages = pkgs.linuxPackages_latest;
    extraModulePackages = [];
    kernelParams = [
      # Turn on adaptive brightness management
      # https://community.frame.work/t/adaptive-backlight-management-abm/41055/31
      #  "amdgpu.abmlevel=0"
    ];
  };
```

however my `nixos-rebuild` is failing because the module directory is empty!

```
> sudo nixos-rebuild switch --flake .#nyx -L
... other stuff ...
linux> created 2 symlinks in user environment
linux> No modules found.
...
error: Cannot build '/nix/store/kwjlg7kzvldzwphkvvkhq83avns8qf5r-linux-6.16.8-modules-shrunk.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m9liy45rz5j0n07jihsjasj6b2l9s3wn-linux-6.16.8-modules-shrunk
error: Cannot build '/nix/store/yikj5mb78xjqhc4hmki3zq264nzy8mw9-initrd-linux-6.16.8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5p9k72wl2k1jyjsz47ln0ryi9qm8glpp-initrd-linux-6.16.8

```


```
nix-store --realize /nix/store/kwjlg7kzvldzwphkvvkhq83avns8qf5r-linux-6.16.8-modules-shrunk.drv
this derivation will be built:
  /nix/store/kwjlg7kzvldzwphkvvkhq83avns8qf5r-linux-6.16.8-modules-shrunk.drv
building '/nix/store/kwjlg7kzvldzwphkvvkhq83avns8qf5r-linux-6.16.8-modules-shrunk.drv'...
Required modules: nvme xhci_pci thunderbolt usb_storage sd_mod ext2 ext4 ahci sata_nv sata_via sata_sis sata_uli ata_piix pata_marvell nvme sd_mod sr_mod mmc_block uhci_hcd ehci_hcd ehci_pci ohci_hcd ohci_pci xhci_hcd xhci_pci usbhid hid_generic hid_lenovo hid_apple hid_roccat hid_logitech_hidpp hid_logitech_dj hid_microsoft hid_cherry hid_corsair pcips2 atkbd i8042 hid-sensor-hub dm_mod amdgpu
Can not derive a closure of kernel modules because no modules were provided.
error: Cannot build '/nix/store/kwjlg7kzvldzwphkvvkhq83avns8qf5r-linux-6.16.8-modules-shrunk.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m9liy45rz5j0n07jihsjasj6b2l9s3wn-linux-6.16.8-modules-shrunk
       Last 2 log lines:
       > Required modules: nvme xhci_pci thunderbolt usb_storage sd_mod ext2 ext4 ahci sata_nv sata_via sata_sis sata_uli ata_piix pata_marvell nvme sd_mod sr_mod mmc_block uhci_hcd ehci_hcd ehci_pci ohci_hcd ohci_pci xhci_hcd xhci_pci usbhid hid_generic hid_lenovo hid_apple hid_roccat hid_logitech_hidpp hid_logitech_dj hid_microsoft hid_cherry hid_corsair pcips2 atkbd i8042 hid-sensor-hub dm_mod amdgpu
       > Can not derive a closure of kernel modules because no modules were provided.
       For full logs, run:
         nix log /nix/store/kwjlg7kzvldzwphkvvkhq83avns8qf5r-linux-6.16.8-modules-shrunk.drv
```

I look into the requisite module derivation and it's empty

```
> ls /nix/store/pmp6zslad2k5hflx4lssap431qlk2llf-linux-6.16.8-modules
bzImage  System.map
```

### System metadata

nixpkgs-unstable @ e643668fd71b949c53f8626614b21ff71a07379d


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447074
