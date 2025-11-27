From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Thu, 27 Nov 2025 13:23:39 +0000
Message-ID: <449939.c3585845890@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3585845890
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have this issue with
- nixos-unstable (9da7f1cf7f8a6e2a7cb3001b048546c92a8258b4)
- kernel 6.17.7 (`pkgs.linuxPackages_latest`)
- systemd-boot 258
- systemd in initrd enabled
- AMD fTPM enabled
- no zfs
- Plymouth
- LUKS

$ bootctl status
```
System:
      Firmware: UEFI 2.70 (American Megatrends 5.14)
 Firmware Arch: x64
   Secure Boot: disabled (setup)
  TPM2 Support: yes
  Measured UKI: no
  Boot into FW: supported

Current Boot Loader:
       Product: systemd-boot 258
     Features: ✓ Boot counting
               ✓ Menu timeout control
               ✓ One-shot menu timeout control
               ✓ Default entry control
               ✓ One-shot entry control
               ✓ Support for XBOOTLDR partition
               ✓ Support for passing random seed to OS
               ✓ Load drop-in drivers
               ✓ Support Type #1 sort-key field
               ✓ Support @saved pseudo-entry
               ✓ Support Type #1 devicetree field
               ✓ Enroll SecureBoot keys
               ✓ Retain SHIM protocols
               ✓ Menu can be disabled
               ✓ Multi-Profile UKIs are supported
               ✓ Loader reports network boot URL
               ✓ Support Type #1 uki field
               ✓ Support Type #1 uki-url field
               ✓ Loader reports TPM2 active PCR banks
     Partition: /dev/disk/by-partuuid/30c56321-f701-406f-b0eb-27d38f106daa
        Loader: └─/boot//EFI/SYSTEMD/SYSTEMD-BOOTX64.EFI
 Current Entry: nixos-generation-316.conf

Random Seed:
 System Token: set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/30c56321-f701-406f-b0eb-27d38f106daa)
         File: ├─/boot//EFI/systemd/systemd-bootx64.efi (systemd-boot 258)
               └─/boot//EFI/BOOT/BOOTX64.EFI (systemd-boot 258)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0001
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/30c56321-f701-406f-b0eb-27d38f106daa
         File: └─/boot//EFI/SYSTEMD/SYSTEMD-BOOTX64.EFI

        Title: UEFI OS
           ID: 0x0009
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/30c56321-f701-406f-b0eb-27d38f106daa
         File: └─/boot//EFI/BOOT/BOOTX64.EFI

Boot Loader Entry Locations:
          ESP: /boot (/dev/disk/by-partuuid/30c56321-f701-406f-b0eb-27d38f106daa, $BOOT)
       config: /boot//loader/loader.conf
        token: nixos

Default Boot Loader Entry:
         type: Boot Loader Specification Type #1 (.conf)
        title: NixOS (Generation 316 NixOS Xantusia 25.11.20251111.9da7f1c (Linux 6.17.7), built on 2025-11-16)
           id: nixos-generation-316.conf
       source: /boot//loader/entries/nixos-generation-316.conf (on the EFI System Partition)
     sort-key: nixos
      version: Generation 316 NixOS Xantusia 25.11.20251111.9da7f1c (Linux 6.17.7), built on 2025-11-16
   machine-id: 978cb040746d4033b3b579dab53b2e00
        linux: /boot//EFI/nixos/4qjs1vihx4r1m29k5gsax5qs8xqcfcha-linux-6.17.7-bzImage.efi
       initrd: /boot//EFI/nixos/djyl6b1s666law5yri3jcq1ik67apcvi-initrd-linux-6.17.7-initrd.efi
      options: init=/nix/store/1cy2b1z3fxxa39ccp5kxj0qcy5564wvn-nixos-system-magmacube-25.11.20251111.9da7f1c/init quiet splash plymouth.use-simpledrm=0 rd.udev.log_priority=3 systemd.show_status=auto video=DP-1:2560x1440@144 video=DP-2:2560x1440@144 video=HDMI-A-1:2560x1440@144 root=fstab splash loglevel=4 lsm=landlock,yama,bpf
```
