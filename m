From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VMs with UEFI and systemd-boot fail to boot (storage not found)
Date: Wed, 13 May 2026 06:04:52 +0000
Message-ID: <519653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519653
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example:
```console
$ nix-build -I nixpkgs=channel:nixos-unstable '<nixpkgs/nixos>' --arg configuration '{
    boot.loader.systemd-boot.enable = true;
    virtualisation.vmVariant.virtualisation.useEFIBoot = true;
  }' -A vmWithBootLoader
$ ./result/bin/run-nixos-vm
```
```
BdsDxe: failed to load Boot0002 "UEFI Misc Device" from PciRoot(0x0)/Pci(0x7,0x0): Not Found
BdsDxe: No bootable option or device was found.
BdsDxe: Press any key to enter the Boot Manager Menu.
```
cc @JulienMalka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519653
