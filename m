From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 11 Oct 2025 21:16:16 +0000
Message-ID: <449939.c3393663874@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393663874
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ sudo bootctl status --no-pager  
System:
      Firmware: UEFI 2.70 (EDK II 1538.01)
 Firmware Arch: x64
   Secure Boot: disabled (setup)
  TPM2 Support: yes
  Measured UKI: no
  Boot into FW: supported

Current Boot Loader:
      Product: systemd-boot 257.9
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
    Partition: /dev/disk/by-partuuid/738e3dec-c0c4-42e4-961b-0cdc6027e5a0
       Loader: └─/EFI/systemd/systemd-bootx64.efi
Current Entry: nixos-generation-275.conf

Random Seed:
 System Token: set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/738e3dec-c0c4-42e4-961b-0cdc6027e5a0)
         File: ├─/EFI/systemd/systemd-bootx64.efi (systemd-boot 257.9)
               └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 257.9)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x000C
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/738e3dec-c0c4-42e4-961b-0cdc6027e5a0
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x000B
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/ff707f79-9780-4e7b-b12b-015cd1148c72
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x000A
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/c80ef5d9-4951-49cc-92c4-0f1cffadeebd
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x0009
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/052057bc-7a40-412a-b09f-f57301070e0d
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x0008
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/9cd21372-4c2f-4f4a-b5cc-32969e50cc6a
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x0007
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/206a9a47-5283-489a-8ad4-1faa2c0b6fcd
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x0006
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/9d844e98-442b-4792-86e0-4fddae868a93
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Linux Boot Manager
           ID: 0x0004
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/60aacaf5-0e1d-4828-8b7c-7240b4ddb276
         File: └─/EFI/systemd/systemd-bootx64.efi

        Title: Windows Boot Manager
           ID: 0x0005
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/95f4b19f-a970-4133-83b2-ccd1147414b7
         File: └─/EFI/Microsoft/Boot/bootmgfw.efi

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/738e3dec-c0c4-42e4-961b-0cdc6027e5a0)
        token: nixos

Default Boot Loader Entry:
         type: Boot Loader Specification Type #1 (.conf)
        title: NixOS (Generation 278 NixOS Xantusia 25.11.20251009.0b4defa (Linux 6.17.1), built on 2025-10-11)
           id: nixos-generation-278.conf
       source: /boot//loader/entries/nixos-generation-278.conf (on the EFI System Partition)
     sort-key: nixos
      version: Generation 278 NixOS Xantusia 25.11.20251009.0b4defa (Linux 6.17.1), built on 2025-10-11
   machine-id: ec429f9f92ea4e579ac63dcb1e20f33e
        linux: /boot//EFI/nixos/q6ywsgnc9mv1vggfy93i6b4jrl7lfyjm-linux-6.17.1-bzImage.efi
       initrd: /boot//EFI/nixos/4kswkwacc2z595v902ghs61xpmmvhxnv-initrd-linux-6.17.1-initrd.efi
      options: init=/nix/store/mpi236k4i3640ykxihlsyqf6cf2whqr2-nixos-system-surface-pro9-25.11.20251009.0b4defa/init i915.enable_psr=0 psi=1 nohibernate loglevel=4 lsm=landlock,yama,bpf
```

Edit: I'm a little confused about the tpm stuff in the output. I never played around with tpm. I don"t have anything related to tpm in my config and think. Is tpm enabled per default? How can I deactivate it for testing?
