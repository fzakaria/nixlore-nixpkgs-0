From: "pjjonas" <pjjonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Sat, 15 Nov 2025 13:50:04 +0000
Message-ID: <461676.c3536505984@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3536505984
X-GitHub-Login: pjjonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here you are:

```
# SYSTEMD_LOG_LEVEL=debug bootctl status --no-pager; echo "Exit code: $?"
Found container virtualization none.
Failed to check file system type of "/efi": No such file or directory
Using EFI System Partition at /boot.
/dev/sda1: Partition has wrong PART_ENTRY_TYPE=c12a7328-f81f-11d2-ba4b-00a0c93ec93b for XBOOTLDR partition.
Didn't find an XBOOTLDR partition, using the ESP as $BOOT.
Reading EFI variable /sys/firmware/efi/efivars/LoaderFirmwareType-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/LoaderFirmwareInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/LoaderInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderImageIdentifier-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/StubImageIdentifier-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/StubImageIdentifier-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderFeatures-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/StubFeatures-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/StubFeatures-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntrySysFail-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderEntrySysFail-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderSysFailReason-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderSysFailReason-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Reading EFI variable /sys/firmware/efi/efivars/AuditMode-8be4df61-93ca-11d2-aa0d-00e098032b8c.
open("/sys/firmware/efi/efivars/AuditMode-8be4df61-93ca-11d2-aa0d-00e098032b8c") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/DeployedMode-8be4df61-93ca-11d2-aa0d-00e098032b8c.
open("/sys/firmware/efi/efivars/DeployedMode-8be4df61-93ca-11d2-aa0d-00e098032b8c") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/SetupMode-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Secure boot variables: SecureBoot=0 AuditMode=-2 DeployedMode=-2 SetupMode=0
System:
      Firmware: UEFI 2.50 (Phoenix Technologies Ltd. 4660.22136)
 Firmware Arch: x64
   Secure Boot: disabled
Reading EFI variable /sys/firmware/efi/efivars/LoaderTpm2ActivePcrBanks-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
  TPM2 Support: yes
Reading EFI variable /sys/firmware/efi/efivars/StubPcrKernelImage-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/StubPcrKernelImage-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
  Measured UKI: no
Reading EFI variable /sys/firmware/efi/efivars/OsIndicationsSupported-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Reading EFI variable /sys/firmware/efi/efivars/OsIndications-8be4df61-93ca-11d2-aa0d-00e098032b8c.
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
Reading EFI variable /sys/firmware/efi/efivars/LoaderDevicePartUUID-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/LoaderDeviceURL-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderDeviceURL-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
     Partition: /dev/disk/by-partuuid/23749b92-4b31-4f66-b7bc-292970d495b4
        Loader: └─/boot//EFI/systemd/systemd-bootx64.efi
 Current Entry: nixos-generation-76.conf

Random Seed:
 System Token: set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/23749b92-4b31-4f66-b7bc-292970d495b4)
/boot/EFI/systemd/systemd-bootx64.efi: EFI binary LoaderInfo marker: "systemd-boot 258"
/boot/EFI/BOOT/BOOTX64.EFI: EFI binary LoaderInfo marker: "systemd-boot 258"
         File: ├─/boot//EFI/systemd/systemd-bootx64.efi (systemd-boot 258)
               └─/boot//EFI/BOOT/BOOTX64.EFI (systemd-boot 258)

Reading EFI variable /sys/firmware/efi/efivars/BootOrder-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Reading EFI variable /sys/firmware/efi/efivars/Boot000A-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x000A
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/23749b92-4b31-4f66-b7bc-292970d495b4
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0016-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0016 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0009-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0009
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/3bfe0e98-8a4f-4b31-aba6-867501046286
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0008-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0008
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/73794459-5ba1-4408-b56b-a7b4db0e4516
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0007-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0007
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/a30c9d80-ff64-46c9-9de9-0dae2806129f
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0006-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0006
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/5f240481-dc4e-4274-b1b9-05bf35246313
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0005-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0005
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/4beb79a9-da4a-4a59-8d66-ba6d95dc977f
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0004-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0004
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/6ae12366-c0f6-409d-b624-09f3ee1e29c3
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0003-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0003
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/7437dd7b-2b66-4a67-8beb-a09dfa8917f9
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0002-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0002
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/fd24adeb-eb40-4099-970d-ff2a8ef42bc1
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0001-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Linux Boot Manager
           ID: 0x0001
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/4f06efdb-b4d1-46fb-9e29-b44e70d0dc6c
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0000-8be4df61-93ca-11d2-aa0d-00e098032b8c.
        Title: Windows Boot Manager
           ID: 0x0000
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/3ef0eb61-7510-45c9-8378-c47fc93d8dd2
         File: └─/boot//EFI/Microsoft/Boot/bootmgfw.efi

Reading EFI variable /sys/firmware/efi/efivars/Boot0013-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0013 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0014-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0014 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0015-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0015 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0017-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0017 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0018-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0018 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0019-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0019 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0010-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0010 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0011-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0011 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/Boot0012-8be4df61-93ca-11d2-aa0d-00e098032b8c.
Ignoring boot entry 0x0012 without partition information.
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntries-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Reading EFI variable /sys/firmware/efi/efivars/LoaderEntrySysFail-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
open("/sys/firmware/efi/efivars/LoaderEntrySysFail-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f") failed: No such file or directory
Found default: id "nixos-generation-76.conf" is matched by pattern "nixos-generation-76.conf"
Boot Loader Entry Locations:
          ESP: /boot (/dev/disk/by-partuuid/23749b92-4b31-4f66-b7bc-292970d495b4, $BOOT)
Using entry token: nixos
       config: /boot//loader/loader.conf
        token: nixos

Default Boot Loader Entry:
         type: Boot Loader Specification Type #1 (.conf)
        title: NixOS (Generation 76 NixOS Xantusia 25.11.20251111.9da7f1c (Linux 6.17.7), built on 2025-11-12)
           id: nixos-generation-76.conf
       source: /boot//loader/entries/nixos-generation-76.conf (on the EFI System Partition)
     sort-key: nixos
      version: Generation 76 NixOS Xantusia 25.11.20251111.9da7f1c (Linux 6.17.7), built on 2025-11-12
   machine-id: 8940e535df364015832a1f23d5d14e2f
        linux: /boot//EFI/nixos/4qjs1vihx4r1m29k5gsax5qs8xqcfcha-linux-6.17.7-bzImage.efi
       initrd: /boot//EFI/nixos/mydcm554zycmwaqy0prqcad45ihl3v4v-initrd-linux-6.17.7-initrd.efi
      options: init=/nix/store/mdl479nd9c7lvdi3qqkmxdn56hmx021h-nixos-system-v110-25.11.20251111.9da7f1c/init root=fstab splash loglevel=4 lsm=landlock,yama,bpf
Exit code: 0

```
