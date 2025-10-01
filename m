From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_ieee1275: init at 2.12
Date: Wed, 01 Oct 2025 15:10:36 +0000
Message-ID: <442701.c3356899032@nixpkgs.nixlore.dev>
In-Reply-To: <442701@nixpkgs.nixlore.dev>
References: <442701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442701#issuecomment-3356899032
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't *think* I can get this tested via a VM test on my POWER machine.

The `-machine powernv` emulation that we default to rn doesn't support the OpenFirmware way of booting anymore. And there seems to be some issue with the `-machine pseries` emulation on big-endian, cus it can't even boot the kernel from a Debian installer properly:
```
Booting Linux via __start() @ 0x0000000002000000 ...
[    0.000000] BUG: Kernel NULL pointer dereference on read at 0x00000080
[    0.000000] Faulting instruction address: 0xc0000000012cd608
[    0.000000] Oops: Kernel access of bad area, sig: 7 [#1]
[    0.000000] BE PAGE_SIZE=64K MMU=Radix SMP NR_CPUS=2048 NUMA pSeries
[    0.000000] Modules linked in:
[    0.000000] CPU: 0 PID: 0 Comm: swapper Not tainted 6.1.0-9-powerpc64 #1  Debian 6.1.27-1
[    0.000000] Hardware name: IBM pSeries (emulated by qemu) POWER10 (raw) 0x801200 0xf000006 of:SLOF,HEAD pSeries
[    0.000000] NIP:  c0000000012cd608 LR: c0000000012cd5d4 CTR: c0000000004ce598
[    0.000000] REGS: c000000001b47a10 TRAP: 0300   Not tainted  (6.1.0-9-powerpc64 Debian 6.1.27-1)
[    0.000000] MSR:  8000000000001032 <SF,ME,IR,DR,RI>  CR: 24004288  XER: 20040000
[    0.000000] CFAR: c0000000004ce6ec DAR: 0000000000000080 DSISR: 00080000 IRQMASK: 1 
[    0.000000] GPR00: c0000000012cd5d4 c000000001b47cb0 c00000000118e900 c000000001b47d30 
[    0.000000] GPR04: 0000000000000100 c000000001b47d48 c000000001b47d50 0000000080000000 
[    0.000000] GPR08: 0000000100000001 0000000000000000 c000000001c1dcb8 0000000000000000 
[    0.000000] GPR12: c000000001cb6598 c000000001d50000 0000000003bd00e8 0000000002faf058 
[    0.000000] GPR16: 0000000002faf458 0000000002faf1d0 0000000002faf948 0000000002fe9948 
[    0.000000] GPR20: 0000000002faf970 0000000002faf978 000000000000083c c000000001013138 
[    0.000000] GPR24: 4ec4ec4ec4ec4ec5 0000000000000000 0000000000000000 0000000000000000 
[    0.000000] GPR28: 0000000000000000 0000000000000000 0000000000000000 c00000007ff8eb00 
[    0.000000] NIP [c0000000012cd608] .free_area_init+0x460/0x5d8
[    0.000000] LR [c0000000012cd5d4] .free_area_init+0x42c/0x5d8
[    0.000000] Call Trace:
[    0.000000] [c000000001b47cb0] [c0000000012cd5d4] .free_area_init+0x42c/0x5d8 (unreliable)
[    0.000000] [c000000001b47db0] [c000000001293eb8] .paging_init+0x94/0xb0
[    0.000000] [c000000001b47e30] [c00000000128a2e0] .setup_arch+0x474/0x4bc
[    0.000000] [c000000001b47ed0] [c0000000012843c8] .start_kernel+0xb4/0x974
[    0.000000] [c000000001b47f90] [c00000000000df50] start_here_common+0x1c/0x20
[    0.000000] Instruction dump:
[    0.000000] 7b1807c6 6718c4ec 63184ec5 81210080 2c090000 41800118 e9210086 3d4200a9 
[    0.000000] 3b400000 394af3b8 79291f24 7f8a482a <e93c0080> 2c290000 418200c0 e93c0068 
[    0.000000] ---[ end trace 0000000000000000 ]---
```
(this works properly on my x86_64 workstation)

So I guess I'll see if I can make an installer image, and try to test it that way…
