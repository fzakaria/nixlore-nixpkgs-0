From: "gg-plato" <gg-plato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Sun, 01 Mar 2026 21:06:36 +0000
Message-ID: <493017.c3981027094@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3981027094
X-GitHub-Login: gg-plato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@gg-plato](https://github.com/gg-plato) Can you run the command directly and paste its output?
> 
> `/nix/store/c41lpawhs65ny7lr7xy9v2sv6zf4lfxb-efibootmgr-18/bin/efibootmgr -c -d /dev/nvme0n1 -p 1 -l \efi\limine\BOOTX64.EFI -L Limine`

Well, it's my friends PC, so I had to wait till he had time to look at this, sorry for the delay:

```
sudo /nix/store/c41lpawhs65ny7lr7xy9v2sv6zf4lfxb-efibootmgr-18/bin/efibootmgr -c -d /dev/nvme0n1 -p 1 -l \efi\limine\BOOTX64.EFI -L Limine
Could not prepare Boot variable: No space left on device
```

```
sudo /nix/store/c41lpawhs65ny7lr7xy9v2sv6zf4lfxb-efibootmgr-18/bin/efibootmgr
[sudo: authenticate] Password:
BootCurrent: 0003
Timeout: 1 seconds
BootOrder: 0003,0000,0001,0002,0004
Boot0000* Windows Boot Manager  VenHw(99e275e7-75a0-4b37-a2e6-c5385e6c00cb)57494e444f5753000100000088000000780000004200430044004f0042004a004500430054003d007b00390064006500610038003600320063002d0035006300640064002d0034006500370030002d0061006300630031002d006600330032006200330034003400640034003700390035007d00000063000100000010000000040000007fff0400
Boot0001* UEFI:CD/DVD Drive     BBS(129,,0x0)
Boot0002* UEFI:Removable Device BBS(130,,0x0)
Boot0003* UEFI OS       HD(1,GPT,9d45a1bc-636a-429c-953e-f9d28b76d498,0x1000,0x200000)/\EFI\BOOT\BOOTX64.EFI0000424f
Boot0004* UEFI:Network Device   BBS(131,,0x0)
```

I tried `sudo /nix/store/c41lpawhs65ny7lr7xy9v2sv6zf4lfxb-efibootmgr-18/bin/efibootmgr -b 0000 -B` to delete an old entry and got the same error, no space left on the device.
