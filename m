From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: Make EFI_ZBOOT and rebuildImage work on riscv64
Date: Sun, 29 Nov 2026 18:29:43 +0000
Message-ID: <594828.c7260527297@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828#issuecomment-7260527297
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICS, before this PR the given nix file fails with:
```console
$ uname --machine
x86_64
$ nix -L build -f riscv64.nix
[…]
error: Cannot build '/nix/store/asnzhgw7c1zkivyczpvlx6zvhfdd9h5s-linux-riscv64-unknown-linux-gnu-6.1.193.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/avki0zp5n5bg28is12rgjcsicwf1mi73-linux-riscv64-unknown-linux-gnu-6.1.193-modules
         /nix/store/ybr075nkwcbpcnznk494r1zk1cwqc31y-linux-riscv64-unknown-linux-gnu-6.1.193-dev
         /nix/store/z83acyrshym6dg1lv6xg6pj8q9h4n7ym-linux-riscv64-unknown-linux-gnu-6.1.193
       Last 25 log lines:
       >   BTF [M] sound/usb/caiaq/snd-usb-caiaq.ko
       >   LD [M]  sound/usb/hiface/snd-usb-hiface.ko
       >   BTF [M] sound/usb/hiface/snd-usb-hiface.ko
       >   LD [M]  sound/usb/line6/snd-usb-line6.ko
       >   LD [M]  sound/usb/line6/snd-usb-pod.ko
       >   BTF [M] sound/usb/line6/snd-usb-pod.ko
       >   BTF [M] sound/usb/line6/snd-usb-line6.ko
       >   LD [M]  sound/usb/line6/snd-usb-podhd.ko
       >   BTF [M] sound/usb/line6/snd-usb-podhd.ko
       >   LD [M]  sound/usb/line6/snd-usb-toneport.ko
       >   BTF [M] sound/soc/snd-soc-core.ko
       >   BTF [M] sound/usb/line6/snd-usb-toneport.ko
       >   LD [M]  sound/usb/line6/snd-usb-variax.ko
       >   BTF [M] sound/usb/line6/snd-usb-variax.ko
       >   LD [M]  sound/usb/misc/snd-ua101.ko
       >   LD [M]  sound/usb/snd-usb-audio.ko
       >   BTF [M] sound/usb/misc/snd-ua101.ko
       >   LD [M]  sound/usb/snd-usbmidi-lib.ko
       >   BTF [M] sound/usb/snd-usbmidi-lib.ko
       >   LD [M]  sound/virtio/virtio_snd.ko
       >   BTF [M] sound/usb/snd-usb-audio.ko
       >   BTF [M] sound/virtio/virtio_snd.ko
       >   LD [M]  virt/lib/irqbypass.ko
       >   BTF [M] virt/lib/irqbypass.ko
       > make: *** [Makefile:238: __sub-make] Error 2
       For full logs, run:
         nix log /nix/store/asnzhgw7c1zkivyczpvlx6zvhfdd9h5s-linux-riscv64-unknown-linux-gnu-6.1.193.drv
error: Cannot build '/nix/store/biw1ifin0pb6dxj2ihiv4nc8g3634c1k-tests.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p4qscmvn99r5agbiqw17g1i7igra898w-tests
```
With this PR, the build succeeds with the following `result`:
```
========== Testing /nix/store/5n08s3cij0gdhalp6b13mvyjnvij3b8m-linux-riscv64-unknown-linux-gnu-6.1.193/Image ==========
/nix/store/5n08s3cij0gdhalp6b13mvyjnvij3b8m-linux-riscv64-unknown-linux-gnu-6.1.193/Image: Linux kernel RISC-V boot executable Image, little-endian

OpenSBI v1.8.1
   ____                    _____ ____ _____
  / __ \                  / ____|  _ \_   _|
 | |  | |_ __   ___ _ __ | (___ | |_) || |
 | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
 | |__| | |_) |  __/ | | |____) | |_) || |_
  \____/| .__/ \___|_| |_|_____/|____/_____|
        | |
        |_|

Platform Name               : riscv-virtio,qemu
Platform Features           : medeleg
Platform HART Count         : 1
Platform HART Protection    : pmp
Platform IPI Device         : aclint-mswi
Platform Timer Device       : aclint-mtimer @ 10000000Hz
Platform Console Device     : uart8250
Platform HSM Device         : ---
Platform PMU Device         : ---
Platform Reboot Device      : syscon-reboot
Platform Shutdown Device    : syscon-poweroff
Platform Suspend Device     : ---
Platform CPPC Device        : ---
Firmware Base               : 0x80000000
Firmware Size               : 321 KB
Firmware RW Offset          : 0x40000
Firmware RW Size            : 65 KB
Firmware Heap Offset        : 0x47000
Firmware Heap Size          : 37 KB (total), 0 KB (reserved), 12 KB (used), 23 KB (free)
Firmware Scratch Size       : 4096 B (total), 1464 B (used), 2632 B (free)
Runtime SBI Version         : 3.0
Standard SBI Extensions     : time,rfnc,ipi,base,hsm,srst,pmu,dbcn,fwft,legacy,dbtr,sse
Experimental SBI Extensions : none

Domain0 Name                : root
Domain0 Boot HART           : 0
Domain0 HARTs               : 0*
Domain0 Region00            : 0x0000000080040000-0x000000008005ffff M: (F,R,W) S/U: ()
Domain0 Region01            : 0x0000000080000000-0x000000008003ffff M: (F,R,X) S/U: ()
Domain0 Region02            : 0x0000000000100000-0x0000000000100fff M: (I,R,W) S/U: (R,W)
Domain0 Region03            : 0x0000000010000000-0x0000000010000fff M: (I,R,W) S/U: (R,W)
Domain0 Region04            : 0x0000000002000000-0x000000000200ffff M: (I,R,W) S/U: ()
Domain0 Region05            : 0x000000000c400000-0x000000000c5fffff M: (I,R,W) S/U: (R,W)
Domain0 Region06            : 0x000000000c000000-0x000000000c3fffff M: (I,R,W) S/U: (R,W)
Domain0 Region07            : 0x0000000000000000-0xffffffffffffffff M: () S/U: (R,W,X)
Domain0 Next Address        : 0x0000000020000000
Domain0 Next Arg1           : 0x000000017fe00000
Domain0 Next Mode           : S-mode
Domain0 SysReset            : yes
Domain0 SysSuspend          : yes

Boot HART ID                : 0
Boot HART Domain            : root
Boot HART Priv Version      : v1.12
Boot HART Base ISA          : rv64imafdch
Boot HART ISA Extensions    : sstc,zicntr,zihpm,zicboz,zicbom,sdtrig,svadu
Boot HART PMP Count         : 16
Boot HART PMP Granularity   : 2 bits
Boot HART PMP Address Bits  : 54
Boot HART MHPM Info         : 16 (0x0007fff8)
Boot HART Debug Triggers    : 2 triggers
Boot HART MIDELEG           : 0x0000000000001666
Boot HART MEDELEG           : 0x0000000000f4b509
[2J[004D[=3h[2J[009D[2J[004D[8;056;240t[2J[016DRISC-V EDK2 firmware version 2.7
Press ESCAPE within 5 seconds for boot options EFI stub: Booting Linux Kernel...
EFI stub: Using DTB from configuration table
EFI stub: Exiting boot services...
[    0.894072] syscon-poweroff poweroff: pm_power_off already claimed for sbi_srst_power_off
[    2.155870] /dev/root: Can't open blockdev
[    2.156737] Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
[    2.157140] CPU: 0 PID: 1 Comm: swapper/0 Not tainted 6.1.193 #1-NixOS
[    2.157359] Hardware name: riscv-virtio,qemu (DT)
[    2.157631] Call Trace:
[    2.157851] [<ffffffff80006a00>] dump_backtrace+0x28/0x30
[    2.158179] [<ffffffff80aad418>] show_stack+0x3a/0x44
[    2.158343] [<ffffffff80aba00c>] dump_stack_lvl+0x44/0x5c
[    2.158500] [<ffffffff80aba03c>] dump_stack+0x18/0x20
[    2.158693] [<ffffffff80aad6f0>] panic+0x11e/0x2fc
[    2.158826] [<ffffffff80c01a70>] mount_block_root+0x19a/0x24a
[    2.159036] [<ffffffff80c01c68>] mount_root+0x148/0x15e
[    2.159187] [<ffffffff80c01ddc>] prepare_namespace+0x15e/0x19e
[    2.159366] [<ffffffff80c01498>] kernel_init_freeable+0x288/0x2a8
[    2.159536] [<ffffffff80abaa74>] kernel_init+0x28/0x160
[    2.159685] [<ffffffff80003f98>] ret_from_exception+0x0/0x16
========== Testing /nix/store/y1v1zy1z1snpp6a1rrqbrx360asqk00v-linux-riscv64-unknown-linux-gnu-6.1.193/vmlinuz.efi ==========
/nix/store/y1v1zy1z1snpp6a1rrqbrx360asqk00v-linux-riscv64-unknown-linux-gnu-6.1.193/vmlinuz.efi: Linux kernel RISC-V64 EFI executable zstd22 compressed zboot Image

OpenSBI v1.8.1
   ____                    _____ ____ _____
  / __ \                  / ____|  _ \_   _|
 | |  | |_ __   ___ _ __ | (___ | |_) || |
 | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
 | |__| | |_) |  __/ | | |____) | |_) || |_
  \____/| .__/ \___|_| |_|_____/|____/_____|
        | |
        |_|

Platform Name               : riscv-virtio,qemu
Platform Features           : medeleg
Platform HART Count         : 1
Platform HART Protection    : pmp
Platform IPI Device         : aclint-mswi
Platform Timer Device       : aclint-mtimer @ 10000000Hz
Platform Console Device     : uart8250
Platform HSM Device         : ---
Platform PMU Device         : ---
Platform Reboot Device      : syscon-reboot
Platform Shutdown Device    : syscon-poweroff
Platform Suspend Device     : ---
Platform CPPC Device        : ---
Firmware Base               : 0x80000000
Firmware Size               : 321 KB
Firmware RW Offset          : 0x40000
Firmware RW Size            : 65 KB
Firmware Heap Offset        : 0x47000
Firmware Heap Size          : 37 KB (total), 0 KB (reserved), 12 KB (used), 23 KB (free)
Firmware Scratch Size       : 4096 B (total), 1464 B (used), 2632 B (free)
Runtime SBI Version         : 3.0
Standard SBI Extensions     : time,rfnc,ipi,base,hsm,srst,pmu,dbcn,fwft,legacy,dbtr,sse
Experimental SBI Extensions : none

Domain0 Name                : root
Domain0 Boot HART           : 0
Domain0 HARTs               : 0*
Domain0 Region00            : 0x0000000080040000-0x000000008005ffff M: (F,R,W) S/U: ()
Domain0 Region01            : 0x0000000080000000-0x000000008003ffff M: (F,R,X) S/U: ()
Domain0 Region02            : 0x0000000000100000-0x0000000000100fff M: (I,R,W) S/U: (R,W)
Domain0 Region03            : 0x0000000010000000-0x0000000010000fff M: (I,R,W) S/U: (R,W)
Domain0 Region04            : 0x0000000002000000-0x000000000200ffff M: (I,R,W) S/U: ()
Domain0 Region05            : 0x000000000c400000-0x000000000c5fffff M: (I,R,W) S/U: (R,W)
Domain0 Region06            : 0x000000000c000000-0x000000000c3fffff M: (I,R,W) S/U: (R,W)
Domain0 Region07            : 0x0000000000000000-0xffffffffffffffff M: () S/U: (R,W,X)
Domain0 Next Address        : 0x0000000020000000
Domain0 Next Arg1           : 0x000000017fe00000
Domain0 Next Mode           : S-mode
Domain0 SysReset            : yes
Domain0 SysSuspend          : yes

Boot HART ID                : 0
Boot HART Domain            : root
Boot HART Priv Version      : v1.12
Boot HART Base ISA          : rv64imafdch
Boot HART ISA Extensions    : sstc,zicntr,zihpm,zicboz,zicbom,sdtrig,svadu
Boot HART PMP Count         : 16
Boot HART PMP Granularity   : 2 bits
Boot HART PMP Address Bits  : 54
Boot HART MHPM Info         : 16 (0x0007fff8)
Boot HART Debug Triggers    : 2 triggers
Boot HART MIDELEG           : 0x0000000000001666
Boot HART MEDELEG           : 0x0000000000f4b509
[2J[004D[=3h[2J[009D[2J[004D[8;056;240t[2J[016DRISC-V EDK2 firmware version 2.7
Press ESCAPE within 5 seconds for boot options EFI stub: Booting Linux Kernel...
EFI stub: Using DTB from configuration table
EFI stub: Exiting boot services...
[    0.935889] syscon-poweroff poweroff: pm_power_off already claimed for sbi_srst_power_off
[    1.077110] /dev/root: Can't open blockdev
[    1.077886] Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
[    1.078270] CPU: 0 PID: 1 Comm: swapper/0 Not tainted 6.1.193 #1-NixOS
[    1.078476] Hardware name: riscv-virtio,qemu (DT)
[    1.078724] Call Trace:
[    1.078890] [<ffffffff80006a00>] dump_backtrace+0x28/0x30
[    1.079176] [<ffffffff80aad418>] show_stack+0x3a/0x44
[    1.079338] [<ffffffff80aba00c>] dump_stack_lvl+0x44/0x5c
[    1.079508] [<ffffffff80aba03c>] dump_stack+0x18/0x20
[    1.079665] [<ffffffff80aad6f0>] panic+0x11e/0x2fc
[    1.079817] [<ffffffff80c01a70>] mount_block_root+0x19a/0x24a
[    1.080015] [<ffffffff80c01c68>] mount_root+0x148/0x15e
[    1.080180] [<ffffffff80c01ddc>] prepare_namespace+0x15e/0x19e
[    1.080358] [<ffffffff80c01498>] kernel_init_freeable+0x288/0x2a8
[    1.080538] [<ffffffff80abaa74>] kernel_init+0x28/0x160
[    1.080700] [<ffffffff80003f98>] ret_from_exception+0x0/0x16
========== Testing /nix/store/0py670ilmckd31c3kc5pc7g106sz0k7f-linux-riscv64-unknown-linux-gnu-6.18.65/Image ==========
/nix/store/0py670ilmckd31c3kc5pc7g106sz0k7f-linux-riscv64-unknown-linux-gnu-6.18.65/Image: Linux kernel RISC-V boot executable Image, little-endian

OpenSBI v1.8.1
   ____                    _____ ____ _____
  / __ \                  / ____|  _ \_   _|
 | |  | |_ __   ___ _ __ | (___ | |_) || |
 | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
 | |__| | |_) |  __/ | | |____) | |_) || |_
  \____/| .__/ \___|_| |_|_____/|____/_____|
        | |
        |_|

Platform Name               : riscv-virtio,qemu
Platform Features           : medeleg
Platform HART Count         : 1
Platform HART Protection    : pmp
Platform IPI Device         : aclint-mswi
Platform Timer Device       : aclint-mtimer @ 10000000Hz
Platform Console Device     : uart8250
Platform HSM Device         : ---
Platform PMU Device         : ---
Platform Reboot Device      : syscon-reboot
Platform Shutdown Device    : syscon-poweroff
Platform Suspend Device     : ---
Platform CPPC Device        : ---
Firmware Base               : 0x80000000
Firmware Size               : 321 KB
Firmware RW Offset          : 0x40000
Firmware RW Size            : 65 KB
Firmware Heap Offset        : 0x47000
Firmware Heap Size          : 37 KB (total), 0 KB (reserved), 12 KB (used), 23 KB (free)
Firmware Scratch Size       : 4096 B (total), 1464 B (used), 2632 B (free)
Runtime SBI Version         : 3.0
Standard SBI Extensions     : time,rfnc,ipi,base,hsm,srst,pmu,dbcn,fwft,legacy,dbtr,sse
Experimental SBI Extensions : none

Domain0 Name                : root
Domain0 Boot HART           : 0
Domain0 HARTs               : 0*
Domain0 Region00            : 0x0000000080040000-0x000000008005ffff M: (F,R,W) S/U: ()
Domain0 Region01            : 0x0000000080000000-0x000000008003ffff M: (F,R,X) S/U: ()
Domain0 Region02            : 0x0000000000100000-0x0000000000100fff M: (I,R,W) S/U: (R,W)
Domain0 Region03            : 0x0000000010000000-0x0000000010000fff M: (I,R,W) S/U: (R,W)
Domain0 Region04            : 0x0000000002000000-0x000000000200ffff M: (I,R,W) S/U: ()
Domain0 Region05            : 0x000000000c400000-0x000000000c5fffff M: (I,R,W) S/U: (R,W)
Domain0 Region06            : 0x000000000c000000-0x000000000c3fffff M: (I,R,W) S/U: (R,W)
Domain0 Region07            : 0x0000000000000000-0xffffffffffffffff M: () S/U: (R,W,X)
Domain0 Next Address        : 0x0000000020000000
Domain0 Next Arg1           : 0x000000017fe00000
Domain0 Next Mode           : S-mode
Domain0 SysReset            : yes
Domain0 SysSuspend          : yes

Boot HART ID                : 0
Boot HART Domain            : root
Boot HART Priv Version      : v1.12
Boot HART Base ISA          : rv64imafdch
Boot HART ISA Extensions    : sstc,zicntr,zihpm,zicboz,zicbom,sdtrig,svadu
Boot HART PMP Count         : 16
Boot HART PMP Granularity   : 2 bits
Boot HART PMP Address Bits  : 54
Boot HART MHPM Info         : 16 (0x0007fff8)
Boot HART Debug Triggers    : 2 triggers
Boot HART MIDELEG           : 0x0000000000001666
Boot HART MEDELEG           : 0x0000000000f4b509
[2J[004D[=3h[2J[009D[2J[004D[8;056;240t[2J[016DRISC-V EDK2 firmware version 2.7
Press ESCAPE within 5 seconds for boot options [    1.151129] /dev/root: Can't lookup blockdev
[    1.153278] List of all bdev filesystems:
[    1.153415]  ext3
[    1.153444]  ext4
[    1.153512]  vfat
[    1.153575]  msdos
[    1.153645]
[    1.153990] Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
[    1.154651] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted 6.18.65 #1-NixOS PREEMPTLAZY
[    1.154946] Hardware name: QEMU QEMU Virtual Machine, BIOS 2.7 02/02/2022
[    1.155215] Call Trace:
[    1.155385] [<ffffffff8001c458>] dump_backtrace+0x28/0x38
[    1.155800] [<ffffffff8000257a>] show_stack+0x3a/0x48
[    1.155965] [<ffffffff80014f62>] dump_stack_lvl+0x5a/0x80
[    1.156117] [<ffffffff80014fa0>] dump_stack+0x18/0x20
[    1.156261] [<ffffffff80002d1e>] vpanic+0xf6/0x318
[    1.156399] [<ffffffff80002f7e>] panic+0x3e/0x40
[    1.156533] [<ffffffff81001f56>] mount_root_generic+0x266/0x328
[    1.156717] [<ffffffff810021ba>] mount_root+0x1a2/0x1c8
[    1.156878] [<ffffffff810023ec>] prepare_namespace+0x20c/0x270
[    1.157037] [<ffffffff8100171a>] kernel_init_freeable+0x2fa/0x328
[    1.157199] [<ffffffff80f34172>] kernel_init+0x2a/0x168
[    1.157346] [<ffffffff80017a26>] ret_from_fork_kernel+0x16/0x1a8
[    1.157650] [<ffffffff80f413fe>] ret_from_fork_kernel_asm+0x16/0x18
[    1.158124] Kernel Offset: 0x0 from 0xffffffff80000000
========== Testing /nix/store/ag2d0y292zmznjyd2r1yzhbng6ca9r6v-linux-riscv64-unknown-linux-gnu-6.18.65/vmlinuz.efi ==========
/nix/store/ag2d0y292zmznjyd2r1yzhbng6ca9r6v-linux-riscv64-unknown-linux-gnu-6.18.65/vmlinuz.efi: Linux kernel RISC-V64 EFI executable zstd compressed zboot Image

OpenSBI v1.8.1
   ____                    _____ ____ _____
  / __ \                  / ____|  _ \_   _|
 | |  | |_ __   ___ _ __ | (___ | |_) || |
 | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
 | |__| | |_) |  __/ | | |____) | |_) || |_
  \____/| .__/ \___|_| |_|_____/|____/_____|
        | |
        |_|

Platform Name               : riscv-virtio,qemu
Platform Features           : medeleg
Platform HART Count         : 1
Platform HART Protection    : pmp
Platform IPI Device         : aclint-mswi
Platform Timer Device       : aclint-mtimer @ 10000000Hz
Platform Console Device     : uart8250
Platform HSM Device         : ---
Platform PMU Device         : ---
Platform Reboot Device      : syscon-reboot
Platform Shutdown Device    : syscon-poweroff
Platform Suspend Device     : ---
Platform CPPC Device        : ---
Firmware Base               : 0x80000000
Firmware Size               : 321 KB
Firmware RW Offset          : 0x40000
Firmware RW Size            : 65 KB
Firmware Heap Offset        : 0x47000
Firmware Heap Size          : 37 KB (total), 0 KB (reserved), 12 KB (used), 23 KB (free)
Firmware Scratch Size       : 4096 B (total), 1464 B (used), 2632 B (free)
Runtime SBI Version         : 3.0
Standard SBI Extensions     : time,rfnc,ipi,base,hsm,srst,pmu,dbcn,fwft,legacy,dbtr,sse
Experimental SBI Extensions : none

Domain0 Name                : root
Domain0 Boot HART           : 0
Domain0 HARTs               : 0*
Domain0 Region00            : 0x0000000080040000-0x000000008005ffff M: (F,R,W) S/U: ()
Domain0 Region01            : 0x0000000080000000-0x000000008003ffff M: (F,R,X) S/U: ()
Domain0 Region02            : 0x0000000000100000-0x0000000000100fff M: (I,R,W) S/U: (R,W)
Domain0 Region03            : 0x0000000010000000-0x0000000010000fff M: (I,R,W) S/U: (R,W)
Domain0 Region04            : 0x0000000002000000-0x000000000200ffff M: (I,R,W) S/U: ()
Domain0 Region05            : 0x000000000c400000-0x000000000c5fffff M: (I,R,W) S/U: (R,W)
Domain0 Region06            : 0x000000000c000000-0x000000000c3fffff M: (I,R,W) S/U: (R,W)
Domain0 Region07            : 0x0000000000000000-0xffffffffffffffff M: () S/U: (R,W,X)
Domain0 Next Address        : 0x0000000020000000
Domain0 Next Arg1           : 0x000000017fe00000
Domain0 Next Mode           : S-mode
Domain0 SysReset            : yes
Domain0 SysSuspend          : yes

Boot HART ID                : 0
Boot HART Domain            : root
Boot HART Priv Version      : v1.12
Boot HART Base ISA          : rv64imafdch
Boot HART ISA Extensions    : sstc,zicntr,zihpm,zicboz,zicbom,sdtrig,svadu
Boot HART PMP Count         : 16
Boot HART PMP Granularity   : 2 bits
Boot HART PMP Address Bits  : 54
Boot HART MHPM Info         : 16 (0x0007fff8)
Boot HART Debug Triggers    : 2 triggers
Boot HART MIDELEG           : 0x0000000000001666
Boot HART MEDELEG           : 0x0000000000f4b509
[2J[004D[=3h[2J[009D[2J[004D[8;056;240t[2J[016DRISC-V EDK2 firmware version 2.7
Press ESCAPE within 5 seconds for boot options [    1.130876] /dev/root: Can't lookup blockdev
[    1.132777] List of all bdev filesystems:
[    1.132914]  ext3
[    1.132942]  ext4
[    1.133008]  vfat
[    1.133070]  msdos
[    1.133138]
[    1.133463] Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
[    1.134116] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted 6.18.65 #1-NixOS PREEMPTLAZY
[    1.134391] Hardware name: QEMU QEMU Virtual Machine, BIOS 2.7 02/02/2022
[    1.134661] Call Trace:
[    1.134834] [<ffffffff8001c458>] dump_backtrace+0x28/0x38
[    1.135259] [<ffffffff8000257a>] show_stack+0x3a/0x48
[    1.135409] [<ffffffff80014f62>] dump_stack_lvl+0x5a/0x80
[    1.135559] [<ffffffff80014fa0>] dump_stack+0x18/0x20
[    1.135701] [<ffffffff80002d1e>] vpanic+0xf6/0x318
[    1.135844] [<ffffffff80002f7e>] panic+0x3e/0x40
[    1.135977] [<ffffffff81001f56>] mount_root_generic+0x266/0x328
[    1.136168] [<ffffffff810021ba>] mount_root+0x1a2/0x1c8
[    1.136320] [<ffffffff810023ec>] prepare_namespace+0x20c/0x270
[    1.136484] [<ffffffff8100171a>] kernel_init_freeable+0x2fa/0x328
[    1.136651] [<ffffffff80f34172>] kernel_init+0x2a/0x168
[    1.136802] [<ffffffff80017a26>] ret_from_fork_kernel+0x16/0x1a8
[    1.137111] [<ffffffff80f413fe>] ret_from_fork_kernel_asm+0x16/0x18
[    1.137589] Kernel Offset: 0x0 from 0xffffffff80000000
========== Testing /nix/store/k6x6rrgknf9mxy3hrm78rj8iypc0b1jc-linux-image-riscv64-unknown-linux-gnu-6.18.65/vmlinuz.efi ==========
/nix/store/k6x6rrgknf9mxy3hrm78rj8iypc0b1jc-linux-image-riscv64-unknown-linux-gnu-6.18.65/vmlinuz.efi: Linux kernel RISC-V64 EFI executable zstd compressed zboot Image

OpenSBI v1.8.1
   ____                    _____ ____ _____
  / __ \                  / ____|  _ \_   _|
 | |  | |_ __   ___ _ __ | (___ | |_) || |
 | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
 | |__| | |_) |  __/ | | |____) | |_) || |_
  \____/| .__/ \___|_| |_|_____/|____/_____|
        | |
        |_|

Platform Name               : riscv-virtio,qemu
Platform Features           : medeleg
Platform HART Count         : 1
Platform HART Protection    : pmp
Platform IPI Device         : aclint-mswi
Platform Timer Device       : aclint-mtimer @ 10000000Hz
Platform Console Device     : uart8250
Platform HSM Device         : ---
Platform PMU Device         : ---
Platform Reboot Device      : syscon-reboot
Platform Shutdown Device    : syscon-poweroff
Platform Suspend Device     : ---
Platform CPPC Device        : ---
Firmware Base               : 0x80000000
Firmware Size               : 321 KB
Firmware RW Offset          : 0x40000
Firmware RW Size            : 65 KB
Firmware Heap Offset        : 0x47000
Firmware Heap Size          : 37 KB (total), 0 KB (reserved), 12 KB (used), 23 KB (free)
Firmware Scratch Size       : 4096 B (total), 1464 B (used), 2632 B (free)
Runtime SBI Version         : 3.0
Standard SBI Extensions     : time,rfnc,ipi,base,hsm,srst,pmu,dbcn,fwft,legacy,dbtr,sse
Experimental SBI Extensions : none

Domain0 Name                : root
Domain0 Boot HART           : 0
Domain0 HARTs               : 0*
Domain0 Region00            : 0x0000000080040000-0x000000008005ffff M: (F,R,W) S/U: ()
Domain0 Region01            : 0x0000000080000000-0x000000008003ffff M: (F,R,X) S/U: ()
Domain0 Region02            : 0x0000000000100000-0x0000000000100fff M: (I,R,W) S/U: (R,W)
Domain0 Region03            : 0x0000000010000000-0x0000000010000fff M: (I,R,W) S/U: (R,W)
Domain0 Region04            : 0x0000000002000000-0x000000000200ffff M: (I,R,W) S/U: ()
Domain0 Region05            : 0x000000000c400000-0x000000000c5fffff M: (I,R,W) S/U: (R,W)
Domain0 Region06            : 0x000000000c000000-0x000000000c3fffff M: (I,R,W) S/U: (R,W)
Domain0 Region07            : 0x0000000000000000-0xffffffffffffffff M: () S/U: (R,W,X)
Domain0 Next Address        : 0x0000000020000000
Domain0 Next Arg1           : 0x000000017fe00000
Domain0 Next Mode           : S-mode
Domain0 SysReset            : yes
Domain0 SysSuspend          : yes

Boot HART ID                : 0
Boot HART Domain            : root
Boot HART Priv Version      : v1.12
Boot HART Base ISA          : rv64imafdch
Boot HART ISA Extensions    : sstc,zicntr,zihpm,zicboz,zicbom,sdtrig,svadu
Boot HART PMP Count         : 16
Boot HART PMP Granularity   : 2 bits
Boot HART PMP Address Bits  : 54
Boot HART MHPM Info         : 16 (0x0007fff8)
Boot HART Debug Triggers    : 2 triggers
Boot HART MIDELEG           : 0x0000000000001666
Boot HART MEDELEG           : 0x0000000000f4b509
[2J[004D[=3h[2J[009D[2J[004D[8;056;240t[2J[016DRISC-V EDK2 firmware version 2.7
Press ESCAPE within 5 seconds for boot options [    1.155716] /dev/root: Can't lookup blockdev
[    1.157890] List of all bdev filesystems:
[    1.158034]  ext3
[    1.158062]  ext4
[    1.158129]  vfat
[    1.158193]  msdos
[    1.158263]
[    1.158567] Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
[    1.159208] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted 6.18.65 #1-NixOS PREEMPTLAZY
[    1.159470] Hardware name: QEMU QEMU Virtual Machine, BIOS 2.7 02/02/2022
[    1.159716] Call Trace:
[    1.159865] [<ffffffff8001c458>] dump_backtrace+0x28/0x38
[    1.160294] [<ffffffff8000257a>] show_stack+0x3a/0x48
[    1.160426] [<ffffffff80014f62>] dump_stack_lvl+0x5a/0x80
[    1.160563] [<ffffffff80014fa0>] dump_stack+0x18/0x20
[    1.160691] [<ffffffff80002d1e>] vpanic+0xf6/0x318
[    1.160814] [<ffffffff80002f7e>] panic+0x3e/0x40
[    1.160956] [<ffffffff81001f56>] mount_root_generic+0x266/0x328
[    1.161124] [<ffffffff810021ba>] mount_root+0x1a2/0x1c8
[    1.161256] [<ffffffff810023ec>] prepare_namespace+0x20c/0x270
[    1.161399] [<ffffffff8100171a>] kernel_init_freeable+0x2fa/0x328
[    1.161546] [<ffffffff80f34172>] kernel_init+0x2a/0x168
[    1.161678] [<ffffffff80017a26>] ret_from_fork_kernel+0x16/0x1a8
[    1.161969] [<ffffffff80f413fe>] ret_from_fork_kernel_asm+0x16/0x18
[    1.162415] Kernel Offset: 0x0 from 0xffffffff80000000
```
AFAIU, `Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)` is expected, we're only testing that the kernel builds and boots, which is does.
