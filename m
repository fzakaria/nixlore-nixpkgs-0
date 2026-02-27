From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Fri, 27 Feb 2026 14:56:18 +0000
Message-ID: <493017.c3973383324@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3973383324
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sudo efibootmgr -b 0003 -B
BootCurrent: 0003
Timeout: 0 seconds
BootOrder: 0002,0000,2001,3002,3003,2002,2004
Boot0000* Linux Boot Manager	HD(1,GPT,dc2cc811-8042-4e4a-bc20-296a21ccde39,0x800,0x100000)/\EFI\systemd\systemd-bootx64.efi
Boot0001* USB Hard Drive (UEFI) - Generic-SD Card (Generic-SD Card)	UsbWwid(bda,306,0,20120901030)/HD(2,MBR,0x22b3dfbb,0x76e5000,0x10000)RC
Boot0002  Windows Boot Manager	HD(1,GPT,dc2cc811-8042-4e4a-bc20-296a21ccde39,0x800,0x100000)/\EFI\Microsoft\Boot\bootmgfw.efi57494e444f5753000100000088000000780000004200430044004f0042004a004500430054003d007b00390064006500610038003600320063002d0035006300640064002d0034006500370030002d0061006300630031002d006600330032006200330034003400640034003700390035007d00000000000100000010000000040000007fff0400
Boot2001* EFI USB Device	RC
Boot3002* Internal Hard Disk or Solid State Disk	RC
Boot3003* Internal Hard Disk or Solid State Disk	RC
```
```
sudo efibootmgr -c -b 0003 -d /dev/nvme0n1 -p 1 -l \\efi\\limine\\BOOTX64.EFI -L Limine -o 0003,0002,0000,2001,3002,3003,2002,2004
Invalid BootOrder order entry value0003,0002,0000,2001,3002,3003,2002
                                                                   ^
efibootmgr: entry 2002 does not exist
```
```
efibootmgr
BootCurrent: 0003
Timeout: 0 seconds
BootOrder: 0003,0002,0000,2001,3002,3003,2002,2004
Boot0000* Linux Boot Manager	HD(1,GPT,dc2cc811-8042-4e4a-bc20-296a21ccde39,0x800,0x100000)/\EFI\systemd\systemd-bootx64.efi
Boot0001* USB Hard Drive (UEFI) - Generic-SD Card (Generic-SD Card)	UsbWwid(bda,306,0,20120901030)/HD(2,MBR,0x22b3dfbb,0x76e5000,0x10000)RC
Boot0002  Windows Boot Manager	HD(1,GPT,dc2cc811-8042-4e4a-bc20-296a21ccde39,0x800,0x100000)/\EFI\Microsoft\Boot\bootmgfw.efi57494e444f5753000100000088000000780000004200430044004f0042004a004500430054003d007b00390064006500610038003600320063002d0035006300640064002d0034006500370030002d0061006300630031002d006600330032006200330034003400640034003700390035007d00000000000100000010000000040000007fff0400
Boot0003* Limine	HD(1,GPT,dc2cc811-8042-4e4a-bc20-296a21ccde39,0x800,0x100000)/\efi\limine\BOOTX64.EFI
Boot2001* EFI USB Device	RC
Boot3002* Internal Hard Disk or Solid State Disk	RC
Boot3003* Internal Hard Disk or Solid State Disk	RC
```
