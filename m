From: "Kabbone" <Kabbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Fri, 28 Nov 2025 12:59:11 +0000
Message-ID: <449939.c3589264879@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3589264879
X-GitHub-Login: Kabbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can also not relate, but I'm on stable, only kernel is on latest:

- nixos-stable 25.05 
- Kernel 6.17.8 (pkgs.linuxPackages_latest)
- lanzaboote 0.4.3
- LUKS
- systemd-boot 257.10
- TPM enabled, but not used
- no ZFS


```
System:
      Firmware: UEFI 2.70 (INSYDE Corp. 2.16896)
 Firmware Arch: x64
   Secure Boot: enabled (user)
  TPM2 Support: yes
  Measured UKI: yes
  Boot into FW: supported

Current Boot Loader:
      Product: systemd-boot 257.10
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
               ✓ Boot loader set partition information
    Partition: /dev/disk/by-partuuid/d9afe57e-53a8-40d3-b100-2f341ec096d2
       Loader: └─/EFI/systemd/systemd-bootx64.efi
Current Entry: nixos-generation-123-mlyl3gutjzjyzelsx4k3245ho2vi5utbcwcprsa526kv3pst55ka.efi

Current Stub:
      Product: lanzastub 0.4.3
     Features: ✓ Stub sets loader partition information
               ✗ Picks up credentials from boot partition
               ✗ Picks up system extension images from boot partition
               ✗ Picks up configuration extension images from boot partition
               ✗ Measures kernel+command line+sysexts
               ✗ Support for passing random seed to OS
               ✗ Pick up .cmdline from addons
               ✗ Pick up .cmdline from SMBIOS Type 11
               ✗ Pick up .dtb from addons
               ✗ Stub understands profile selector
               ✗ Stub sets stub partition information
               ✗ Stub loader set partition information

Random Seed:
 System Token: set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/d9afe57e-53a8-40d3-b100-2f341ec096d2)
         File: ├─/EFI/systemd/systemd-bootx64.efi (systemd-boot 257.10)
               └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 257.10)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0001
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/d9afe57e-53a8-40d3-b100-2f341ec096d2
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x0000
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/120737d6-3c31-4c19-b615-9a13f6a66ea9
         File: └─/EFI/systemd/systemd-bootx64.efi

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/d9afe57e-53a8-40d3-b100-2f341ec096d2)
        token: nixos

Default Boot Loader Entry:
         type: Boot Loader Specification Type #2 (.efi)
        title: NixOS Warbler 25.05.20251120.c58bc7f (Linux 6.17.8) (Generation 123, 2025-11-25)
           id: nixos-generation-123-mlyl3gutjzjyzelsx4k3245ho2vi5utbcwcprsa526kv3pst55ka.efi
       source: /boot//EFI/Linux/nixos-generation-123-mlyl3gutjzjyzelsx4k3245ho2vi5utbcwcprsa526kv3pst55ka.efi (on the EFI System Partition)
     sort-key: lanza
      version: Generation 123, 2025-11-25
        linux: /boot//EFI/Linux/nixos-generation-123-mlyl3gutjzjyzelsx4k3245ho2vi5utbcwcprsa526kv3pst55ka.efi
      options: init=/nix/store/mhyq5bxisr37na7jnv59ha74ms4qaj0p-nixos-system-lifebook-25.05.20251120.c58bc7f/init luks.options=fido2-device=auto sysrq_always_enabled=1 pcie_aspm=force root=fstab loglevel=4 lsm=landlock,yama,bpf
```
