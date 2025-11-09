From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 09 Nov 2025 03:47:28 +0000
Message-ID: <449939.c3507491281@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3507491281
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > ```
> flo@monster ~> bootctl status --no-pager 
> System:
>       Firmware: UEFI 2.70 (American Megatrends 5.17)
>  Firmware Arch: x64
>    Secure Boot: enabled (user)
>   TPM2 Support: yes
>   Measured UKI: yes
>   Boot into FW: supported
> 
> Current Boot Loader:
>       Product: systemd-boot 257.9
>      Features: ✓ Boot counting
>                ✓ Menu timeout control
>                ✓ One-shot menu timeout control
>                ✓ Default entry control
>                ✓ One-shot entry control
>                ✓ Support for XBOOTLDR partition
>                ✓ Support for passing random seed to OS
>                ✓ Load drop-in drivers
>                ✓ Support Type #1 sort-key field
>                ✓ Support @saved pseudo-entry
>                ✓ Support Type #1 devicetree field
>                ✓ Enroll SecureBoot keys
>                ✓ Retain SHIM protocols
>                ✓ Menu can be disabled
>                ✓ Multi-Profile UKIs are supported
>                ✓ Boot loader set partition information
>     Partition: /dev/disk/by-partuuid/2252f6d0-65e3-4517-8cb5-e3d4efccc573
>        Loader: └─/EFI/BOOT/BOOTX64.EFI
> Current Entry: nixos-generation-173-nzqbvj6kvidkbbdlfikr5nvzizzfbc6hvqkii5ijqufxhvt5rfgq.efi
> 
> Current Stub:
>       Product: lanzastub 0.4.2
>      Features: ✓ Stub sets loader partition information
>                ✗ Picks up credentials from boot partition
>                ✗ Picks up system extension images from boot partition
>                ✗ Picks up configuration extension images from boot partition
>                ✗ Measures kernel+command line+sysexts
>                ✗ Support for passing random seed to OS
>                ✗ Pick up .cmdline from addons
>                ✗ Pick up .cmdline from SMBIOS Type 11
>                ✗ Pick up .dtb from addons
>                ✗ Stub understands profile selector
>                ✗ Stub sets stub partition information
>                ✗ Stub loader set partition information
> 
> Random Seed:
>  System Token: set
>        Exists: yes
> 
> Available Boot Loaders on ESP:
>           ESP: /boot (/dev/disk/by-partuuid/2252f6d0-65e3-4517-8cb5-e3d4efccc573)
>          File: ├─/EFI/systemd/systemd-bootx64.efi (systemd-boot 257.9)
>                └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 257.9)
> 
> Boot Loaders Listed in EFI Variables:
>         Title: UEFI OS
>            ID: 0x0011
>        Status: active, boot-order
>     Partition: /dev/disk/by-partuuid/2252f6d0-65e3-4517-8cb5-e3d4efccc573
>          File: └─/EFI/BOOT/BOOTX64.EFI
> 
>         Title: Windows Boot Manager
>            ID: 0x0001
>        Status: active, boot-order
>     Partition: /dev/disk/by-partuuid/a016f24b-2503-45ea-8a44-4dd0665f0fc0
>          File: └─/EFI/MICROSOFT/BOOT/BOOTMGFW.EFI
> 
> Boot Loader Entries:
>         $BOOT: /boot (/dev/disk/by-partuuid/2252f6d0-65e3-4517-8cb5-e3d4efccc573)
>         token: nixos
> 
> Default Boot Loader Entry:
>          type: Boot Loader Specification Type #2 (.efi)
>         title: NixOS Xantusia 25.11.20251007.c9b6fb7 (Linux 6.16.11) (Generation 173, 2025-10-08)
>            id: nixos-generation-173-nzqbvj6kvidkbbdlfikr5nvzizzfbc6hvqkii5ijqufxhvt5rfgq.efi
>        source: /boot//EFI/Linux/nixos-generation-173-nzqbvj6kvidkbbdlfikr5nvzizzfbc6hvqkii5ijqufxhvt5rfgq.efi (on the EFI System Partition)
>      sort-key: lanza
>       version: Generation 173, 2025-10-08
>         linux: /boot//EFI/Linux/nixos-generation-173-nzqbvj6kvidkbbdlfikr5nvzizzfbc6hvqkii5ijqufxhvt5rfgq.efi
>       options: init=/nix/store/7b77fdsy51qps5iv114la36a4knkbrpx-nixos-system-monster-25.11.20251007.c9b6fb7/init amd_pstate=active zswap.enabled=1 zswap.compressor=lz4 zswap.max_pool_percent=20 zswap.shrinker_enabled=1 psi=1 root=fstab loglevel=4 lsm=landlock,yama,bpf nvidia-drm.modeset=1 nvidia-drm.fbdev=1
> ```

Are you sure this is not related to https://github.com/nix-community/lanzaboote Could you try without lanzaboote to see if it works?
