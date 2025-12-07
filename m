From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: incus-agent static builds with interpreter unusable on non-nix Linux VMs
Date: Sun, 07 Dec 2025 14:03:31 +0000
Message-ID: <468512.c3622135193@nixpkgs.nixlore.dev>
In-Reply-To: <468512@nixpkgs.nixlore.dev>
References: <468512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468512#issuecomment-3622135193
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's readelf from inside the Ubuntu VM.

```
root@wired-impala:~# readelf -l /run/incus_agent/incus-agent

Elf file type is EXEC (Executable file)
Entry point 0x484f60
There are 6 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x0000000000400040 0x0000000000400040
                 0x0000000000000150 0x0000000000000150  R      0x1000
  NOTE           0x0000000000000f78 0x0000000000400f78 0x0000000000400f78
                 0x0000000000000064 0x0000000000000064  R      0x4
  LOAD           0x0000000000000000 0x0000000000400000 0x0000000000400000
                 0x00000000007ff211 0x00000000007ff211  R E    0x1000
  LOAD           0x0000000000800000 0x0000000000c00000 0x0000000000c00000
                 0x00000000008f06a8 0x00000000008f06a8  R      0x1000
  LOAD           0x00000000010f1000 0x00000000014f1000 0x00000000014f1000
                 0x0000000000086460 0x00000000000d0a60  RW     0x1000
  GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RW     0x8

 Section to Segment mapping:
  Segment Sections...
   00
   01     .note.go.buildid
   02     .text .note.gnu.build-id .note.go.buildid
   03     .rodata .typelink .itablink .gosymtab .gopclntab
   04     .go.buildinfo .go.fipsinfo .noptrdata .data .bss .noptrbss
   05
```
