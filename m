From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/boot: add boot.loader.efi.firmwareTimeout option
Date: Sat, 28 Mar 2026 00:08:55 +0000
Message-ID: <504257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to manage the UEFI firmware boot menu timeout (the EFI Timeout variable), distinct from boot.loader.timeout which controls the OS bootloader menu (e.g. systemd-boot, GRUB).

The activation script reads the current value directly from efivarfs and only writes when it differs from the configured value, avoiding unnecessary writes to EFI NVRAM. Uses coreutils (od, printf) and chattr for direct efivarfs access with no efibootmgr dependency.

Skips gracefully if the EFI Timeout variable doesn't exist (firmware doesn't support it) or during test/dry-activate actions. Requires boot.loader.efi.canTouchEfiVariables = true.

## Things done

Tested manually on aarch64 system using EDK2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504257
base-commit: 96e87bd250d5f4f3447b87ab7e94689ea19e0c2a
