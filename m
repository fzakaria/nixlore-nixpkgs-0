From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `limine` migration may leave old GRUB UEFI entry first in BootOrder under some conditions
Date: Mon, 13 Jul 2026 03:49:13 +0000
Message-ID: <541302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541302
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ### Summary

  I hit a one-off migration problem while switching from GRUB to Limine on NixOS.

  After rebuilding with Limine enabled, Limine was installed correctly to the ESP and its config contained the latest
  generations, but the machine still booted via the old GRUB EFI entry because UEFI BootOrder still preferred GRUB.

  At the moment I cannot confirm a 100% reliable reproduction. I have migrated from GRUB to Limine successfully before, so
  this may depend on some specific prior boot state or migration path.

  ### Current hypothesis

  This may happen when:
  - the system previously used GRUB in UEFI mode
  - an old GRUB EFI entry is still present in firmware
  - Limine is installed successfully, but BootOrder is not updated to prefer the Limine entry

  I am not yet sure what exact additional condition triggers it.

  ### Relevant configuration

  ```nix
  {
    boot.loader = {
      limine.enable = true;
      efi.canTouchEfiVariables = true;
    };
  }
```
  ### What I observed

  After:

  sudo nixos-rebuild switch --install-bootloader

  Limine was present on the ESP, but firmware still preferred the old GRUB entry.

  efibootmgr -v showed:

  BootCurrent: 0000
  BootOrder: 0000,0001,0002

  Boot0000* NixOS-boot -> \EFI\NixOS-boot\grubx64.efi
  Boot0001* Limine     -> \efi\limine\BOOTX64.EFI

  So the system continued to boot through GRUB.

  ### Why this seems surprising

  - boot.loader.limine.enable = true
  - boot.loader.efi.canTouchEfiVariables = true
  - nixos-rebuild switch --install-bootloader completed
  - Limine EFI binary and limine.conf were updated correctly

  Despite that, the old GRUB EFI entry remained first in BootOrder.

  ### Workaround

  Manually changing BootOrder fixes the issue:

  sudo efibootmgr -o 0001,0000,0002

  After that, the machine boots into Limine normally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541302
