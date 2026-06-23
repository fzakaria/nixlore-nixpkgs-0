From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fwupd is broken with secureboot
Date: Tue, 23 Jun 2026 16:58:36 +0000
Message-ID: <534574.c4781548819@nixpkgs.nixlore.dev>
In-Reply-To: <534574@nixpkgs.nixlore.dev>
References: <534574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534574#issuecomment-4781548819
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my machine too (dotfiles in profile)

```nix
❯ systemctl status fwupd-efi.service
● fwupd-efi.service - Sign fwupd EFI app for secure boot
     Loaded: loaded (/etc/systemd/system/fwupd-efi.service; enabled; preset: ignored)
     Active: active (exited) since Tue 2026-06-23 16:13:00 EEST; 3h 45min ago
 Invocation: 10bea1f099ce4c8aa5d0b0453b3f72b1
    Process: 24196 ExecStart=/nix/store/5gf9xha5l0fqwbjf3xx5vgwwjhlznkym-unit-script-fwupd-efi-start/bin/fwupd-efi-start (code=exited, status=0/SUCCESS)
   Main PID: 24196 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 8.7M read, 0B written
   Mem peak: 16.6M
        CPU: 58ms

Jun 23 16:12:59 hyprnix systemd[1]: Starting Sign fwupd EFI app for secure boot...
Jun 23 16:13:00 hyprnix fwupd-efi-start[24200]: ✓ Signed /run/fwupd-efi/fwupdx64.efi.signed
Jun 23 16:13:00 hyprnix systemd[1]: Finished Sign fwupd EFI app for secure boot.
```

```nix
❯ fwupdmgr update
Devices with the latest available firmware version:
 • UEFI dbx
 • Windows UEFI CA
Devices with no available firmware updates:
 • Database Key
 • KBG50ZNV256G KIOXIA
 • Key Exchange Key
 • System Firmware
 • HP UEFI Secure Boot DB
 • HP UEFI Secure Boot KEK
 • KEK CA
 • Option ROM UEFI CA
 • UEFI CA
```
