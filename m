From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 26 Oct 2025 20:37:11 +0000
Message-ID: <449939.c3448908302@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3448908302
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found some time for testing... TL;DR: Dammit!

---
Testing my real machine again:
- ℹ️ Running `25.11.20251022.01f116e` with `6.16.12`, systemd 258 (recently updated!) for 4 days, no issues.
- ℹ️ Updating to latest inputs (inputs will be fixed on `6a08e6b` for all tests from now on)
- 🔧 Rebuilding (and failing due to 6.16 being EOL - great timing!)
- 📝 Pinning to kernel 6.12
- ✔️ Rebuild and reboot - works
- 📝 Pinning to 6.17.5
- ❗ Rebuild and reboot - same issue as before, machine freezes without output

---
Now testing in a virtual machine, using proxmox and a uefi/tpm enabled qemu kvm vm.

https://github.com/user-attachments/assets/1c9b71d7-b24d-4cd9-ae30-93285ff252ef

Nixos is installed using nixos-anywhere, using the latest kernel, with luks-encrypted partition holding lvm with the root volume - works.
I downgrade the kernel to 6.12.55 for testing - works.
I copy most of my regular config and just remove the most obvious things, like the GUI.
I added lanzaboote, generated keys and enrolled them.
I upgraded to 6.17.5 again.
And it still f-ing works.
```text
flo@debug ~> sudo bootctl status --no-pager 
System:
      Firmware: UEFI 2.70 (Proxmox distribution of EDK II 1.00)
 Firmware Arch: x64
   Secure Boot: enabled (user)
  TPM2 Support: yes
  Measured UKI: yes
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
     Partition: /dev/disk/by-partuuid/3cabc900-5772-4699-a1bf-950cb4abd658
        Loader: └─/boot//EFI/systemd/systemd-bootx64.efi
 Current Entry: nixos-generation-3-4awazwdp3ie2nmz36e7rhjhq4tbcg7mwegmixubihvgh6z3e6ufq.efi

Current Stub:
      Product: lanzastub 0.4.2
     Features: ✓ Stub reports loader partition information
               ✗ Stub reports stub partition information
               ✗ Stub reports network boot URL
               ✗ Picks up credentials from boot partition
               ✗ Picks up system extension images from boot partition
               ✗ Picks up configuration extension images from boot partition
               ✗ Measures kernel+command line+sysexts
               ✗ Support for passing random seed to OS
               ✗ Pick up .cmdline from addons
               ✗ Pick up .cmdline from SMBIOS Type 11
               ✗ Pick up .dtb from addons
               ✗ Stub understands profile selector

Random Seed:
 System Token: set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/3cabc900-5772-4699-a1bf-950cb4abd658)
         File: ├─/boot//EFI/systemd/systemd-bootx64.efi (systemd-boot 258)
               └─/boot//EFI/BOOT/BOOTX64.EFI (systemd-boot 258)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0002
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/3cabc900-5772-4699-a1bf-950cb4abd658
         File: └─/boot//EFI/systemd/systemd-bootx64.efi

Boot Loader Entry Locations:
          ESP: /boot (/dev/disk/by-partuuid/3cabc900-5772-4699-a1bf-950cb4abd658, $BOOT)
       config: /boot//loader/loader.conf
        token: nixos

Default Boot Loader Entry:
         type: Boot Loader Specification Type #2 (UKI, .efi)
        title: NixOS Xantusia 25.11.20251025.6a08e6b (Linux 6.17.5) (Generation 3, 2025-10-26)
           id: nixos-generation-3-4awazwdp3ie2nmz36e7rhjhq4tbcg7mwegmixubihvgh6z3e6ufq.efi
       source: /boot//EFI/Linux/nixos-generation-3-4awazwdp3ie2nmz36e7rhjhq4tbcg7mwegmixubihvgh6z3e6ufq.efi (on the EFI System Partition)
     sort-key: lanza
      version: Generation 3, 2025-10-26
        linux: /boot//EFI/Linux/nixos-generation-3-4awazwdp3ie2nmz36e7rhjhq4tbcg7mwegmixubihvgh6z3e6ufq.efi
      options: init=/nix/store/3c4sfsjb1fc9wnh9f8gcv86fz5cqm4qb-nixos-system-debug-25.11.20251025.6a08e6b/init zswap.enabled=1 zswap.compressor=lz4 zswap.max_pool_percent=20 zswap.shrinker_enabled=1 root=fstab loglevel=4 lsm=landlock,yama,bpf
```
My conclusion so far? It must be a hardware issue, probably firmware-related. I'll upgrade my firmware in the coming days, can't afford issues at the moment. My current firmware is ~3 years old... maybe something changed.

Sorry for the lack of good news...
