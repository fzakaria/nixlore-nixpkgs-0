From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Thu, 15 Oct 2026 03:36:51 +0000
Message-ID: <574229.c6183822230@nixpkgs.nixlore.dev>
In-Reply-To: <574229@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#issuecomment-6183822230
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why `nixpkgs-review` didn't mention anything about `nixosTests.dnscache`, but this is log from my laptop:

nix-build -A nixosTests.dnscache
```
Machine state will be reset. To keep it, pass --keep-machine-state
start all VLans
(finished: start all VLans, in 0.01 seconds)
Test will time out and terminate in 3600.0 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
machine: waiting for unit tinydns.service
machine: waiting for the VM to finish booting
machine: starting vm
machine # Disk image does not exist, creating the virtualisation disk image...
machine # Formatting '/build/vm-state-machine/tmp.ypYoBRP2ah', fmt=raw size=1073741824
machine # mke2fs 1.47.4 (6-Mar-2025)
machine # Discarding device blocks:      0/26214            done
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: a1ce7195-b762-4feb-ae45-f2f66b9465f3
machine # Superblock backups stored on blocks:
machine # 	32768, 98304, 163840, 229376
machine # 
machine # Allocating group tables: 0/  done
machine # Writing inode tables: 0/  done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: 0/  done
machine # 
machine # Virtualisation disk image created.
machine # Starting virtiofs daemons...
machine # [2026-10-15T03:32:49Z WARN  virtiofsd::passthrough] Failed to open file handle for the root node: Operation not permitted (os error 1)
machine # [2026-10-15T03:32:49Z WARN  virtiofsd::passthrough] Failed to open file handle for the root node: Operation not permitted (os error 1)
machine # [2026-10-15T03:32:49Z WARN  virtiofsd::passthrough] File handles do not appear safe to use, disabling file handles altogether
machine # [2026-10-15T03:32:49Z WARN  virtiofsd::passthrough] File handles do not appear safe to use, disabling file handles altogether
machine # [2026-10-15T03:32:49Z INFO  virtiofsd] Waiting for vhost-user socket connection...
machine # [2026-10-15T03:32:49Z INFO  virtiofsd] Waiting for vhost-user socket connection...
machine # [2026-10-15T03:32:49Z WARN  virtiofsd::passthrough] Failed to open file handle for the root node: Operation not permitted (os error 1)
machine # [2026-10-15T03:32:49Z WARN  virtiofsd::passthrough] File handles do not appear safe to use, disabling file handles altogether
machine # [2026-10-15T03:32:49Z INFO  virtiofsd] Waiting for vhost-user socket connection...
machine # [2026-10-15T03:32:49Z INFO  virtiofsd] Client connected, servicing requests
machine # [2026-10-15T03:32:49Z INFO  virtiofsd] Client connected, servicing requests
machine # [2026-10-15T03:32:49Z INFO  virtiofsd] Client connected, servicing requests
machine: QEMU running (pid 45)
machine # cSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
machine # 
machine # 
machine # iPXE (http://ipxe.org) 00:02.0 CA00 PCI2.10 PnP PMM+3EFCC750+3EF2C750 CA00
machine # Press Ctrl-B to configure iPXE (PCI 00:02.0)...
machine # 
machine # 
machine # 
machine # 
machine # iPXE (http://ipxe.org) 00:05.0 CB00 PCI2.10 PnP PMM 3EFCC750 3EF2C750 CB00
machine # Press Ctrl-B to configure iPXE (PCI 00:05.0)...
machine # 
machine # 
machine # Booting from ROM...
machine # Probing EDD (edd=off to disable)... ock[    0.000000] Linux version 6.18.56 (nixbld@localhost) (gcc (GCC) 16.2.0, GNU ld (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT_DYNAMIC @1791725172
machine # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/370gdd3dn5cnc5zaxfqv9f4v2cg0k4w3-nixos-system-machine-test/init regInfo=/nix/.ro-store/vwrmlx2csyw39aq1mxaidd6qgpnz28mk-closure-info/registration console=ttyS0,115200n8 console=tty0
machine # [    0.000000] x86/split lock detection: #DB: warning on user-space bus_locks
machine # [    0.000000] BIOS-provided physical RAM map:
machine # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffd7fff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000003ffd8000-0x000000003fffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000b0000000-0x00000000bfffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000fed1c000-0x00000000fed1ffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
machine # [    0.000000] NX (Execute Disable) protection: active
machine # [    0.000000] APIC: Static calls initialized
machine # [    0.000000] SMBIOS 2.8 present.
machine # [    0.000000] DMI: QEMU Standard PC (Q35 + ICH9, 2009), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
machine # [    0.000000] DMI: Memory slots populated: 1/1
machine # [    0.000000] Hypervisor detected: KVM
machine # [    0.000000] last_pfn = 0x3ffd8 max_arch_pfn = 0x400000000
machine # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
machine # [    0.000000] kvm-clock: using sched offset of 441371782 cycles
machine # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine # [    0.000004] tsc: Detected 3686.400 MHz processor
machine # [    0.000221] last_pfn = 0x3ffd8 max_arch_pfn = 0x400000000
machine # [    0.000238] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
machine # [    0.000239] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
machine # [    0.005374] found SMP MP-table at [mem 0x000f5450-0x000f545f]
machine # [    0.005384] Using GB pages for direct mapping
machine # [    0.005458] RAMDISK: [mem 0x3e2e4000-0x3ffcffff]
machine # [    0.005463] ACPI: Early table checksum verification disabled
machine # [    0.005466] ACPI: RSDP 0x00000000000F5270 000014 (v00 BOCHS )
machine # [    0.005469] ACPI: RSDT 0x000000003FFE2422 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005474] ACPI: FACP 0x000000003FFE221A 0000F4 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005480] ACPI: DSDT 0x000000003FFE0040 0021DA (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005482] ACPI: FACS 0x000000003FFE0000 000040
machine # [    0.005484] ACPI: APIC 0x000000003FFE230E 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005485] ACPI: HPET 0x000000003FFE2386 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005487] ACPI: MCFG 0x000000003FFE23BE 00003C (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005489] ACPI: WAET 0x000000003FFE23FA 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.005490] ACPI: Reserving FACP table memory at [mem 0x3ffe221a-0x3ffe230d]
machine # [    0.005491] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe2219]
machine # [    0.005491] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
machine # [    0.005491] ACPI: Reserving APIC table memory at [mem 0x3ffe230e-0x3ffe2385]
machine # [    0.005492] ACPI: Reserving HPET table memory at [mem 0x3ffe2386-0x3ffe23bd]
machine # [    0.005492] ACPI: Reserving MCFG table memory at [mem 0x3ffe23be-0x3ffe23f9]
machine # [    0.005492] ACPI: Reserving WAET table memory at [mem 0x3ffe23fa-0x3ffe2421]
machine # [    0.005691] No NUMA configuration found
machine # [    0.005692] Faking a node at [mem 0x0000000000000000-0x000000003ffd7fff]
machine # [    0.005693] NODE_DATA(0) allocated [mem 0x3ffd2780-0x3ffd7cff]
machine # [    0.005740] Zone ranges:
machine # [    0.005741]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine # [    0.005742]   DMA32    [mem 0x0000000001000000-0x000000003ffd7fff]
machine # [    0.005742]   Normal   empty
machine # [    0.005743]   Device   empty
machine # [    0.005743] Movable zone start for each node
machine # [    0.005744] Early memory node ranges
machine # [    0.005744]   node   0: [mem 0x0000000000001000-0x000000000009efff]
machine # [    0.005745]   node   0: [mem 0x0000000000100000-0x000000003ffd7fff]
machine # [    0.005746] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffd7fff]
machine # [    0.005758] On node 0, zone DMA: 1 pages in unavailable ranges
machine # [    0.005897] On node 0, zone DMA: 97 pages in unavailable ranges
machine # [    0.015179] On node 0, zone DMA32: 40 pages in unavailable ranges
machine # [    0.015670] ACPI: PM-Timer IO Port: 0x608
machine # [    0.015683] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
machine # [    0.015707] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
machine # [    0.015710] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
machine # [    0.015711] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
machine # [    0.015712] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
machine # [    0.015713] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
machine # [    0.015714] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
machine # [    0.015717] ACPI: Using ACPI (MADT) for SMP configuration information
machine # [    0.015718] ACPI: HPET id: 0x8086a201 base: 0xfed00000
machine # [    0.015721] TSC deadline timer available
machine # [    0.015724] CPU topo: Max. logical packages:   1
machine # [    0.015724] CPU topo: Max. logical dies:       1
machine # [    0.015725] CPU topo: Max. dies per package:   1
machine # [    0.015727] CPU topo: Max. threads per core:   1
machine # [    0.015727] CPU topo: Num. cores per package:     1
machine # [    0.015728] CPU topo: Num. threads per package:   1
machine # [    0.015728] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
machine # [    0.015743] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
machine # [    0.015766] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
machine # [    0.015768] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
machine # [    0.015769] [mem 0x40000000-0xafffffff] available for PCI devices
machine # [    0.015770] Booting paravirtualized kernel on KVM
machine # [    0.015772] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
machine # [    0.019535] setup_percpu: NR_CPUS:512 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
machine # [    0.020777] percpu: Embedded 98 pages/cpu s278528 r8192 d114688 u2097152
machine # [    0.020805] kvm-guest: PV spinlocks disabled, single CPU
machine # [    0.020806] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/370gdd3dn5cnc5zaxfqv9f4v2cg0k4w3-nixos-system-machine-test/init regInfo=/nix/.ro-store/vwrmlx2csyw39aq1mxaidd6qgpnz28mk-closure-info/registration console=ttyS0,115200n8 console=tty0
machine # [    0.020883] Unknown kernel command line parameters "regInfo=/nix/.ro-store/vwrmlx2csyw39aq1mxaidd6qgpnz28mk-closure-info/registration", will be passed to user space.
machine # [    0.020892] random: crng init done
machine # [    0.020892] printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes
machine # [    0.020916] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
machine # [    0.021216] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
machine # [    0.021249] Fallback order for Node 0: 0
machine # [    0.021251] Built 1 zonelists, mobility grouping on.  Total pages: 262006
machine # [    0.021252] Policy zone: DMA32
machine # [    0.022743] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
machine # [    0.025076] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.026249] allocated 2097152 bytes of page_ext
machine # [    0.033037] ftrace: allocating 48842 entries in 192 pages
machine # [    0.033039] ftrace: allocated 192 pages with 2 groups
machine # [    0.033618] Dynamic Preempt: lazy
machine # [    0.033699] rcu: Preemptible hierarchical RCU implementation.
machine # [    0.033699] rcu: 	RCU event tracing is enabled.
machine # [    0.033700] rcu: 	RCU restricting CPUs from NR_CPUS=512 to nr_cpu_ids=1.
machine # [    0.033700] 	Trampoline variant of Tasks RCU enabled.
machine # [    0.033701] 	Rude variant of Tasks RCU enabled.
machine # [    0.033701] 	Tracing variant of Tasks RCU enabled.
machine # [    0.033702] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
machine # [    0.033702] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.033712] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.033713] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.033714] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.036508] NR_IRQS: 33024, nr_irqs: 256, preallocated irqs: 16
machine # [    0.036728] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.036732] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
machine # [    0.036838] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
machine # [    0.039667] Console: colour VGA+ 80x25
machine # [    0.039668] printk: legacy console [tty0] enabled
machine # [    0.055451] printk: legacy console [ttyS0] enabled
machine # [    0.122410] ACPI: Core revision 20250807
machine # [    0.123016] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
machine # [    0.125290] APIC: Switch to symmetric I/O mode setup
machine # [    0.126768] x2apic enabled
machine # [    0.127763] APIC: Switched APIC routing to: physical x2apic
machine # [    0.129721] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
machine # [    0.130900] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x6a464ae9873, max_idle_ns: 881590529744 ns
machine # [    0.132551] Calibrating delay loop (skipped) preset value.. 7372.80 BogoMIPS (lpj=3686400)
machine # [    0.133642] x86/cpu: User Mode Instruction Prevention (UMIP) activated
machine # [    0.134625] CET detected: Indirect Branch Tracking enabled
machine # [    0.135549] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
machine # [    0.136149] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
machine # [    0.136553] mitigations: Enabled attack vectors: user_kernel, user_user, guest_host, guest_guest, SMT mitigations: auto
machine # [    0.137549] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
machine # [    0.138549] Spectre V2 : Mitigation: Enhanced / Automatic IBRS
machine # [    0.139549] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
machine # [    0.140433] Spectre V2 : Enabling IBPB for BPF
machine # [    0.140938] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
machine # [    0.141562] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
machine # [    0.142548] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
machine # [    0.143548] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
machine # [    0.144301] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
machine # [    0.144548] x86/fpu: Supporting XSAVE feature 0x800: 'Control-flow User registers'
machine # [    0.145548] x86/fpu: Supporting XSAVE feature 0x1000: 'Control-flow Kernel registers (KVM only)'
machine # [    0.146549] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
machine # [    0.147548] x86/fpu: xstate_offset[9]:  832, xstate_sizes[9]:    8
machine # [    0.148164] x86/fpu: xstate_offset[11]:  840, xstate_sizes[11]:   16
machine # [    0.148548] x86/fpu: xstate_offset[12]:  856, xstate_sizes[12]:   24
machine # [    0.149176] x86/fpu: Enabled xstate features 0x1a07, context size is 880 bytes, using 'compacted' format.
machine # [    0.164162] Freeing SMP alternatives memory: 48K
machine # [    0.164550] pid_max: default: 32768 minimum: 301
machine # [    0.165057] LSM: initializing lsm=capability,landlock,yama,bpf,ima
machine # [    0.165604] landlock: Up and running.
machine # [    0.166017] Yama: becoming mindful.
machine # [    0.166635] LSM support for eBPF active
machine # [    0.167087] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.167556] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.169040] smpboot: CPU0: Intel(R) Core(TM) Ultra 5 225H (family: 0x6, model: 0xc5, stepping: 0x2)
machine # [    0.169717] Performance Events: unsupported CPU family 6 model 197 no PMU driver, software events only.
machine # [    0.170559] signal: max sigframe size: 3632
machine # [    0.171074] rcu: Hierarchical SRCU implementation.
machine # [    0.171550] rcu: 	Max phase no-delay instances is 400.
machine # [    0.172545] NMI watchdog: Perf NMI watchdog permanently disabled
machine # [    0.173025] smp: Bringing up secondary CPUs ...
machine # [    0.173519] smp: Brought up 1 node, 1 CPU
machine # [    0.173854] smpboot: Total of 1 processors activated (7372.80 BogoMIPS)
machine # [    0.174648] Memory: 942704K/1048024K available (18132K kernel code, 2734K rwdata, 13652K rodata, 3660K init, 3620K bss, 98116K reserved, 0K cma-reserved)
machine # [    0.175661] devtmpfs: initialized
machine # [    0.176184] x86/mm: Memory block size: 128MB
machine # [    0.176906] posixtimers hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    0.177562] futex hash table entries: 256 (16384 bytes on 1 NUMA nodes, total 16 KiB, linear).
machine # [    0.178452] pinctrl core: initialized pinctrl subsystem
machine # [    0.179172] PM: RTC time: 03:32:49, date: 2026-10-15
machine # [    0.180826] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.181542] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.182113] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.182612] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.183458] audit: initializing netlink subsys (disabled)
machine # [    0.184064] thermal_sys: Registered thermal governor 'fair_share'
machine # [    0.184065] thermal_sys: Registered thermal governor 'bang_bang'
machine # [    0.184550] audit: type=2000 audit(1792035169.848:1): state=initialized audit_enabled=0 res=1
machine # [    0.185550] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.185551] thermal_sys: Registered thermal governor 'user_space'
machine # [    0.186140] thermal_sys: Registered thermal governor 'power_allocator'
machine # [    0.186554] cpuidle: using governor menu
machine # [    0.187594] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
machine # [    0.188472] PCI: ECAM [mem 0xb0000000-0xbfffffff] (base 0xb0000000) for domain 0000 [bus 00-ff]
machine # [    0.189277] PCI: ECAM [mem 0xb0000000-0xbfffffff] reserved as E820 entry
machine # [    0.189554] PCI: Using configuration type 1 for base access
machine # [    0.190192] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
machine # [    0.194591] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    0.195346] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    0.195550] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.196281] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    0.205596] ACPI: Added _OSI(Module Device)
machine # [    0.206040] ACPI: Added _OSI(Processor Device)
machine # [    0.206504] ACPI: Added _OSI(Processor Aggregator Device)
machine # [    0.209610] ACPI: 1 ACPI AML tables successfully acquired and loaded
machine # [    0.212690] ACPI: Interpreter enabled
machine # [    0.213125] ACPI: PM: (supports S0 S3 S4 S5)
machine # [    0.213550] ACPI: Using IOAPIC for interrupt routing
machine # [    0.214141] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
machine # [    0.216549] PCI: Using E820 reservations for host bridge windows
machine # [    0.217254] ACPI: Enabled 2 GPEs in block 00 to 3F
machine # [    0.220717] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
machine # [    0.221366] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
machine # [    0.221569] acpi PNP0A08:00: _OSC: platform does not support [PCIeHotplug LTR]
machine # [    0.222307] acpi PNP0A08:00: _OSC: OS now controls [PME AER PCIeCapability]
machine # [    0.223342] PCI host bridge to bus 0000:00
machine # [    0.223551] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
machine # [    0.224265] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
machine # [    0.224549] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
machine # [    0.225302] pci_bus 0000:00: root bus resource [mem 0x40000000-0xafffffff window]
machine # [    0.225550] pci_bus 0000:00: root bus resource [mem 0xc0000000-0xfebfffff window]
machine # [    0.226307] pci_bus 0000:00: root bus resource [mem 0x100000000-0x8ffffffff window]
machine # [    0.226549] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    0.227148] pci 0000:00:00.0: [8086:29c0] type 00 class 0x060000 conventional PCI endpoint
machine # [    0.227902] pci 0000:00:01.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
machine # [    0.230489] pci 0000:00:01.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
machine # [    0.231078] pci 0000:00:01.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
machine # [    0.231570] pci 0000:00:01.0: ROM [mem 0xfebc0000-0xfebcffff pref]
machine # [    0.232312] pci 0000:00:01.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
machine # [    0.233049] pci 0000:00:02.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    0.234556] pci 0000:00:02.0: BAR 0 [io  0xc100-0xc11f]
machine # [    0.235124] pci 0000:00:02.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
machine # [    0.235567] pci 0000:00:02.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
machine # [    0.236276] pci 0000:00:02.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
machine # [    0.237537] pci 0000:00:03.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    0.239276] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
machine # [    0.239555] pci 0000:00:03.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
machine # [    0.240198] pci 0000:00:03.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
machine # [    0.241011] pci 0000:00:04.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
machine # [    0.242556] pci 0000:00:04.0: BAR 0 [io  0xc000-0xc07f]
machine # [    0.243072] pci 0000:00:04.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
machine # [    0.243568] pci 0000:00:04.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
machine # [    0.244987] pci 0000:00:05.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    0.246542] pci 0000:00:05.0: BAR 0 [io  0xc140-0xc15f]
machine # [    0.246987] pci 0000:00:05.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
machine # [    0.247568] pci 0000:00:05.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
machine # [    0.248284] pci 0000:00:05.0: ROM [mem 0xfeb80000-0xfebbffff pref]
machine # [    0.249014] pci 0000:00:06.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
machine # [    0.250381] pci 0000:00:06.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
machine # [    0.250585] pci 0000:00:06.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
machine # [    0.251776] pci 0000:00:07.0: [1af4:105a] type 00 class 0x018000 conventional PCI endpoint
machine # [    0.253800] pci 0000:00:07.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
machine # [    0.254425] pci 0000:00:07.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
machine # [    0.255554] pci 0000:00:08.0: [1af4:105a] type 00 class 0x018000 conventional PCI endpoint
machine # [    0.256927] pci 0000:00:08.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
machine # [    0.257534] pci 0000:00:08.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
machine # [    0.258489] pci 0000:00:09.0: [1af4:105a] type 00 class 0x018000 conventional PCI endpoint
machine # [    0.259911] pci 0000:00:09.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
machine # [    0.260537] pci 0000:00:09.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
machine # [    0.261544] pci 0000:00:0a.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
machine # [    0.263336] pci 0000:00:0a.0: BAR 0 [io  0xc080-0xc0bf]
machine # [    0.263555] pci 0000:00:0a.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
machine # [    0.264183] pci 0000:00:0a.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
machine # [    0.265012] pci 0000:00:0b.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    0.266409] pci 0000:00:0b.0: BAR 0 [io  0xc160-0xc17f]
machine # [    0.266554] pci 0000:00:0b.0: BAR 1 [mem 0xfebda000-0xfebdafff]
machine # [    0.267127] pci 0000:00:0b.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
machine # [    0.268117] pci 0000:00:1d.0: [8086:2934] type 00 class 0x0c0300 conventional PCI endpoint
machine # [    0.269106] pci 0000:00:1d.0: BAR 4 [io  0xc180-0xc19f]
machine # [    0.269702] pci 0000:00:1d.1: [8086:2935] type 00 class 0x0c0300 conventional PCI endpoint
machine # [    0.271017] pci 0000:00:1d.1: BAR 4 [io  0xc1a0-0xc1bf]
machine # [    0.271728] pci 0000:00:1d.2: [8086:2936] type 00 class 0x0c0300 conventional PCI endpoint
machine # [    0.273029] pci 0000:00:1d.2: BAR 4 [io  0xc1c0-0xc1df]
machine # [    0.273877] pci 0000:00:1d.7: [8086:293a] type 00 class 0x0c0320 conventional PCI endpoint
machine # [    0.274973] pci 0000:00:1d.7: BAR 0 [mem 0xfebdb000-0xfebdbfff]
machine # [    0.275735] pci 0000:00:1f.0: [8086:2918] type 00 class 0x060100 conventional PCI endpoint
machine # [    0.276835] pci 0000:00:1f.0: quirk: [io  0x0600-0x067f] claimed by ICH6 ACPI/GPIO/TCO
machine # [    0.277729] pci 0000:00:1f.2: [8086:2922] type 00 class 0x010601 conventional PCI endpoint
machine # [    0.279247] pci 0000:00:1f.2: BAR 4 [io  0xc1e0-0xc1ff]
machine # [    0.280008] pci 0000:00:1f.2: BAR 5 [mem 0xfebdc000-0xfebdcfff]
machine # [    0.280800] pci 0000:00:1f.3: [8086:2930] type 00 class 0x0c0500 conventional PCI endpoint
machine # [    0.282090] pci 0000:00:1f.3: BAR 4 [io  0x0700-0x073f]
machine # [    0.285186] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
machine # [    0.285592] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
machine # [    0.286359] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
machine # [    0.287136] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
machine # [    0.287587] ACPI: PCI: Interrupt link LNKE configured for IRQ 10
machine # [    0.288256] ACPI: PCI: Interrupt link LNKF configured for IRQ 10
machine # [    0.288596] ACPI: PCI: Interrupt link LNKG configured for IRQ 11
machine # [    0.289245] ACPI: PCI: Interrupt link LNKH configured for IRQ 11
machine # [    0.289565] ACPI: PCI: Interrupt link GSIA configured for IRQ 16
machine # [    0.290179] ACPI: PCI: Interrupt link GSIB configured for IRQ 17
machine # [    0.290552] ACPI: PCI: Interrupt link GSIC configured for IRQ 18
machine # [    0.291169] ACPI: PCI: Interrupt link GSID configured for IRQ 19
machine # [    0.291554] ACPI: PCI: Interrupt link GSIE configured for IRQ 20
machine # [    0.292160] ACPI: PCI: Interrupt link GSIF configured for IRQ 21
machine # [    0.292552] ACPI: PCI: Interrupt link GSIG configured for IRQ 22
machine # [    0.293132] ACPI: PCI: Interrupt link GSIH configured for IRQ 23
machine # [    0.294073] iommu: Default domain type: Translated
machine # [    0.294553] iommu: DMA domain TLB invalidation policy: lazy mode
machine # [    0.295388] ACPI: bus type USB registered
machine # [    0.295581] usbcore: registered new interface driver usbfs
machine # [    0.296153] usbcore: registered new interface driver hub
machine # [    0.296552] usbcore: registered new device driver usb
machine # [    0.297641] NetLabel: Initializing
machine # [    0.298073] NetLabel:  domain hash size = 128
machine # [    0.298509] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
machine # [    0.299077] NetLabel:  unlabeled traffic allowed by default
machine # [    0.299557] PCI: Using ACPI for IRQ routing
machine # [    0.338096] pci 0000:00:01.0: vgaarb: setting as boot VGA device
machine # [    0.338547] pci 0000:00:01.0: vgaarb: bridge control possible
machine # [    0.338547] pci 0000:00:01.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
machine # [    0.338550] vgaarb: loaded
machine # [    0.338998] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
machine # [    0.339539] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
machine # [    0.341589] clocksource: Switched to clocksource kvm-clock
machine # [    0.343656] VFS: Disk quotas dquot_6.6.0
machine # [    0.344173] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    0.345036] pnp: PnP ACPI init
machine # [    0.345556] ACPI: IRQ 4 override to edge(!), high(!)
machine # [    0.346294] system 00:04: [mem 0xb0000000-0xbfffffff window] has been reserved
machine # [    0.347241] pnp: PnP ACPI: found 5 devices
machine # [    0.353103] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
machine # [    0.353956] clocksource: Switched to clocksource acpi_pm
machine # [    0.354524] NET: Registered PF_INET protocol family
machine # [    0.355140] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    0.364148] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    0.365013] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    0.365793] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    0.366660] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    0.367435] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    0.368167] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
machine # [    0.368912] UDP hash table entries: 512 (order: 3, 32768 bytes, linear)
machine # [    0.369710] UDP-Lite hash table entries: 512 (order: 3, 32768 bytes, linear)
machine # [    0.370469] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    0.371136] NET: Registered PF_XDP protocol family
machine # [    0.371692] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
machine # [    0.372354] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
machine # [    0.373018] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
machine # [    0.373724] pci_bus 0000:00: resource 7 [mem 0x40000000-0xafffffff window]
machine # [    0.374451] pci_bus 0000:00: resource 8 [mem 0xc0000000-0xfebfffff window]
machine # [    0.375196] pci_bus 0000:00: resource 9 [mem 0x100000000-0x8ffffffff window]
machine # [    0.376187] ACPI: \_SB_.GSIA: Enabled at IRQ 16
machine # [    0.377307] ACPI: \_SB_.GSIB: Enabled at IRQ 17
machine # [    0.378412] ACPI: \_SB_.GSIC: Enabled at IRQ 18
machine # [    0.379379] ACPI: \_SB_.GSID: Enabled at IRQ 19
machine # [    0.380461] PCI: CLS 0 bytes, default 64
machine # [    0.380943] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x6a464ae9873, max_idle_ns: 881590529744 ns
machine # [    0.381956] Trying to unpack rootfs image as initramfs...
machine # [    0.404035] Initialise system trusted keyrings
machine # [    0.405863] workingset: timestamp_bits=40 max_order=18 bucket_order=0
machine # [    0.412736] Key type asymmetric registered
machine # [    0.416842] Asymmetric key parser 'x509' registered
machine # [    0.417384] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 248)
machine # [    0.418194] io scheduler mq-deadline registered
machine # [    0.418695] io scheduler kyber registered
machine # [    0.421117] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    0.421875] 00:03: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
machine # [    0.424199] Linux agpgart interface v0.103
machine # [    0.424638] ACPI: bus type drm_connector registered
machine # [    0.426908] usbcore: registered new interface driver usbserial_generic
machine # [    0.427588] usbserial: USB Serial support registered for generic
machine # [    0.428280] intel_pstate: CPU model not supported
machine # [    0.430849] drop_monitor: Initializing network drop monitor service
machine # [    0.431562] NET: Registered PF_INET6 protocol family
machine # [    0.434017] Segment Routing with IPv6
machine # [    0.434428] In-situ OAM (IOAM) with IPv6
machine # [    0.435025] IPI shorthand broadcast: enabled
machine # [    0.436581] sched_clock: Marking stable (345012483, 90816151)->(468131787, -32303153)
machine # [    0.442027] registered taskstats version 1
machine # [    0.442553] Loading compiled-in X.509 certificates
machine # [    0.447148] Demotion targets for Node 0: null
machine # [    0.449849] Key type .fscrypt registered
machine # [    0.450293] Key type fscrypt-provisioning registered
machine # [    0.450856] ima: No TPM chip found, activating TPM-bypass!
machine # [    0.451462] ima: Allocated hash algorithm: sha1
machine # [    0.451990] ima: No architecture policies found
machine # [    0.453835] PM:   Magic number: 14:943:512
machine # [    0.454944] RAS: Correctable Errors collector initialized.
machine # [    0.459629] clk: Disabling unused clocks
machine # [    0.461840] PM: genpd: Disabling unused power domains
machine # [    0.549523] Freeing initrd memory: 29616K
machine # [    0.560000] Freeing unused decrypted memory: 2028K
machine # [    0.561833] Freeing unused kernel image (initmem) memory: 3660K
machine # [    0.562547] Write protecting the kernel read-only data: 32768k
machine # [    0.563366] Freeing unused kernel image (text/rodata gap) memory: 296K
machine # [    0.564337] Freeing unused kernel image (rodata/data gap) memory: 684K
machine # [    0.568324] x86/mm: Checked W+X mappings: passed, no W+X pages found.
machine # [    0.568990] Run /init as init process
machine # [    0.575552] systemd[1]: Inserted module 'autofs4'
machine # [    0.588384] fuse: init (API version 7.45)
machine # [    0.593072] ACPI: \_SB_.GSIG: Enabled at IRQ 22
machine # [    0.594476] ACPI: \_SB_.GSIH: Enabled at IRQ 23
machine # [    0.599931] ACPI: \_SB_.GSIE: Enabled at IRQ 20
machine # [    0.601174] ACPI: \_SB_.GSIF: Enabled at IRQ 21
machine # [    0.604293] virtiofs virtio5: discovered new tag: nix-store
machine # [    0.605454] virtiofs virtio5: virtio_fs_setup_dax: No cache capability
machine # [    0.611650] virtiofs virtio6: discovered new tag: shared
machine # [    0.612680] virtiofs virtio6: virtio_fs_setup_dax: No cache capability
machine # [    0.614594] virtiofs virtio7: discovered new tag: xchg
machine # [    0.615723] virtiofs virtio7: virtio_fs_setup_dax: No cache capability
machine # [    0.627663] systemd[1]: Successfully made /usr/ read-only.
machine # [    0.963485] systemd[1]: systemd 261.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)
machine # [    0.970966] systemd[1]: Detected virtualization kvm.
machine # [    0.972354] systemd[1]: Detected architecture x86-64.
machine # [    0.973703] systemd[1]: Running in initrd.
machine # [    0.975279] systemd[1]: Initializing machine ID from random generator.
machine # [    0.977062] systemd[1]: Hostname set to <machine>.
machine # [    1.008578] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine # [    1.026185] systemd[1]: Queued start job for default target Initrd Default Target.
machine # [    1.029543] systemd[1]: Created slice Slice /system/modprobe.
machine # [    1.030270] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    1.031212] systemd[1]: Expecting device /dev/disk/by-label/nixos...
machine # [    1.031984] systemd[1]: Reached target Path Units.
machine # [    1.032632] systemd[1]: Reached target Slice Units.
machine # [    1.033357] systemd[1]: Reached target Swaps.
machine # [    1.033934] systemd[1]: Reached target Timer Units.
machine # [    1.034626] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    1.035469] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [    1.036340] systemd[1]: Listening on Journal Sockets.
machine # [    1.036946] systemd[1]: Listening on udev Control Socket.
machine # [    1.037639] systemd[1]: Listening on udev Kernel Socket.
machine # [    1.038269] systemd[1]: Reached target Socket Units.
machine # [    1.039247] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    1.041216] systemd[1]: Starting Load Kernel Module configfs...
machine # [    1.047219] systemd[1]: Starting Journal Service...
machine # [    1.052873] systemd[1]: Starting Load Kernel Modules...
machine # [    1.053474] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
machine # [    1.059174] systemd[1]: Starting Coldplug All udev Devices...
machine # [    1.068891] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    1.069798] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    1.074651] systemd-journald[65]: Collecting audit messages is disabled.
machine # [    1.077071] systemd[1]: Finished Load Kernel Module configfs.
machine # [    1.078980] systemd[1]: Kernel Configuration File System skipped, unmet condition check ConditionPathExists=/sys/kernel/config
machine # [    1.085335] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    1.091757] device-mapper: core: CONFIG_IMA_DISABLE_HTABLE is disabled. Duplicate IMA measurements will not be recorded in the IMA log.
machine # [    1.110133] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    1.111383] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    1.113903] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev
machine # [    1.131208] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    1.135497] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    1.139038] systemd[1]: Reached target Local File Systems.
machine # [    1.141276] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    1.057448] systemd-modules-load[66]: Inserted module 'dm_mod'
machine # [    1.058259] systemd-modules-load[66]: Inserted module 'virtio_balloon'
machine # [    1.059248] systemd-modules-load[66]: Inserted module 'virtio_gpu'
machine # [    1.151312] systemd[1]: Finished Load Kernel Modules.
machine # [    1.151928] systemd[1]: Started Journal Service.
machine # [    1.071113] systemd[1]: Starting Apply Kernel Variables...
machine # [    1.075042] systemd[1]: Starting Create System Files and Directories...
machine # [    1.082346] systemd[1]: Finished Coldplug All udev Devices.
machine # [    1.087494] systemd[1]: Finished Apply Kernel Variables.
machine # [    1.089525] systemd-udevd[71]: Using default interface naming scheme 'v261'.
machine # [    1.090187] systemd[1]: Finished Create System Files and Directories.
machine # [    1.096648] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    1.097256] systemd[1]: Reached target System Initialization.
machine # [    1.097776] systemd[1]: Reached target Basic System.
machine # [    1.274753] virtio_blk virtio2: 1/0/0 default/read/poll queues
machine # [    1.281484] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
machine # [    1.297998] serio: i8042 KBD port at 0x60,0x64 irq 1
machine # [    1.298734] serio: i8042 AUX port at 0x60,0x64 irq 12
machine # [    1.303445] virtio_blk virtio2: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    1.321740] ehci-pci 0000:00:1d.7: EHCI Host Controller
machine # [    1.322216] ehci-pci 0000:00:1d.7: new USB bus registered, assigned bus number 1
machine # [    1.323318] ehci-pci 0000:00:1d.7: irq 19, io mem 0xfebdb000
machine # [    1.328857] ehci-pci 0000:00:1d.7: USB 2.0 started, EHCI 1.00
machine # [    1.329465] usb usb1: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.18
machine # [    1.330508] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    1.331272] usb usb1: Product: EHCI Host Controller
machine # [    1.331943] usb usb1: Manufacturer: Linux 6.18.56 ehci_hcd
machine # [    1.332490] usb usb1: SerialNumber: 0000:00:1d.7
machine # [    1.334210] hub 1-0:1.0: USB hub found
machine # [    1.335161] hub 1-0:1.0: 6 ports detected
machine # [    1.336841] uhci_hcd 0000:00:1d.0: UHCI Host Controller
machine # [    1.337319] uhci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 2
machine # [    1.346094] uhci_hcd 0000:00:1d.0: detected 2 ports
machine # [    1.346567] uhci_hcd 0000:00:1d.0: irq 16, io port 0x0000c180
machine # [    1.356527] usb usb2: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18
machine # [    1.269074] (udev-worker)[87]: Network interface NamePolicy= disabled on kernel command line.
machine # [    1.360843] usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    1.361499] usb usb2: Product: UHCI Host Controller
machine # [    1.273152] (udev-worker)[90]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    1.276231] systemd[1]: Starting Virtual Console Setup...
machine # [    1.278508] (udev-worker)[90]: Network interface NamePolicy= disabled on kernel command line.
machine # [    1.373030] SCSI subsystem initialized
machine # [    1.294578] systemd-vconsole-setup[96]: Configuration of first virtual console was skipped, ignoring remaining ones.
machine # [    1.386625] usb usb2: Manufacturer: Linux 6.18.56 uhci_hcd
machine # [    1.387177] usb usb2: SerialNumber: 0000:00:1d.0
machine # [    1.297917] systemd[1]: Finished Virtual Console Setup.
machine # [    1.397399] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
machine # [    1.398373] hub 2-0:1.0: USB hub found
machine # [    1.399913] hub 2-0:1.0: 2 ports detected
machine # [    1.316955] systemd[1]: Found device /dev/disk/by-label/nixos.
machine # [    1.317804] systemd[1]: Reached target Initrd Root Device.
machine # [    1.318585] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...
machine # [    1.412187] uhci_hcd 0000:00:1d.1: UHCI Host Controller
machine # [    1.412682] uhci_hcd 0000:00:1d.1: new USB bus registered, assigned bus number 3
machine # [    1.416204] uhci_hcd 0000:00:1d.1: detected 2 ports
machine # [    1.416750] uhci_hcd 0000:00:1d.1: irq 17, io port 0x0000c1a0
machine # [    1.417870] usb usb3: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18
machine # [    1.418532] usb usb3: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    1.424944] usb usb3: Product: UHCI Host Controller
machine # [    1.425497] usb usb3: Manufacturer: Linux 6.18.56 uhci_hcd
machine # [    1.426232] usb usb3: SerialNumber: 0000:00:1d.1
machine # [    1.428111] hub 3-0:1.0: USB hub found
machine # [    1.428587] hub 3-0:1.0: 2 ports detected
machine # [    1.430548] uhci_hcd 0000:00:1d.2: UHCI Host Controller
machine # [    1.432937] uhci_hcd 0000:00:1d.2: new USB bus registered, assigned bus number 4
machine # [    1.433595] uhci_hcd 0000:00:1d.2: detected 2 ports
machine # [    1.436046] uhci_hcd 0000:00:1d.2: irq 18, io port 0x0000c1c0
machine # [    1.438732] usb usb4: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18
machine # [    1.354567] systemd-fsck[103]: nixos: clean, 12/65536 files, 13019/262144 blocks
machine # [    1.446084] usb usb4: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    1.446698] usb usb4: Product: UHCI Host Controller
machine # [    1.449471] usb usb4: Manufacturer: Linux 6.18.56 uhci_hcd
machine # [    1.451013] usb usb4: SerialNumber: 0000:00:1d.2
machine # [    1.361928] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.
machine # [    1.454280] hub 4-0:1.0: USB hub found
machine # [    1.456365] hub 4-0:1.0: 2 ports detected
machine # [    1.472322] ahci 0000:00:1f.2: AHCI vers 0001.0000, 32 command slots, 1.5 Gbps, SATA mode
machine # [    1.472962] ahci 0000:00:1f.2: 6/6 ports implemented (port mask 0x3f)
machine # [    1.473475] ahci 0000:00:1f.2: flags: 64bit ncq only
machine # [    1.477888] scsi host0: ahci
machine # [    1.478761] scsi host1: ahci
machine # [    1.479882] scsi host2: ahci
machine # [    1.481025] scsi host3: ahci
machine # [    1.482016] scsi host4: ahci
machine # [    1.482980] scsi host5: ahci
machine # [    1.483340] ata1: SATA max UDMA/133 abar m4096@0xfebdc000 port 0xfebdc100 irq 47 lpm-pol 1
machine # [    1.484628] ata2: SATA max UDMA/133 abar m4096@0xfebdc000 port 0xfebdc180 irq 47 lpm-pol 1
machine # [    1.485451] ata3: SATA max UDMA/133 abar m4096@0xfebdc000 port 0xfebdc200 irq 47 lpm-pol 1
machine # [    1.486199] ata4: SATA max UDMA/133 abar m4096@0xfebdc000 port 0xfebdc280 irq 47 lpm-pol 1
machine # [    1.486971] ata5: SATA max UDMA/133 abar m4096@0xfebdc000 port 0xfebdc300 irq 47 lpm-pol 1
machine # [    1.487770] ata6: SATA max UDMA/133 abar m4096@0xfebdc000 port 0xfebdc380 irq 47 lpm-pol 1
machine # [    1.575956] usb 1-1: new high-speed USB device number 2 using ehci-pci
machine # [    1.706565] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
machine # [    1.708259] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
machine # [    1.710422] usb 1-1: Product: QEMU USB Tablet
machine # [    1.711615] usb 1-1: Manufacturer: QEMU
machine # [    1.712558] usb 1-1: SerialNumber: 28754-0000:00:1d.7-1
machine # [    1.732074] hid: raw HID events driver (C) Jiri Kosina
machine # [    1.800955] ata5: SATA link down (SStatus 0 SControl 300)
machine # [    1.802407] ata6: SATA link down (SStatus 0 SControl 300)
machine # [    1.804287] ata1: SATA link down (SStatus 0 SControl 300)
machine # [    1.805763] ata2: SATA link down (SStatus 0 SControl 300)
machine # [    1.807382] ata4: SATA link down (SStatus 0 SControl 300)
machine # [    1.809053] ata3: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
machine # [    1.810380] ata3.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
machine # [    1.811852] ata3.00: applying bridge limits
machine # [    1.812800] ata3.00: configured for UDMA/100
machine # [    1.814365] scsi 2:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
machine # [    1.842079] usbcore: registered new interface driver usbhid
machine # [    1.842519] usbhid: USB HID core driver
machine # [    1.845062] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:1d.7/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
machine # [    1.845973] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:1d.7-1/input0
machine # [    1.847326] sr 2:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
machine # [    1.856941] cdrom: Uniform CD-ROM driver Revision: 3.20
machine # [    1.976481] systemd[1]: Mounting /sysroot...
machine # [    2.133098] EXT4-fs (vda): mounted filesystem a1ce7195-b762-4feb-ae45-f2f66b9465f3 r/w with ordered data mode. Quota mode: none.
machine # [    2.044106] systemd[1]: Mounted /sysroot.
machine # [    2.044844] systemd[1]: Reached target Initrd Root File System.
machine # [    2.046042] systemd[1]: Starting Mountpoints Configured in the Real Root...
machine # [    2.052738] systemd-sysroot-fstab-check[139]: /sysroot should be mounted in the initrd, will request daemon-reload.
machine # [    2.055054] systemd[1]: Reload requested from client PID 139 ('systemd-sysroot') (unit initrd-parse-etc.service)...
machine # [    2.055932] systemd[1]: Reloading...
machine # [    2.084022] systemd[1]: Reloading finished in 29 ms.
machine # [    2.089632] systemd-sysroot-fstab-check[139]: Requesting initrd-fs.target/start/replace...
machine # [    2.090992] systemd-sysroot-fstab-check[139]: Requesting swap.target/start/replace...
machine # [    2.092476] systemd[1]: initrd-parse-etc.service: Deactivated successfully.
machine # [    2.093309] systemd[1]: Finished Mountpoints Configured in the Real Root.
machine # [    2.093898] systemd[1]: initrd-parse-etc.service: Triggering OnSuccess= dependencies.
machine # [    2.978150] systemd[1]: Mounting /sysroot/nix/.ro-store...
machine # [    2.982155] systemd[1]: Mounting /sysroot/nix/.rw-store...
machine # [    2.987096] systemd[1]: Mounting /sysroot/run...
machine # [    2.994088] systemd[1]: Mounting /sysroot/tmp/shared...
machine # [    2.998472] systemd[1]: Mounting /sysroot/tmp/xchg...
machine # [    3.013391] systemd[1]: Mounted /sysroot/nix/.rw-store.
machine # [    3.015102] systemd[1]: Starting rw-sysroot-nix-store.service...
machine # [    3.018049] systemd[1]: Mounted /sysroot/nix/.ro-store.
machine # [    3.018569] systemd[1]: Mounted /sysroot/run.
machine # [    3.020734] systemd[1]: Mounted /sysroot/tmp/shared.
machine # [    3.021307] systemd[1]: Mounted /sysroot/tmp/xchg.
machine # [    3.025180] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
machine # [    3.025994] systemd[1]: Finished rw-sysroot-nix-store.service.
machine # [    3.027441] systemd[1]: Mounting /sysroot/nix/store...
machine # [    3.041481] systemd[1]: Mounted /sysroot/nix/store.
machine # [    3.041903] systemd[1]: Reached target Initrd File Systems.
machine # [    3.043056] systemd[1]: Starting Find NixOS closure...
machine # [    3.045164] systemd[1]: Starting Create Volatile Files and Directories in the Real Root...
machine # [    3.053944] systemd[1]: Finished Create Volatile Files and Directories in the Real Root.
machine # [    3.057292] systemd[1]: Finished Find NixOS closure.
machine # [    3.057961] systemd[1]: Reached target Initrd Default Target.
machine # [    3.059107] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
machine # [    3.068126] systemd[1]: Stopped target Initrd Default Target.
machine # [    3.068642] systemd[1]: Stopped target Basic System.
machine # [    3.069079] systemd[1]: Stopped target Initrd Root Device.
machine # [    3.069701] systemd[1]: Stopped target Path Units.
machine # [    3.071080] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
machine # [    3.071690] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
machine # [    3.072354] systemd[1]: Stopped target Slice Units.
machine # [    3.072790] systemd[1]: Stopped target Socket Units.
machine # [    3.073308] systemd[1]: Stopped target System Initialization.
machine # [    3.073789] systemd[1]: Stopped target Swaps.
machine # [    3.074158] systemd[1]: Stopped target Timer Units.
machine # [    3.074595] systemd[1]: dbus.socket: Deactivated successfully.
machine # [    3.075095] systemd[1]: Closed D-Bus System Message Bus Socket.
machine # [    3.075894] systemd[1]: initrd-find-nixos-closure.service: Deactivated successfully.
machine # [    3.076524] systemd[1]: Stopped Find NixOS closure.
machine # [    3.078167] systemd[1]: Starting rw-sysroot-nix-store.service...
machine # [    3.078781] systemd[1]: systemd-sysctl.service: Deactivated successfully.
machine # [    3.079584] systemd[1]: Stopped Apply Kernel Variables.
machine # [    3.080416] systemd[1]: systemd-modules-load.service: Deactivated successfully.
machine # [    3.081371] systemd[1]: Stopped Load Kernel Modules.
machine # [    3.081970] systemd[1]: systemd-tmpfiles-setup-sysroot.service: Deactivated successfully.
machine # [    3.083060] systemd[1]: Stopped Create Volatile Files and Directories in the Real Root.
machine # [    3.083962] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.
machine # [    3.085037] systemd[1]: Stopped Create System Files and Directories.
machine # [    3.085562] systemd[1]: Stopped target Local File Systems.
machine # [    3.086308] systemd[1]: Stopped target Preparation for Local File Systems.
machine # [    3.087094] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.
machine # [    3.087795] systemd[1]: Stopped Coldplug All udev Devices.
machine # [    3.090779] systemd[1]: Stopping Rule-based Manager for Device Events and Files...
machine # [    3.091557] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    3.092382] systemd[1]: Stopped Virtual Console Setup.
machine # [    3.094838] systemd[1]: initrd-cleanup.service: Deactivated successfully.
machine # [    3.096374] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.
machine # [    3.097501] systemd[1]: systemd-udevd.service: Deactivated successfully.
machine # [    3.098277] systemd[1]: Stopped Rule-based Manager for Device Events and Files.
machine # [    3.099106] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
machine # [    3.099914] systemd[1]: Finished rw-sysroot-nix-store.service.
machine # [    3.101430] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.
machine # [    3.101973] systemd[1]: Closed udev Control Socket.
machine # [    3.102636] systemd[1]: Starting Cleanup udev Database...
machine # [    3.103400] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.
machine # [    3.103950] systemd[1]: Stopped Create Static Device Nodes in /dev.
machine # [    3.104522] systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.
machine # [    3.106105] systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.
machine # [    3.106676] systemd[1]: kmod-static-nodes.service: Deactivated successfully.
machine # [    3.107375] systemd[1]: Stopped Create List of Static Device Nodes.
machine # [    3.114307] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.
machine # [    3.115726] systemd[1]: Finished Cleanup udev Database.
machine # [    3.116351] systemd[1]: Reached target Switch Root.
machine # [    3.116859] systemd[1]: Starting NixOS Activation...
machine # [    3.178335] initrd-nixos-activation-start[187]: booting system configuration /nix/store/370gdd3dn5cnc5zaxfqv9f4v2cg0k4w3-nixos-system-machine-test
machine # [    3.199693] initrd-nixos-activation-start[187]: running activation script...
machine # [    3.340407] initrd-nixos-activation-start[210]: setting up /etc...
machine # [    3.415256] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
machine # [    3.416652] systemd[1]: Finished NixOS Activation.
machine # [    3.417308] systemd[1]: Starting Switch Root...
machine # [    3.425346] systemd[1]: Switching root.
machine # [    3.640136] systemd-journald[65]: Received SIGTERM from PID 1 (systemd).
machine # [    3.743034] NET: Registered PF_VSOCK protocol family
machine # [    4.106011] systemd[1]: systemd 261.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)
machine # [    4.111528] systemd[1]: Detected virtualization kvm.
machine # [    4.112602] systemd[1]: Detected architecture x86-64.
machine # [    4.113709] systemd[1]: Detected first boot.
machine # [    4.117963] systemd[1]: Initializing machine ID from random generator.
machine # [    4.173895] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine # [    4.225803] systemd[1]: Applying preset policy.
machine # [    4.356010] systemd[1]: Populated /etc with preset unit settings.
machine # [    4.466358] systemd[1]: initrd-switch-root.service: Deactivated successfully.
machine # [    4.467095] systemd[1]: Stopped initrd-switch-root.service.
machine # [    4.468190] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
machine # [    4.469230] systemd[1]: Created slice Slice /system/getty.
machine # [    4.469992] systemd[1]: Created slice User and Session Slice.
machine # [    4.470574] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    4.471632] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    4.472595] systemd[1]: Expecting device /dev/hvc0...
machine # [    4.473071] systemd[1]: Expecting device /dev/ttyS0...
machine # [    4.473661] systemd[1]: Reached target Local Encrypted Volumes.
machine # [    4.474430] systemd[1]: Stopped target initrd-fs.target.
machine # [    4.474932] systemd[1]: Stopped target initrd-root-fs.target.
machine # [    4.475724] systemd[1]: Stopped target initrd-switch-root.target.
machine # [    4.476503] systemd[1]: Reached target Virtual Machines and Containers.
machine # [    4.477003] systemd[1]: Reached target Path Units.
machine # [    4.477845] systemd[1]: Reached target Remote File Systems.
machine # [    4.478636] systemd[1]: Reached target Slice Units.
machine # [    4.479538] systemd[1]: Reached target Swaps.
machine # [    4.480796] systemd[1]: Listening on Query the User Interactively for a Password.
machine # [    4.482542] systemd[1]: Listening on Process Core Dump Socket.
machine # [    4.483685] systemd[1]: Listening on Credential Encryption/Decryption.
machine # [    4.485073] systemd[1]: Listening on Factory Reset Management.
machine # [    4.485608] systemd[1]: Listening on Hostname Service Socket.
machine # [    4.487183] systemd[1]: Starting Journal Log Access Socket...
machine # [    4.488055] systemd[1]: Listening on Journal Audit Socket.
machine # [    4.489520] systemd[1]: Listening on Console Output Muting Service Socket.
machine # [    4.490618] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [    4.491398] systemd[1]: TPM PCR Measurements skipped, unmet condition check ConditionSecurity=measured-os
machine # [    4.492322] systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki
machine # [    4.498399] systemd[1]: Listening on Disk Repartitioning Service Socket.
machine # [    4.499060] systemd[1]: Listening on udev Control Socket.
machine # [    4.499616] systemd[1]: Listening on udev Varlink Socket.
machine # [    4.501298] systemd[1]: Mounting Huge Pages File System...
machine # [    4.502873] systemd[1]: Mounting POSIX Message Queue File System...
machine # [    4.506930] systemd[1]: Mounting Kernel Debug File System...
machine # [    4.510709] systemd[1]: Mounting Kernel Trace File System...
machine # [    4.514664] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    4.521448] systemd[1]: Starting Load Kernel Module configfs...
machine # [    4.522269] systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm
machine # [    4.523782] systemd[1]: Load Kernel Module efi_pstore skipped, unmet condition check ConditionKernelModuleLoaded=!efi_pstore
machine # [    4.526025] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse
machine # [    4.531633] systemd[1]: Mounting FUSE Control File System...
machine # [    4.532988] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
machine # [    4.544756] systemd[1]: Starting Journal Service...
machine # [    4.550334] systemd[1]: Starting Load Kernel Modules...
machine # [    4.554474] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [    4.559469] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [    4.564147] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
machine # [    4.572016] systemd[1]: Starting Coldplug All udev Devices...
machine # [    4.576214] systemd[1]: Listening on Journal Log Access Socket.
machine # [    4.577553] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    4.578940] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    4.583082] systemd[1]: Finished Load Kernel Module configfs.
machine # [    4.586119] systemd[1]: Mounted Huge Pages File System.
machine # [    4.588362] systemd-journald[280]: Collecting audit messages is enabled.
machine # [    4.590524] systemd[1]: Mounted POSIX Message Queue File System.
machine # [    4.594056] systemd[1]: Mounted Kernel Debug File System.
machine # [    4.594639] systemd[1]: Mounted Kernel Trace File System.
machine # [    4.604163] systemd[1]: Mounting Kernel Configuration File System...
machine # [    4.514934] systemd[1]: Queued start job for default target Multi-User System.
machine # [    4.517987] systemd[1]: systemd-journald.service: Deactivated successfully.
machine # [    4.609493] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    4.612033] systemd[1]: Started Journal Service.
machine # [    4.626227] loop: module loaded
machine # [    4.535931] systemd-modules-load[281]: Inserted module 'loop'
machine # [    4.541521] systemd[1]: Finished Load Kernel Modules.
machine # [    4.633996] EXT4-fs (vda): re-mounted a1ce7195-b762-4feb-ae45-f2f66b9465f3.
machine # [    4.547051] systemd[1]: Starting Firewall...
machine # [    4.551385] systemd[1]: Starting Apply Kernel Variables...
machine # [    4.554134] systemd-oomd[282]: No swap; memory pressure usage will be degraded
machine # [    4.559099] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [    4.559803] systemd[1]: Listening on Disk Image Download Service Socket.
machine # [    4.565062] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [    4.565862] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore
machine # [    4.576152] systemd[1]: Starting Load/Save OS Random Seed...
machine # [    4.576698] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
machine # [    4.577495] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [    4.585049] systemd[1]: Mounted FUSE Control File System.
machine # [    4.711987] systemd-journald[280]: Received client request to flush runtime journal.
machine # [    4.676947] systemd[1]: Mounted Kernel Configuration File System.
machine # [    4.677837] systemd[1]: Finished Coldplug All udev Devices.
machine # [    4.678908] systemd[1]: Finished Load/Save OS Random Seed.
machine # [    4.679549] systemd[1]: Reached target First Boot Complete.
machine # [    4.680380] systemd[1]: Finished Apply Kernel Variables.
machine # [    4.680844] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [    4.683532] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    4.685363] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    4.714774] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    4.715596] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    4.717139] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    4.741158] systemd-udevd[320]: Using default interface naming scheme 'v261'.
machine # [    4.783083] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    4.831378] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse
machine # [    4.865029] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.
machine # [    4.888176] systemd[1]: Condition check resulted in /dev/ttyS0 being skipped.
machine # [    4.912617] (udev-worker)[343]: Network interface NamePolicy= disabled on kernel command line.
machine # [    4.914123] (udev-worker)[344]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    4.915858] (udev-worker)[344]: Network interface NamePolicy= disabled on kernel command line.
machine # [    4.957977] systemd[1]: Condition check resulted in Virtio network device being skipped.
machine # [    4.958660] systemd[1]: Load Kernel Module efi_pstore skipped, unmet condition check ConditionKernelModuleLoaded=!efi_pstore
machine # [    4.959505] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
machine # [    4.960764] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore
machine # [    4.961865] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
machine # [    4.962634] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
machine # [    5.090868] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
machine # [    5.094228] bochs-drm 0000:00:01.0: vgaarb: deactivate vga console
machine # [    5.103754] mousedev: PS/2 mouse device common for all mice
machine # [    5.103960] ACPI: button: Power Button [PWRF]
machine # [    5.126949] rtc_cmos PNP0B00:00: RTC can wake from S4
machine # [    5.130846] Console: switching to colour dummy device 80x25
machine # [    5.138293] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:06.0/virtio4/input/input4
machine # [    5.138419] rtc_cmos PNP0B00:00: registered as rtc0
machine # [    5.138475] rtc_cmos PNP0B00:00: setting system clock to 2026-10-15T03:32:54 UTC (1792035174)
machine # [    5.138533] rtc_cmos PNP0B00:00: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
machine # [    5.138881] systemd-journald[280]: Time jumped backwards, rotating.
machine # [    5.147732] lpc_ich 0000:00:1f.0: I/O space for GPIO uninitialized
machine # [    5.159185] parport_pc 00:02: reported by Plug and Play ACPI
machine # [    5.159237] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine # [    5.185230] [drm] Found bochs VGA, ID 0xb0c5.
machine # [    5.185232] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine # [    5.195637] bochs-drm 0000:00:01.0: [drm] Registered 1 planes with drm panic
machine # [    5.196197] [drm] Initialized bochs-drm 1.0.0 for 0000:00:01.0 on minor 0
machine # [    5.214144] i801_smbus 0000:00:1f.3: SMBus using PCI interrupt
machine # [    5.214541] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
machine # [    5.182158] systemd[1]: Starting Virtual Console Setup...
machine # [    5.202317] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    5.205293] systemd[1]: Stopped Virtual Console Setup.
machine # [    5.211869] systemd[1]: Starting Virtual Console Setup...
machine # [    5.253894] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
machine # [    5.254082] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
machine # [    5.315749] Console: switching to colour frame buffer device 160x50
machine # [    5.317359] RAPL PMU: API unit is 2^-32 Joules, 0 fixed counters, 10737418240 ms ovfl timer
machine # [    5.330667] ppdev: user-space parallel port driver
machine # [    5.343756] iTCO_wdt iTCO_wdt.1.auto: Found a ICH9 TCO device (Version=2, TCOBASE=0x0660)
machine # [    5.352344] iTCO_wdt iTCO_wdt.1.auto: initialized. heartbeat=30 sec (nowayout=0)
machine # [    5.358374] bochs-drm 0000:00:01.0: [drm] fb0: bochs-drmdrmfb frame buffer device
machine # [    5.271460] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    5.273189] systemd[1]: Stopped Virtual Console Setup.
machine # [    5.276174] systemd[1]: Starting Virtual Console Setup...
machine # [    5.376879] systemd[1]: Mounting /run/wrappers...
machine # [    5.479075] intel_rapl_msr: PL4 support detected.
machine # [    5.392101] systemd[1]: Finished Firewall.
machine # [    5.396472] systemd[1]: Mounted /run/wrappers.
machine # [    5.396872] systemd[1]: Reached target Local File Systems.
machine # [    5.398783] systemd[1]: Listening on Boot Loader Control Service Socket.
machine # [    5.399688] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [    5.401067] systemd[1]: Update Boot Loader Random Seed skipped, no trigger condition checks were met.
machine # [    5.402254] systemd[1]: Starting Save Transient machine-id to Disk...
machine # [    5.404506] systemd[1]: Starting Create System Files and Directories...
machine # [    5.441375] systemd[1]: Finished Create System Files and Directories.
machine # [    5.445302] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    5.449879] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [    5.470202] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [    5.474731] systemd[1]: Finished Save Transient machine-id to Disk.
machine # [    5.485870] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [    5.500567] systemd[1]: Finished Rebuild Journal Catalog.
machine # [    5.503209] systemd[1]: Starting Update is Completed...
machine # [    5.534248] systemd[1]: Finished Update is Completed.
machine # [    5.569556] systemd-vconsole-setup[428]: Configuration of first virtual console was skipped, ignoring remaining ones.
machine # [    5.572065] systemd[1]: Finished Virtual Console Setup.
machine # [    5.601545] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [    5.602920] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [    5.603806] systemd[1]: Reached target System Initialization.
machine # [    5.604639] systemd[1]: Started Discard unused filesystem blocks once a week.
machine # [    5.605531] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [    5.607107] systemd[1]: Reached target Timer Units.
machine # [    5.607638] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    5.608359] systemd[1]: Listening on Virtual Machine and Container Registration Service Socket.
machine # [    5.609244] systemd[1]: Reached target Socket Units.
machine # [    5.609754] systemd[1]: Reached target Basic System.
machine # [    5.610859] systemd[1]: Started backdoor.service.
machine # [    5.613140] systemd[1]: Started djbdns dnscache server.
machine # [    5.617846] systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [    5.622624] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    5.629090] systemd[1]: Starting Post-Boot Actions...
machine # [    5.635723] systemd[1]: Started Reset console on configuration changes.
machine # [    5.639484] systemd[1]: Starting resolvconf update...
machine # [    5.646504] envuidgid[510]: starting
machine # [    5.649833] systemd[1]: Starting D-Bus System Message Bus...
machine # connecting to host...
machine # [    5.679427] systemd[1]: Finished Post-Boot Actions.
machine # [    5.696406] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    5.698684] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    5.699498] nsncd[512]: Oct 15 03:32:55.148 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [    5.700917] systemd[1]: Reached target User and Group Name Lookups.
machine # [    5.703872] systemd[1]: Starting User Login Management...
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 6.29 seconds)
machine: (finished: waiting for the VM to finish booting, in 6.58 seconds)
machine # [    5.746187] systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [    5.780162] systemd-logind[536]: New seat seat0.
machine # [    5.783090] systemd-logind[536]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [    5.783931] systemd-logind[536]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    5.785108] systemd-logind[536]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [    5.787045] systemd[1]: Started User Login Management.
machine # [    5.789919] systemd[1]: Starting linger-users.service...
machine # [    5.794341] dbus-broker-launch[517]: Looking up NSS user entry for 'systemd-timesync'...
machine # [    5.809263] dbus-broker-launch[517]: NSS returned no entry for 'systemd-timesync'
machine # [    5.809822] dbus-broker-launch[517]: Invalid user-name in /nix/store/2dyjpg39i0rijnd3z53kpgdzvmf4k4az-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
machine # [    5.835334] systemd[1]: Started D-Bus System Message Bus.
machine # [    5.835875] systemd[1]: linger-users.service: Deactivated successfully.
machine # [    5.836750] systemd[1]: Finished linger-users.service.
machine # [    5.840651] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    5.841331] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    5.841858] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    5.842435] systemd[1]: Stopping User and Group Name Lookups...
machine # [    5.842933] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    5.844965] systemd[1]: nscd.service: Deactivated successfully.
machine # [    5.846151] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    5.855926] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    5.857922] dbus-broker-launch[517]: Ready
machine # [    5.877824] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    5.878631] nsncd[597]: Oct 15 03:32:55.330 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [    5.880674] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    5.881558] systemd[1]: Reached target User and Group Name Lookups.
machine # [    5.888929] systemd[1]: Finished resolvconf update.
machine # [    5.889955] systemd[1]: Reached target Preparation for Network.
machine # [    5.891886] systemd[1]: Starting DHCP Client...
machine # [    5.894721] systemd[1]: Starting Address configuration of eth1...
machine # [    5.898258] systemd[1]: Starting Extra networking commands....
machine # [    5.952810] network-addresses-eth1-start[621]: adding address 192.168.1.1/24... done
machine # [    5.968469] network-addresses-eth1-start[621]: adding address 2001:db8:1::1/64... done
machine # [    5.974963] dhcpcd[628]: dhcpcd-10.3.2 starting
machine # [    5.978903] systemd[1]: Finished Address configuration of eth1.
machine # [    5.982259] dhcpcd[666]: dev: loaded udev
machine # [    6.082705] 8021q: 802.1Q VLAN Support v1.8
machine # [    6.083107] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [    6.003153] systemd[1]: Finished Extra networking commands..
machine # [    6.034313] systemd[1]: Reached target Network.
machine # [    6.034767] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    6.047146] systemd[1]: Starting Permit User Sessions...
machine # [    6.050058] systemd[1]: Starting djbdns tinydns server...
machine # [    6.141433] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [    6.067898] systemd[1]: Finished Permit User Sessions.
machine # [    6.161660] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [    6.162071] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [    6.071883] systemd[1]: Started Getty on tty1.
machine # [    6.073461] systemd[1]: Reached target Login Prompts.
machine # [    6.164842] faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2
machine # [    6.165339] cfg80211: failed to load regulatory.db
machine # [    6.193083] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [    6.103363] dhcpcd[666]: eth0: waiting for carrier
machine # [    6.104211] dhcpcd[666]: eth0: carrier acquired
machine # [    6.107652] dhcpcd[666]: DUID 00:01:00:01:32:63:05:e7:52:54:00:12:34:56
machine # [    6.108368] dhcpcd[666]: eth0: IAID 00:12:34:56
machine # [    6.108941] dhcpcd[666]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [    6.200206] systemd[1]: Started djbdns tinydns server.
machine # [    6.223278] run[710]: starting tinydns
machine: (finished: waiting for unit tinydns.service, in 7.74 seconds)
machine: waiting for unit dnscache.service
machine: (finished: waiting for unit dnscache.service, in 0.01 seconds)
machine: waiting for success: DNSCACHEIP=127.0.0.1 dnsqr a www.example.com | grep -F 1.2.3.4
machine # [    6.911363] envuidgid[510]: query 1 7f000001:3b71:5b7a 1 www.example.com.
machine # [    6.911875] envuidgid[510]: tx 0 1 www.example.com. example.com. 7f000002
machine # [    6.912394] envuidgid[510]: rr 7f000002 259200 1 ns.example.com. 7f000002
machine # [    6.912923] envuidgid[510]: rr 7f000002 300 1 www.example.com. 01020304
machine # [    6.913428] envuidgid[510]: rr 7f000002 259200 ns example.com. ns.example.com.
machine # [    6.913945] envuidgid[510]: stats 1 136 1 0
machine # [    6.914299] envuidgid[510]: sent 1 49
machine # [    6.914642] run[710]: 7f000001:c192:1358 + 0001 www.example.com
machine: (finished: waiting for success: DNSCACHEIP=127.0.0.1 dnsqr a www.example.com | grep -F 1.2.3.4, in 0.02 seconds)
(finished: run the VM test script, in 7.77 seconds)
test script finished in 7.80s
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
machine # [2026-10-15T03:32:56Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-15T03:32:56Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-15T03:32:56Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.01 seconds)

```
