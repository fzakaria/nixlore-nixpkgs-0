From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sun, 18 Jan 2026 12:20:58 +0000
Message-ID: <480468.c3765234010@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#issuecomment-3765234010
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, and I have consistent successes on both x86\_64 and Aarch64. Bizarre.

How are you actually running the test? I’m running it from the root of a checkout of my `fix-mediawiki-sqlite` branch, running `nix-build . -A nixosTests.mediawiki.sqlite`.

My logs:

x86_64
```
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, sg
start all VMs
machine: starting vm
mke2fs 1.47.3 (8-Jul-2025)
qemu-system-x86_64: Could not access KVM kernel module: No such file or directoy
qemu-system-x86_64: failed to initialize kvm: No such file or directory
qemu-system-x86_64: falling back to tcg
machine # Disk image does not exist, creating the virtualisation disk image...
machine # Formatting '/build/vm-state-machine/tmp.TSIQImKXlV', fmt=raw size=1074
machine # Discarding device blocks: done
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: 3b8381fc-bfde-450b-9264-fd8fc86e550a
machine # Superblock backups stored on blocks:
machine # 	32768, 98304, 163840, 229376
machine #
machine # Allocating group tables: done
machine: QEMU running (pid 9)
machine # Writing inode tables: done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: done
(finished: start all VMs, in 0.21 seconds)
machine #
machine: waiting for unit phpfpm-mediawiki.service
machine # Virtualisation disk image created.
machine: waiting for the VM to finish booting
machine #
SeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
machine #
machine #
machine # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1950+3EF319500
machine # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
machine #
machine #
machine #
machine #
machine # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1950 3EF319500
machine # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
machine #
machine #
machine # Booting from ROM...
machine # Probing EDD (edd=off to disable)... o
k[    0.000000] Linux version 6.12.65 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU6
machine # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.0
machine # [    0.000000] BIOS-provided physical RAM map:
machine # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff]e
machine # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff]d
machine # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff]d
machine # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff]e
machine # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff]d
machine # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff]d
machine # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff]d
machine # [    0.000000] NX (Execute Disable) protection: active
machine # [    0.000000] APIC: Static calls initialized
machine # [    0.000000] SMBIOS 2.8 present.
machine # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-4
machine # [    0.000000] DMI: Memory slots populated: 1/1
machine # [    0.000000] tsc: Fast TSC calibration using PIT
machine # [    0.000000] tsc: Detected 2294.484 MHz processor
machine # [    0.028159] last_pfn = 0x3ffdb max_arch_pfn = 0x10000000000
machine # [    0.029397] MTRR map: 4 entries (3 fixed + 1 variable; max 19), bus
machine # [    0.029718] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  T
machine # [    0.071340] found SMP MP-table at [mem 0x000f5470-0x000f547f]
machine # [    0.075763] Using GB pages for direct mapping
machine # [    0.083106] RAMDISK: [mem 0x3f3be000-0x3ffcffff]
machine # [    0.083986] ACPI: Early table checksum verification disabled
machine # [    0.084776] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
machine # [    0.085337] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC )
machine # [    0.086560] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC )
machine # [    0.087761] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC )
machine # [    0.087920] ACPI: FACS 0x000000003FFE0000 000040
machine # [    0.088062] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC )
machine # [    0.088130] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC )
machine # [    0.088202] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC )
machine # [    0.088391] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0]
machine # [    0.088445] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0]
machine # [    0.088461] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0]
machine # [    0.088475] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0]
machine # [    0.088487] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0]
machine # [    0.088499] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0]
machine # [    0.096199] No NUMA configuration found
machine # [    0.096246] Faking a node at [mem 0x0000000000000000-0x000000003ff]
machine # [    0.097478] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
machine # [    0.102943] Zone ranges:
machine # [    0.102993]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine # [    0.103133]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
machine # [    0.103156]   Normal   empty
machine # [    0.103185]   Device   empty
machine # [    0.103208] Movable zone start for each node
machine # [    0.103263] Early memory node ranges
machine # [    0.103325]   node   0: [mem 0x0000000000001000-0x000000000009efff]
machine # [    0.103653]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
machine # [    0.103925] Initmem setup node 0 [mem 0x0000000000001000-0x0000000]
machine # [    0.106481] On node 0, zone DMA: 1 pages in unavailable ranges
machine # [    0.107241] On node 0, zone DMA: 97 pages in unavailable ranges
machine # [    0.164830] On node 0, zone DMA32: 37 pages in unavailable ranges
machine # [    0.165796] ACPI: PM-Timer IO Port: 0x608
machine # [    0.166687] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
machine # [    0.167515] IOAPIC[0]: apic_id 0, version 32, address 0xfec00000, 3
machine # [    0.167785] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl df)
machine # [    0.168259] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high l)
machine # [    0.168355] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high l)
machine # [    0.168531] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high)
machine # [    0.168552] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high)
machine # [    0.168964] ACPI: Using ACPI (MADT) for SMP configuration informatn
machine # [    0.169057] ACPI: HPET id: 0x8086a201 base: 0xfed00000
machine # [    0.169882] CPU topo: Max. logical packages:   1
machine # [    0.169911] CPU topo: Max. logical dies:       1
machine # [    0.169931] CPU topo: Max. dies per package:   1
machine # [    0.170101] CPU topo: Max. threads per core:   1
machine # [    0.170412] CPU topo: Num. cores per package:     1
machine # [    0.170445] CPU topo: Num. threads per package:   1
machine # [    0.170466] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
machine # [    0.172050] PM: hibernation: Registered nosave memory: [mem 0x0000]
machine # [    0.172103] PM: hibernation: Registered nosave memory: [mem 0x0009]
machine # [    0.172301] [mem 0x40000000-0xfffbffff] available for PCI devices
machine # [    0.172401] Booting paravirtualized kernel on bare hardware
machine # [    0.173313] clocksource: refined-jiffies: mask: 0xffffffff max_cycs
machine # [    0.193973] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids1
machine # [    0.198088] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 2
machine # [    0.200819] Kernel command line: console=ttyS0 console=tty0 panic=0
machine # [    0.204136] Unknown kernel command line parameters "regInfo=/nix/s.
machine # [    0.205397] random: crng init done
machine # [    0.206243] Dentry cache hash table entries: 131072 (order: 8, 104)
machine # [    0.206690] Inode-cache hash table entries: 65536 (order: 7, 52428)
machine # [    0.212653] Fallback order for Node 0: 0
machine # [    0.213262] Built 1 zonelists, mobility grouping on.  Total pages:9
machine # [    0.213296] Policy zone: DMA32
machine # [    0.215883] mem auto-init: stack:all(zero), heap alloc:on, heap frf
machine # [    0.261996] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nod1
machine # [    0.266987] allocated 2097152 bytes of page_ext
machine # [    0.272118] ftrace: allocating 46324 entries in 181 pages
machine # [    0.345543] ftrace: allocated 181 pages with 5 groups
machine # [    0.366345] Dynamic Preempt: voluntary
machine # [    0.376028] rcu: Preemptible hierarchical RCU implementation.
machine # [    0.376062] rcu: 	RCU event tracing is enabled.
machine # [    0.376104] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu.
machine # [    0.376346] 	Trampoline variant of Tasks RCU enabled.
machine # [    0.376361] 	Rude variant of Tasks RCU enabled.
machine # [    0.376375] 	Tracing variant of Tasks RCU enabled.
machine # [    0.376550] rcu: RCU calculated value of scheduler-enlistment dela.
machine # [    0.376606] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu1
machine # [    0.379030] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb.
machine # [    0.379085] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_ta.
machine # [    0.379107] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_t.
machine # [    0.469817] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
machine # [    0.492152] rcu: srcu_init: Setting srcu_struct sizes based on con.
machine # [    0.502636] kfence: initialized - using 2097152 bytes for 255 obje)
machine # [    0.513297] Console: colour VGA+ 80x25
machine # [    0.514194] printk: legacy console [tty0] enabled
machine # [    0.532569] printk: legacy console [ttyS0] enabled
machine # [    0.560064] ACPI: Core revision 20240827
machine # [    0.572566] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffs
machine # [    0.585374] APIC: Switch to symmetric I/O mode setup
machine # [    0.587036] x2apic: IRQ remapping doesn't support X2APIC mode
machine # [    0.599416] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
machine # [    0.606463] clocksource: tsc-early: mask: 0xffffffffffffffff max_cs
machine # [    0.610097] Calibrating delay loop (skipped), value calculated usi)
machine # [    0.618889] x86/cpu: User Mode Instruction Prevention (UMIP) activd
machine # [    0.641124] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
machine # [    0.641972] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
machine # [    0.646288] Spectre V1 : Mitigation: usercopy/swapgs barriers and n
machine # [    0.648308] Spectre V2 : Mitigation: Retpolines
machine # [    0.648740] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on cT
machine # [    0.649498] Speculative Store Bypass: Vulnerable
machine # [    0.659440] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating'
machine # [    0.665538] x86/fpu: Supporting XSAVE feature 0x002: 'SSE register'
machine # [    0.666180] x86/fpu: Supporting XSAVE feature 0x004: 'AVX register'
machine # [    0.666501] x86/fpu: Supporting XSAVE feature 0x008: 'MPX bounds r'
machine # [    0.667193] x86/fpu: Supporting XSAVE feature 0x010: 'MPX CSR'
machine # [    0.667734] x86/fpu: Supporting XSAVE feature 0x200: 'Protection K'
machine # [    0.668608] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
machine # [    0.669283] x86/fpu: xstate_offset[3]:  960, xstate_sizes[3]:   64
machine # [    0.669604] x86/fpu: xstate_offset[4]: 1024, xstate_sizes[4]:   64
machine # [    0.669937] x86/fpu: xstate_offset[9]: 2688, xstate_sizes[9]:    8
machine # [    0.670318] x86/fpu: Enabled xstate features 0x21f, context size i.
machine # [    1.390440] Freeing SMP alternatives memory: 40K
machine # [    1.392439] pid_max: default: 32768 minimum: 301
machine # [    1.406592] LSM: initializing lsm=capability,landlock,yama,bpf
machine # [    1.411543] landlock: Up and running.
machine # [    1.411964] Yama: becoming mindful.
machine # [    1.415818] LSM support for eBPF active
machine # [    1.425227] Mount-cache hash table entries: 2048 (order: 2, 16384 )
machine # [    1.426324] Mountpoint-cache hash table entries: 2048 (order: 2, 1)
machine # [    1.594896] smpboot: CPU0: AMD QEMU TCG CPU version 2.5+ (family: )
machine # [    1.624252] Performance Events: PMU not available due to virtualiz.
machine # [    1.627148] signal: max sigframe size: 3632
machine # [    1.630726] rcu: Hierarchical SRCU implementation.
machine # [    1.631122] rcu: 	Max phase no-delay instances is 400.
machine # [    1.652298] NMI watchdog: Perf NMI watchdog permanently disabled
machine # [    1.655522] smp: Bringing up secondary CPUs ...
machine # [    1.659209] smp: Brought up 1 node, 1 CPU
machine # [    1.659748] smpboot: Total of 1 processors activated (4588.96 Bogo)
machine # [    1.674716] Memory: 960120K/1048036K available (16384K kernel code)
machine # [    1.691069] devtmpfs: initialized
machine # [    1.699746] x86/mm: Memory block size: 128MB
machine # [    1.721319] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xfs
machine # [    1.723689] futex hash table entries: 256 (order: 2, 16384 bytes, )
machine # [    1.730644] pinctrl core: initialized pinctrl subsystem
machine # [    1.746025] PM: RTC time: 12:09:36, date: 2026-01-18
machine # [    1.781669] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    1.790664] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic as
machine # [    1.792368] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for s
machine # [    1.793380] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool fos
machine # [    1.794310] audit: initializing netlink subsys (disabled)
machine # [    1.798954] audit: type=2000 audit(1768738175.212:1): state=initia1
machine # [    1.810128] thermal_sys: Registered thermal governor 'fair_share'
machine # [    1.810212] thermal_sys: Registered thermal governor 'bang_bang'
machine # [    1.810588] thermal_sys: Registered thermal governor 'step_wise'
machine # [    1.810851] thermal_sys: Registered thermal governor 'user_space'
machine # [    1.810925] thermal_sys: Registered thermal governor 'power_alloca'
machine # [    1.812497] cpuidle: using governor menu
machine # [    1.816566] acpiphp: ACPI Hot Plug PCI Controller Driver version: 5
machine # [    1.822551] PCI: Using configuration type 1 for base access
machine # [    1.830579] kprobes: kprobe jump-optimization is enabled. All kpro.
machine # [    1.972896] HugeTLB: registered 1.00 GiB page size, pre-allocated s
machine # [    1.973453] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiBe
machine # [    1.973990] HugeTLB: registered 2.00 MiB page size, pre-allocated s
machine # [    1.974587] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB pae
machine # [    2.040650] ACPI: Added _OSI(Module Device)
machine # [    2.040985] ACPI: Added _OSI(Processor Device)
machine # [    2.041378] ACPI: Added _OSI(Processor Aggregator Device)
machine # [    2.149644] ACPI: 1 ACPI AML tables successfully acquired and loadd
machine # [    2.237774] ACPI: Interpreter enabled
machine # [    2.242407] ACPI: PM: (supports S0 S3 S4 S5)
machine # [    2.242796] ACPI: Using IOAPIC for interrupt routing
machine # [    2.253676] PCI: Using host bridge windows from ACPI; if necessaryg
machine # [    2.254679] PCI: Using E820 reservations for host bridge windows
machine # [    2.260100] ACPI: Enabled 2 GPEs in block 00 to 0F
machine # [    2.405874] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
machine # [    2.407988] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segme]
machine # [    2.408857] acpi PNP0A03:00: _OSC: not requesting OS control; OS r]
machine # [    2.411078] acpi PNP0A03:00: fail to add MMCONFIG information, cane
machine # [    2.425298] acpiphp: Slot [3] registered
machine # [    2.426595] acpiphp: Slot [4] registered
machine # [    2.427622] acpiphp: Slot [5] registered
machine # [    2.428499] acpiphp: Slot [6] registered
machine # [    2.429125] acpiphp: Slot [7] registered
machine # [    2.429587] acpiphp: Slot [8] registered
machine # [    2.430234] acpiphp: Slot [9] registered
machine # [    2.431006] acpiphp: Slot [10] registered
machine # [    2.431452] acpiphp: Slot [11] registered
machine # [    2.431896] acpiphp: Slot [12] registered
machine # [    2.432471] acpiphp: Slot [13] registered
machine # [    2.433190] acpiphp: Slot [14] registered
machine # [    2.433735] acpiphp: Slot [15] registered
machine # [    2.434310] acpiphp: Slot [16] registered
machine # [    2.434933] acpiphp: Slot [17] registered
machine # [    2.435378] acpiphp: Slot [18] registered
machine # [    2.436044] acpiphp: Slot [19] registered
machine # [    2.436520] acpiphp: Slot [20] registered
machine # [    2.437013] acpiphp: Slot [21] registered
machine # [    2.437447] acpiphp: Slot [22] registered
machine # [    2.438016] acpiphp: Slot [23] registered
machine # [    2.438526] acpiphp: Slot [24] registered
machine # [    2.439265] acpiphp: Slot [25] registered
machine # [    2.440003] acpiphp: Slot [26] registered
machine # [    2.440450] acpiphp: Slot [27] registered
machine # [    2.441078] acpiphp: Slot [28] registered
machine # [    2.441777] acpiphp: Slot [29] registered
machine # [    2.442526] acpiphp: Slot [30] registered
machine # [    2.443316] acpiphp: Slot [31] registered
machine # [    2.444973] PCI host bridge to bus 0000:00
machine # [    2.446316] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 ]
machine # [    2.447010] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff ]
machine # [    2.447949] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x0]
machine # [    2.448948] pci_bus 0000:00: root bus resource [mem 0x40000000-0xf]
machine # [    2.449660] pci_bus 0000:00: root bus resource [mem 0x100000000-0x]
machine # [    2.452140] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    2.457784] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 ct
machine # [    2.468791] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 ct
machine # [    2.471230] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 ct
machine # [    2.480332] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
machine # [    2.485066] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDk
machine # [    2.485615] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
machine # [    2.486029] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDk
machine # [    2.486996] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
machine # [    2.490084] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 ct
machine # [    2.497793] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
machine # [    2.516982] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 ct
machine # [    2.518436] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed bI
machine # [    2.519021] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed bB
machine # [    2.521439] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 ct
machine # [    2.523966] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pre]
machine # [    2.527973] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
machine # [    2.534013] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
machine # [    2.536292] pci 0000:00:02.0: Video device with shadowed ROM at [m]
machine # [    2.539630] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 ct
machine # [    2.541978] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
machine # [    2.545064] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
machine # [    2.553896] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64b]
machine # [    2.556958] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
machine # [    2.572282] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 ct
machine # [    2.574033] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
machine # [    2.576896] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
machine # [    2.581896] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64b]
machine # [    2.594803] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 ct
machine # [    2.596993] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
machine # [    2.598991] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
machine # [    2.603992] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64b]
machine # [    2.620054] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 ct
machine # [    2.622991] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
machine # [    2.624996] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
machine # [    2.632036] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64b]
machine # [    2.650043] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 ct
machine # [    2.652985] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
machine # [    2.655939] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
machine # [    2.661896] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64b]
machine # [    2.679512] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 ct
machine # [    2.682037] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
machine # [    2.684998] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
machine # [    2.695064] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64b]
machine # [    2.714982] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 ct
machine # [    2.717896] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
machine # [    2.719967] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
machine # [    2.728005] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64b]
machine # [    2.730013] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
machine # [    2.744058] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 ct
machine # [    2.747006] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
machine # [    2.752966] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64b]
machine # [    2.771313] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 ct
machine # [    2.772963] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
machine # [    2.773987] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
machine # [    2.782038] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64b]
machine # [    2.800844] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 ct
machine # [    2.803969] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
machine # [    2.806957] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
machine # [    2.813996] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64b]
machine # [    2.840788] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
machine # [    2.845215] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
machine # [    2.846974] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
machine # [    2.848571] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
machine # [    2.849504] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
machine # [    2.858170] iommu: Default domain type: Translated
machine # [    2.858555] iommu: DMA domain TLB invalidation policy: lazy mode
machine # [    2.860196] ACPI: bus type USB registered
machine # [    2.861684] usbcore: registered new interface driver usbfs
machine # [    2.862733] usbcore: registered new interface driver hub
machine # [    2.863457] usbcore: registered new device driver usb
machine # [    2.888128] NetLabel: Initializing
machine # [    2.888588] NetLabel:  domain hash size = 128
machine # [    2.888945] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
machine # [    2.891170] NetLabel:  unlabeled traffic allowed by default
machine # [    2.891536] PCI: Using ACPI for IRQ routing
machine # [    2.901847] pci 0000:00:02.0: vgaarb: setting as boot VGA device
machine # [    2.901896] pci 0000:00:02.0: vgaarb: bridge control possible
machine # [    2.901896] pci 0000:00:02.0: vgaarb: VGA device added: decodes=ioe
machine # [    2.902010] vgaarb: loaded
machine # [    2.904091] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
machine # [    2.904543] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
machine # [    2.911896] clocksource: Switched to clocksource tsc-early
machine # [    2.939348] VFS: Disk quotas dquot_6.6.0
machine # [    2.942390] VFS: Dquot-cache hash table entries: 512 (order 0, 409)
machine # [    2.948557] pnp: PnP ACPI init
machine # [    2.959761] pnp: PnP ACPI: found 6 devices
machine # [    3.015093] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xfffs
machine # [    3.016015] clocksource: Switched to clocksource acpi_pm
machine # [    3.018287] NET: Registered PF_INET protocol family
machine # [    3.021130] IP idents hash table entries: 16384 (order: 5, 131072 )
machine # [    3.156764] tcp_listen_portaddr_hash hash table entries: 512 (orde)
machine # [    3.160072] Table-perturb hash table entries: 65536 (order: 6, 262)
machine # [    3.161191] TCP established hash table entries: 8192 (order: 4, 65)
machine # [    3.163476] TCP bind hash table entries: 8192 (order: 6, 262144 by)
machine # [    3.165240] TCP: Hash tables configured (established 8192 bind 819)
machine # [    3.171341] MPTCP token hash table entries: 1024 (order: 3, 24576 )
machine # [    3.173603] UDP hash table entries: 512 (order: 2, 16384 bytes, li)
machine # [    3.175344] UDP-Lite hash table entries: 512 (order: 2, 16384 byte)
machine # [    3.181271] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    3.183515] NET: Registered PF_XDP protocol family
machine # [    3.187173] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
machine # [    3.188355] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
machine # [    3.189104] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff]
machine # [    3.189693] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff]
machine # [    3.190505] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffff]
machine # [    3.193494] pci 0000:00:01.0: PIIX3: Enabling Passive Release
machine # [    3.194623] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
machine # [    3.240036] ACPI: \_SB_.LNKD: Enabled at IRQ 11
machine # [    3.271119] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x7c0 tos
machine # [    3.273340] PCI: CLS 0 bytes, default 64
machine # [    3.303903] Trying to unpack rootfs image as initramfs...
machine # [    3.659696] Initialise system trusted keyrings
machine # [    3.670356] workingset: timestamp_bits=40 max_order=18 bucket_orde0
machine # [    3.944145] Key type asymmetric registered
machine # [    3.945887] Asymmetric key parser 'x509' registered
machine # [    3.949220] Block layer SCSI generic (bsg) driver version 0.4 load)
machine # [    3.959495] io scheduler mq-deadline registered
machine # [    3.960340] io scheduler kyber registered
machine # [    4.008492] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    4.045875] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200A
machine # [    4.108471] Linux agpgart interface v0.103
machine # [    4.111219] ACPI: bus type drm_connector registered
machine # [    4.148594] usbcore: registered new interface driver usbserial_genc
machine # [    4.152238] usbserial: USB Serial support registered for generic
machine # [    4.153434] amd_pstate: the _CPC object is not present in SBIOS ord
machine # [    4.166358] drop_monitor: Initializing network drop monitor service
machine # [    4.175492] NET: Registered PF_INET6 protocol family
machine # [    4.330143] tsc: Refined TSC clocksource calibration: 2294.483 MHz
machine # [    4.331346] clocksource: tsc: mask: 0xffffffffffffffff max_cycles:s
machine # [    5.247282] Freeing initrd memory: 12360K
machine # [    5.270213] Segment Routing with IPv6
machine # [    5.271903] In-situ OAM (IOAM) with IPv6
machine # [    5.281482] IPI shorthand broadcast: enabled
machine # [    5.325259] sched_clock: Marking stable (5233115204, 91589023)->(5)
machine # [    5.331291] registered taskstats version 1
machine # [    5.336235] Loading compiled-in X.509 certificates
machine # [    5.407220] Demotion targets for Node 0: null
machine # [    5.410134] Key type .fscrypt registered
machine # [    5.410506] Key type fscrypt-provisioning registered
machine # [    5.424326] PM:   Magic number: 10:210:178
machine # [    5.425081] acpi device:0e: hash matches
machine # [    5.425418]  platform: hash matches
machine # [    5.436783] RAS: Correctable Errors collector initialized.
machine # [    5.489984] clk: Disabling unused clocks
machine # [    5.490765] PM: genpd: Disabling unused power domains
machine # [    5.566483] Freeing unused decrypted memory: 2028K
machine # [    5.683233] Freeing unused kernel image (initmem) memory: 3420K
machine # [    5.684436] Write protecting the kernel read-only data: 30720k
machine # [    5.690145] Freeing unused kernel image (rodata/data gap) memory: K
machine # [    5.971728] x86/mm: Checked W+X mappings: passed, no W+X pages fou.
machine # [    5.972990] Run /init as init process
machine # [    6.075839] hrtimer: interrupt took 11437767 ns
machine # [    7.568510] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initiav
machine # [   12.187599] ACPI: \_SB_.LNKC: Enabled at IRQ 10
machine # [   12.203430] uhci_hcd 0000:00:01.2: UHCI Host Controller
machine # [   12.209339] uhci_hcd 0000:00:01.2: new USB bus registered, assigne1
machine # [   12.213909] uhci_hcd 0000:00:01.2: detected 2 ports
machine # [   12.224318] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
machine # [   12.273563] usb usb1: New USB device found, idVendor=1d6b, idProdu2
machine # [   12.274349] usb usb1: New USB device strings: Mfr=3, Product=2, Se1
machine # [   12.274842] usb usb1: Product: UHCI Host Controller
machine # [   12.275199] usb usb1: Manufacturer: Linux 6.12.65 uhci_hcd
machine # [   12.275485] usb usb1: SerialNumber: 0000:00:01.2
machine # [   12.317269] hub 1-0:1.0: USB hub found
machine # [   12.327159] hub 1-0:1.0: 2 ports detected
machine # [   12.349687] SCSI subsystem initialized
machine # [   12.526485] ACPI: \_SB_.LNKA: Enabled at IRQ 10
machine # [   12.591273] usb 1-1: new full-speed USB device number 2 using uhcid
machine # [   12.641567] ACPI: \_SB_.LNKB: Enabled at IRQ 11
machine # [   12.771156] usb 1-1: New USB device found, idVendor=0627, idProduc0
machine # [   12.771694] usb 1-1: New USB device strings: Mfr=1, Product=3, Ser0
machine # [   12.772316] usb 1-1: Product: QEMU USB Tablet
machine # [   12.772565] usb 1-1: Manufacturer: QEMU
machine # [   12.772879] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
machine # [   13.375138] scsi host0: ata_piix
machine # [   13.400547] scsi host1: ata_piix
machine # [   13.407588] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e00
machine # [   13.408433] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e80
machine # [   13.573623] ata2: found unknown device (class 0)
machine # [   13.586949] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
machine # [   13.637717] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM 5
machine # [   13.943117] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] 2
machine # [   13.962311] serio: i8042 KBD port at 0x60,0x64 irq 1
machine # [   13.963303] serio: i8042 AUX port at 0x60,0x64 irq 12
machine # [   17.357016] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [   17.527290] virtio_blk virtio5: [vda] 2097152 512-byte logical blo)
machine # [   18.352859] netfs: FS-Cache loaded
machine # [   18.789040] 9pnet: Installing 9P2000 support
machine # [   19.059184] hid: raw HID events driver (C) Jiri Kosina
machine # [   19.334228] usbcore: registered new interface driver usbhid
machine # [   19.334942] usbhid: USB HID core driver
machine # [   19.404116] input: AT Translated Set 2 keyboard as /devices/platfo0
machine # [   19.494378] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/formy
machine # [   19.495496] cdrom: Uniform CD-ROM driver Revision: 3.20
machine # [   20.228260] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0002
machine # [   20.248434] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HI0
machine # [   23.447951] EXT4-fs (vda): mounted filesystem 3b8381fc-bfde-450b-9.
machine # [   23.810883] 9p: Installing v9fs 9p2000 file system support
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   28.718459] EXT4-fs (vda): re-mounted 3b8381fc-bfde-450b-9264-fd8f.
machine # [   28.757191] booting system configuration /nix/store/fr5csi6fm44x4rt
machine # [   48.854718] systemd[1]: Inserted module 'autofs4'
machine # [   49.282632] systemd[1]: systemd 258.2 running in system mode (+PAM)
machine # [   49.284627] systemd[1]: Detected virtualization qemu.
machine # [   49.285944] systemd[1]: Detected architecture x86-64.
machine # [   49.287594] systemd[1]: Detected first boot.
machine # [   49.322689] systemd[1]: Initializing machine ID from random genera.
machine # [   49.362622] systemd[1]: Hostname set to <machine>.
machine # [   51.528263] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine # [   54.851700] systemd[1]: Applying preset policy.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   58.984400] systemd[1]: Populated /etc with preset unit settings.
machine # [   63.025994] systemd[1]: Queued start job for default target Multi-.
machine # [   63.398514] systemd[1]: Created slice Slice /system/getty.
machine # [   63.421409] systemd[1]: Created slice Slice /system/modprobe.
machine # [   63.439187] systemd[1]: Created slice PHP FastCGI Process Manager .
machine # [   63.456989] systemd[1]: Created slice User and Session Slice.
machine # [   63.466432] systemd[1]: Started Dispatch Password Requests to Cons.
machine # [   63.468704] systemd[1]: Started Forward Password Requests to Wall .
machine # [   63.471531] systemd[1]: Expecting device /dev/hvc0...
machine # [   63.472897] systemd[1]: Expecting device /dev/ttyS0...
machine # [   63.473743] systemd[1]: Expecting device /sys/subsystem/net/device.
machine # [   63.475047] systemd[1]: Reached target Local Encrypted Volumes.
machine # [   63.477691] systemd[1]: Reached target Virtual Machines and Contai.
machine # [   63.480513] systemd[1]: Reached target Path Units.
machine # [   63.482644] systemd[1]: Reached target Remote File Systems.
machine # [   63.484128] systemd[1]: Reached target Slice Units.
machine # [   63.485577] systemd[1]: Reached target Swaps.
machine # [   63.538641] systemd[1]: Listening on Process Core Dump Socket.
machine # [   63.563137] systemd[1]: Listening on Credential Encryption/Decrypt.
machine # [   63.576956] systemd[1]: Listening on Journal Audit Socket.
machine # [   63.581924] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [   63.584989] systemd[1]: Listening on Journal Sockets.
machine # [   63.594044] systemd[1]: Listening on Userspace Out-Of-Memory (OOM).
machine # [   63.597180] systemd[1]: Make TPM PCR Policy was skipped because of.
machine # [   63.602968] systemd[1]: Listening on udev Control Socket.
machine # [   63.606000] systemd[1]: Listening on udev Kernel Socket.
machine # [   63.713150] systemd[1]: Mounting Huge Pages File System...
machine # [   63.857388] systemd[1]: Mounting POSIX Message Queue File System...
machine # [   64.067030] systemd[1]: Mounting Kernel Debug File System...
machine # [   64.317082] systemd[1]: Mounting Kernel Trace File System...
machine # [   64.747115] systemd[1]: Starting Create List of Static Device Node.
machine # [   64.775266] systemd[1]: Load Kernel Module 9pnet_virtio was skippe.
machine # [   65.182161] systemd[1]: Starting Load Kernel Module configfs...
machine # [   65.199087] systemd[1]: Load Kernel Module drm was skipped because.
machine # [   65.598990] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [   65.757902] systemd[1]: Starting Load Kernel Module fuse...
machine # [   65.763725] systemd[1]: File System Check on Root Device was skipp.
machine # [   65.770851] systemd[1]: Clear Stale Hibernate Storage Info was ski.
machine # [   65.936126] systemd[1]: Starting Journal Service...
machine # [   66.069010] systemd[1]: Starting Load Kernel Modules...
machine # [   66.270285] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Kil.
machine # [   66.402878] systemd[1]: Starting Remount Root and Kernel File Syst.
machine # [   66.408896] systemd[1]: Early TPM SRK Setup was skipped because of.
machine # [   66.551039] systemd[1]: Starting Coldplug All udev Devices...
machine # [   66.807326] systemd[1]: Mounted Huge Pages File System.
machine # [   66.828106] systemd[1]: Mounted POSIX Message Queue File System.
machine # [   66.848058] systemd[1]: Mounted Kernel Debug File System.
machine # [   66.866363] systemd[1]: Mounted Kernel Trace File System.
machine # [   66.992177] systemd[1]: Finished Create List of Static Device Node.
machine # [   67.151625] systemd[1]: Starting Create Static Device Nodes in /de.
machine # [   69.943989] EXT4-fs (vda): re-mounted 3b8381fc-bfde-450b-9264-fd8f.
machine # [   70.195466] systemd[1]: Finished Remount Root and Kernel File Syst.
machine # [   70.309017] systemd[1]: Starting Load/Save OS Random Seed...
machine # [   70.311477] systemd[1]: TPM SRK Setup was skipped because of an un.
machine # [   70.603006] loop: module loaded
machine # [   70.807255] systemd[1]: Finished Load Kernel Modules.
machine # [   70.940249] systemd[1]: Starting Firewall...
machine # [   71.065201] systemd[1]: Starting Apply Kernel Variables...
machine # [   73.111819] systemd-journald[412]: Collecting audit messages is en.
machine # [   73.452644] systemd[1]: modprobe@efi_pstore.service: Deactivated s.
machine # [   73.483697] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [   73.542685] systemd[1]: Platform Persistent Storage Archival was s.
machine # [   73.782771] systemd[1]: modprobe@configfs.service: Deactivated suc.
machine # [   73.810663] systemd[1]: Finished Load Kernel Module configfs.
machine # [   73.935450] systemd[1]: Mounting Kernel Configuration File System..
machine # [   74.115585] systemd[1]: Finished Load/Save OS Random Seed.
machine # [   74.133273] systemd[1]: Reached target First Boot Complete.
machine # [   74.639393] systemd[1]: Mounted Kernel Configuration File System.
machine # [   74.760613] systemd[1]: Finished Create Static Device Nodes in /de.
machine # [   74.920770] systemd[1]: Starting Create Static Device Nodes in /de.
machine # [   77.116523] systemd[1]: Finished Apply Kernel Variables.
machine # [   77.166353] fuse: init (API version 7.41)
machine # [   77.304193] systemd[1]: modprobe@fuse.service: Deactivated success.
machine # [   77.325260] systemd[1]: Finished Load Kernel Module fuse.
machine # [   77.500477] systemd[1]: Mounting FUSE Control File System...
machine # [   78.100902] systemd[1]: Mounted FUSE Control File System.
machine # [   80.656872] systemd[1]: Finished Create Static Device Nodes in /de.
machine # [   80.709735] systemd[1]: Reached target Preparation for Local File .
machine # [   80.819174] systemd[1]: Mounting /run/wrappers...
machine # [   81.074103] systemd[1]: Starting Rule-based Manager for Device Eve.
machine # [   81.398566] systemd[1]: Started Userspace Out-Of-Memory (OOM) Kill.
machine # [   82.372615] systemd[1]: Mounted /run/wrappers.
machine # [   82.384005] systemd[1]: Reached target Local File Systems.
machine # [   82.453977] systemd[1]: Listening on Boot Entries Service Socket.
machine # [   82.551755] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [   82.554654] systemd[1]: Update Boot Loader Random Seed was skipped.
machine # [   82.674832] systemd[1]: Starting Save Transient machine-id to Disk.
machine # [   85.293318] systemd[1]: etc-machine\x2did.mount: Deactivated succe.
machine # [   85.404161] systemd[1]: Finished Save Transient machine-id to Disk.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   87.841837] systemd[1]: Started Journal Service.
machine # [   87.884064] systemd-modules-load[413]: Inserted module 'loop'
machine # [   88.118995] systemd-oomd[414]: No swap; memory pressure usage willd
machine # [   88.341912] systemd-udevd[439]: Using default interface naming sch.
machine # [   88.553072] systemd[1]: Starting Flush Journal to Persistent Stora.
machine # [   91.216562] systemd-journald[412]: Received client request to flus.
machine # [   94.208858] systemd[1]: Finished Flush Journal to Persistent Stora.
machine # [   94.272671] systemd[1]: Starting Create System Files and Directori.
machine # [   96.529730] systemd[1]: Started Rule-based Manager for Device Even.
machine # [  101.407062] systemd[1]: Finished Create System Files and Directori.
machine # [  101.535798] systemd[1]: Starting Rebuild Journal Catalog...
machine # [  101.684508] systemd[1]: Starting Record System Boot/Shutdown in UT.
machine # [  104.617882] systemd[1]: Finished Record System Boot/Shutdown in UT.
machine # [  107.752035] systemd[1]: Finished Rebuild Journal Catalog.
machine # [  107.805900] systemd[1]: Starting Update is Completed...
machine # [  110.057723] systemd[1]: Finished Update is Completed.
machine # [  111.729403] systemd[1]: suid-sgid-wrappers.service: Deactivated su.
machine # [  111.750977] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [  111.780706] systemd[1]: suid-sgid-wrappers.service: Consumed 3.960.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  118.638440] systemd[1]: Finished Coldplug All udev Devices.
machine # [  118.693007] systemd[1]: Reached target System Initialization.
machine # [  118.739614] systemd[1]: Started Discard unused filesystem blocks o.
machine # [  118.763663] systemd[1]: Started Daily Cleanup of Temporary Directo.
machine # [  118.783816] systemd[1]: Reached target Timer Units.
machine # [  118.803862] systemd[1]: Listening on D-Bus System Message Bus Sock.
machine # [  118.848942] systemd[1]: Listening on Nix Daemon Socket.
machine # [  118.878651] systemd[1]: Listening on Hostname Service Socket.
machine # [  118.915468] systemd[1]: Reached target Socket Units.
machine # [  118.934890] systemd[1]: Reached target Basic System.
machine # [  118.969754] systemd[1]: Starting Import lastlog data into lastlog2.
machine # [  119.025575] systemd[1]: Starting mediawiki-init.service...
machine # [  119.126898] systemd[1]: Starting Name Service Cache Daemon (nsncd).
machine # [  119.227872] systemd[1]: Started Reset console on configuration cha.
machine # [  119.379516] systemd[1]: Starting resolvconf update...
machine # [  119.512676] systemd[1]: Starting D-Bus System Message Bus...
machine # [  124.028005] systemd[1]: Finished Import lastlog data into lastlog2.
machine # [  124.323767] systemd[1]: Finished Firewall.
machine # [  125.041388] dbus-daemon[649]: dbus[649]: Unknown username "systemde
machine # [  125.284652] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [  125.345951] systemd[1]: Reached target Host and Network Name Looku.
machine # [  125.609910] nsncd[645]: Jan 18 12:11:38.536 INFO started, config: "
machine # [  125.712457] systemd[1]: Reached target User and Group Name Lookups.
machine # [  125.767728] systemd[1]: Starting User Login Management...
machine # [  127.304960] systemd[1]: Started D-Bus System Message Bus.
machine # [  131.747819] systemd[1]: Stopped target Host and Network Name Looku.
machine # [  131.800894] systemd[1]: Stopping Host and Network Name Lookups...
machine # [  131.859058] systemd[1]: Stopped target User and Group Name Lookups.
machine # [  131.979976] systemd[1]: Stopping User and Group Name Lookups...
machine # [  132.072485] systemd[1]: Stopping Name Service Cache Daemon (nsncd).
machine # [  132.115039] systemd[1]: nscd.service: Deactivated successfully.
machine # [  132.194579] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [  132.379029] systemd[1]: Starting Name Service Cache Daemon (nsncd).
machine # [  134.067792] systemd-logind[671]: New seat seat0.
machine # [  134.280506] systemd[1]: Started User Login Management.
machine # [  134.324559] systemd[1]: Starting linger-users.service...
machine # [  135.751833] nsncd[717]: Jan 18 12:11:49.106 INFO started, config: "
machine # [  135.935887] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [  135.985840] systemd[1]: Reached target Host and Network Name Looku.
machine # [  136.028476] systemd[1]: Reached target User and Group Name Lookups.
machine # [  136.704435] systemd[1]: linger-users.service: Deactivated successf.
machine # [  136.743835] systemd[1]: Finished linger-users.service.
machine # [  137.386599] systemd[1]: Finished resolvconf update.
machine # [  137.439828] systemd[1]: Reached target Preparation for Network.
machine # [  137.595320] systemd[1]: Starting DHCP Client...
machine # [  146.281319] dhcpcd[749]: dhcpcd-10.2.4 starting
machine # [  146.757579] dhcpcd[762]: dev: loaded udev
machine # [  147.414847] 8021q: 802.1Q VLAN Support v1.8
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  150.058447] cfg80211: Loading compiled-in X.509 certificates for re
machine # [  150.544441] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [  150.560879] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7'
machine # [  150.595871] platform regulatory.0: Direct firmware load for regula2
machine # [  150.601098] cfg80211: failed to load regulatory.db
machine # [  153.953130] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [  153.928011] dhcpcd[762]: eth0: waiting for carrier
machine # [  153.955019] dhcpcd[762]: libudev: received NULL device
machine # [  153.977890] dhcpcd[762]: libudev: received NULL device
machine # [  153.998354] dhcpcd[762]: eth0: carrier acquired
machine # [  154.530972] dhcpcd[762]: DUID 00:01:00:01:30:ff:8a:98:52:54:00:12:6
machine # [  154.592879] dhcpcd[762]: eth0: IAID 00:12:34:56
machine # [  154.618279] dhcpcd[762]: eth0: adding address fe80::5054:ff:fe12:36
machine # [  156.541632] dhcpcd[762]: eth0: soliciting an IPv6 router
machine # [  156.578818] dhcpcd[762]: eth0: soliciting a DHCP lease
machine # [  156.937188] NET: Registered PF_PACKET protocol family
machine # [  156.913645] dhcpcd[762]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [  156.935794] dhcpcd[762]: eth0: Router Advertisement from fe80::2
machine # [  156.969752] dhcpcd[762]: eth0: adding address fec0::5054:ff:fe12:34
machine # [  157.009761] dhcpcd[762]: eth0: adding route to fec0::/64
machine # [  157.033866] dhcpcd[762]: eth0: adding default route via fe80::2
machine # [  157.080891] dhcpcd[762]: eth0: probing address 10.0.2.15/24
machine # [  163.207718] dhcpcd[762]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [  163.234529] dhcpcd[762]: eth0: adding route to 10.0.2.0/24
machine # [  163.253752] dhcpcd[762]: eth0: adding default route via 10.0.2.2
machine # [  172.044440] systemd[1]: Started DHCP Client.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  212.004508] mediawiki-init-start[859]: PHP 8.3.29 is installed.
machine # [  212.052843] mediawiki-init-start[859]: ICU 73.2 is installed (supp.
machine # [  213.892746] mediawiki-init-start[859]: Warning: Could not find APC.
machine # [  214.352672] mediawiki-init-start[859]: GNU diff3 text comparison u.
machine # [  214.434782] mediawiki-init-start[859]: Found GD graphics library b.
machine # [  214.531010] mediawiki-init-start[859]: Git version control softwar.
machine # [  214.677045] mediawiki-init-start[859]: Using server name "http://l.
machine # [  214.763414] mediawiki-init-start[859]: Using server URL "http://lo.
machine # [  214.845729] mediawiki-init-start[859]: Warning: Your default direc.
machine # [  216.881567] mediawiki-init-start[859]: Warning: Because of a conne.
machine # [  216.908497] mediawiki-init-start[859]: The environment has been ch.
machine # [  217.369662] mediawiki-init-start[859]: Including extensions... done
machine # [  218.079657] mediawiki-init-start[859]: Setting up database... done
machine # [  221.573879] mediawiki-init-start[859]: Creating tables... done
machine # [  221.964543] mediawiki-init-start[859]: Creating search index... doe
machine # [  222.118643] mediawiki-init-start[859]: Initializing statistics... e
machine # [  222.306768] mediawiki-init-start[859]: Populating default interwike
machine # [  222.638881] mediawiki-init-start[859]: Prevent running unneeded upe
machine # [  232.005832] mediawiki-init-start[859]: Restoring MediaWiki servicee
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  241.000847] mediawiki-init-start[859]: Creating main page with defe
machine # [  243.561955] mediawiki-init-start[859]: Creating administrator usere
machine # [  243.584498] mediawiki-init-start[859]: Database was successfully sp
machine # [  243.749930] mediawiki-init-start[859]: MediaWiki has been successf.
machine # [  265.884779] mediawiki-init-start[960]: MediaWiki 1.45.0 Updater
machine # [  265.960709] mediawiki-init-start[960]: Skipping checking whether ek
machine # [  267.516923] mediawiki-init-start[960]: Going to run database updati
machine # [  267.535424] mediawiki-init-start[960]: Using SQLite file: '/var/li'
machine # [  267.545851] mediawiki-init-start[960]: Depending on the size of yo!
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  267.768667] mediawiki-init-start[960]: ...user_autocreate_serial t.
machine # [  268.259736] mediawiki-init-start[960]: Modifying ir_ipb_id field o.
machine # [  268.329996] mediawiki-init-start[960]: ...ipblocks table does not .
machine # [  268.479592] systemd[1]: Found device /dev/hvc0.
machine # [  268.748805] mediawiki-init-start[960]: Modifying user_editcount fi.
machine # [  268.775510] mediawiki-init-start[960]: Running MigrateRevisionActo.
machine # [  268.835560] mediawiki-init-start[960]: revision_actor_temp does no.
machine # [  268.861663] mediawiki-init-start[960]: done.
machine # [  268.877689] mediawiki-init-start[960]: ...revision_actor_temp does.
machine # [  268.893636] mediawiki-init-start[960]: Running UpdateRestrictions..
machine # [  268.944613] mediawiki-init-start[960]: Migration is not needed.
machine # [  268.955027] mediawiki-init-start[960]: done.
machine # [  268.965416] mediawiki-init-start[960]: ...page table does not cont.
machine # [  269.049615] mediawiki-init-start[960]: Running migrateLinksTable.p.
machine # [  269.076008] mediawiki-init-start[960]: Old fields don't exist. Thet
machine # [  269.109690] mediawiki-init-start[960]: done.
machine # [  269.124753] mediawiki-init-start[960]: ...tl_namespace field does .
machine # [  269.136051] mediawiki-init-start[960]: ...templatelinks table does.
machine # [  269.158796] mediawiki-init-start[960]: ...have el_to_path field in.
machine # [  269.307444] mediawiki-init-start[960]: Adding user_is_temp field t.
machine # [  269.315734] mediawiki-init-start[960]: Running MigrateRevisionComm.
machine # [  269.353610] mediawiki-init-start[960]: revision_comment_temp does .
machine # [  269.388732] mediawiki-init-start[960]: done.
machine # [  269.400548] mediawiki-init-start[960]: ...revision_comment_temp do.
machine # [  269.412837] mediawiki-init-start[960]: Running MigrateExternallink.
machine # [  269.455523] mediawiki-init-start[960]: Old fields don't exist. Thet
machine # [  269.484815] mediawiki-init-start[960]: done.
machine # [  269.511745] mediawiki-init-start[960]: ...el_to field does not exi.
machine # [  269.529671] mediawiki-init-start[960]: ...have pl_target_id field .
machine # [  269.543709] mediawiki-init-start[960]: ...externallinks table does.
machine # [  269.556043] mediawiki-init-start[960]: Running FixInconsistentRedi.
machine # [  269.599014] mediawiki-init-start[960]: Fixing inconsistent redirec.
machine # [  269.618556] mediawiki-init-start[960]: Estimated redirect page cou0
machine # [  269.648580] mediawiki-init-start[960]: 0/0
machine # [  269.658901] mediawiki-init-start[960]: Done, updated 0 of 0 rows.
machine # [  269.686693] mediawiki-init-start[960]: done.
machine # [  270.118671] mediawiki-init-start[960]: Modifying img_size field of.
machine # [  270.512849] mediawiki-init-start[960]: Modifying fa_size field of .
machine # [  270.970740] mediawiki-init-start[960]: Modifying oi_size field of .
machine # [  271.338862] mediawiki-init-start[960]: Modifying us_size field of .
machine # [  271.368774] mediawiki-init-start[960]: ...have uas_year field in u.
machine # [  271.385612] mediawiki-init-start[960]: ...block_target table alrea.
machine # [  271.396039] mediawiki-init-start[960]: ...cl_collation_ext key doe.
machine # [  271.410475] mediawiki-init-start[960]: Running PopulateUserIsTemp..
machine # [  271.488649] mediawiki-init-start[960]: done.
machine # [  271.530685] mediawiki-init-start[960]: ...site_type key doesn't ex.
machine # [  271.550572] mediawiki-init-start[960]: ...iwl_prefix_from_title ke.
machine # [  271.590236] mediawiki-init-start[960]: Running migrateLinksTable.p.
machine # [  271.602652] mediawiki-init-start[960]: Old fields don't exist. Thet
machine # [  271.629567] mediawiki-init-start[960]: done.
machine # [  271.924953] mediawiki-init-start[960]: Modifying rev_id field of t.
machine # [  272.332909] mediawiki-init-start[960]: Modifying ct_rc_id field of.
machine # [  272.357692] mediawiki-init-start[960]: Running MigrateBlocks...
machine # [  272.446556] mediawiki-init-start[960]: No ipblocks table, skipping.
machine # [  272.479698] mediawiki-init-start[960]: done.
machine # [  272.499722] mediawiki-init-start[960]: ...ipblocks doesn't exist.
machine # [  272.511525] mediawiki-init-start[960]: ...pagelinks table does not.
machine # [  272.528693] mediawiki-init-start[960]: ...file table already exist.
machine # [  272.548306] mediawiki-init-start[960]: ...have cl_target_id field .
machine # [  272.568492] mediawiki-init-start[960]: ...collation table already .
machine # [  272.580625] mediawiki-init-start[960]: ...module_deps doesn't exis.
machine # [  272.598690] mediawiki-init-start[960]: ...existencelinks table alr.
machine # [  272.608782] mediawiki-init-start[960]: Running FixWrongPasswordPre.
machine # [  272.753734] mediawiki-init-start[960]: Wrongly prefixed user passw.
machine # [  272.789660] mediawiki-init-start[960]: done.
machine # [  272.810899] mediawiki-init-start[960]: ...index cl_timestamp_id al.
machine # [  272.845899] mediawiki-init-start[960]: Running migrateLinksTable.p.
machine # [  272.860668] mediawiki-init-start[960]: Old fields don't exist. Thet
machine # [  272.910453] mediawiki-init-start[960]: done.
machine # [  273.023699] mediawiki-init-start[960]: Running updateCollation.php.
machine # [  273.147009] mediawiki-init-start[960]: The cl_collation column app.
machine # [  273.194666] mediawiki-init-start[960]: done.
machine # [  273.215699] mediawiki-init-start[960]: ...primary key already set .
machine # [  273.241731] mediawiki-init-start[960]: ...index rc_source_name_tim.
machine # [  273.269904] mediawiki-init-start[960]: ...index rc_name_source_pat.
machine # [  273.286645] mediawiki-init-start[960]: ...recentchanges table does.
machine # [  273.298564] mediawiki-init-start[960]: ...categorylinks table does.
machine # [  273.357415] mediawiki-init-start[960]: Updating category collation.
machine # [  273.459830] mediawiki-init-start[960]: Selecting next 100 pages fr.
machine # [  273.481399] mediawiki-init-start[960]: 0 rows processed
machine # [  273.495643] mediawiki-init-start[960]: ...done.
machine # [  273.543655] mediawiki-init-start[960]: ...site_stats is populated..
machine # [  274.435876] mediawiki-init-start[960]: Checking existence of old d.
machine # [  274.504846] mediawiki-init-start[960]: Adding empty categories wit.
machine # [  274.524609] mediawiki-init-start[960]: Removing empty categories w.
machine # [  274.545675] mediawiki-init-start[960]: Category cleanup complete.
machine # [  274.618043] mediawiki-init-start[960]: Fixing log entries with log'
machine # [  274.638623] mediawiki-init-start[960]: done.
machine # [  281.208862] mediawiki-init-start[960]: Purging caches...
machine # [  281.233014] mediawiki-init-start[960]: Done in 8.2 s.
machine # [  282.190418] systemd[1]: mediawiki-init.service: Deactivated succes.
machine # [  282.211999] systemd[1]: Finished mediawiki-init.service.
machine # [  282.229613] systemd[1]: mediawiki-init.service: Consumed 48.779s C.
machine # [  283.771716] (udev-worker)[1007]: eth1: Config file /etc/systemd/ne.
machine # [  283.782589] (udev-worker)[1007]: Network interface NamePolicy= dis.
machine # [  283.807622] (udev-worker)[1006]: Network interface NamePolicy= dis.
machine # [  285.268911] systemd[1]: Found device Virtio network device.
machine # [  285.395827] dhcpcd[762]: eth0: IAID 00:12:34:56
machine # [  285.438725] systemd[1]: Starting Address configuration of eth1...
machine # [  285.628609] dhcpcd[762]: eth0: rebinding lease of 10.0.2.15
machine # [  285.660980] dhcpcd[762]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [  287.909872] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [  288.458014] network-addresses-eth1-start[1020]: adding address 192e
machine # [  288.971001] network-addresses-eth1-start[1020]: adding address 200e
machine # [  289.051591] dhcpcd[762]: eth0: soliciting an IPv6 router
machine # [  289.557974] systemd[1]: Finished Address configuration of eth1.
machine # [  289.644478] systemd[1]: Starting Networking Setup...
machine # [  294.576717] systemd[1]: Finished Networking Setup.
machine # [  294.598777] systemd[1]: Reached target Network.
machine # [  294.661596] systemd[1]: Starting Apache HTTPD...
machine # [  294.785898] systemd[1]: Starting PHP FastCGI Process Manager servi.
machine # [  294.898448] systemd[1]: Starting Permit User Sessions...
machine # [  296.221871] systemd[1]: Found device /dev/ttyS0.
machine # [  296.281768] systemd[1]: Started backdoor.service.
machine # [  296.875775] systemd[1]: Finished Permit User Sessions.
machine # [  297.014754] systemd[1]: Started Getty on tty1.
machine # [  297.054773] systemd[1]: Reached target Login Prompts.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # connecting to host...
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 303.20 seconds)
machine: (finished: waiting for the VM to finish booting, in 303.20 seconds)
machine # [  309.023523] systemd[1]: httpd.service: Can't open PID file '/run/hy
machine # [  309.288740] php-fpm[1097]: [18-Jan-2026 12:14:42] NOTICE: systemd c
machine # [  309.622600] systemd[1]: Started Apache HTTPD.
machine # [  309.798713] php-fpm[1097]: [NOTICE] fpm is running, pid 1097
machine # [  310.076866] php-fpm[1097]: [NOTICE] ready to handle connections
machine # [  310.259608] systemd[1]: Started PHP FastCGI Process Manager servic.
machine # [  310.274987] systemd[1]: Reached target PHP FastCGI Process manager.
machine # [  310.324985] php-fpm[1097]: [NOTICE] systemd monitor interval set ts
machine # [  310.340394] systemd[1]: Reached target Multi-User System.
machine # [  310.366413] systemd[1]: Startup finished in 48.365s (kernel) + 4mi.
machine: (finished: waiting for unit phpfpm-mediawiki.service, in 314.95 second)
machine: must succeed: curl -fL http://localhost/
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Timt
machine #                                  Dload  Upload   Total   Spent    Lefd
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--0
machine #   0     0   0     0   0     0     0     0  --:--:--  0:00:48 --:--:--e
machine #   0     0   0     0   0     0     0     0  --:--:--  0:01:10 --:--:--7
machine: (finished: must succeed: curl -fL http://localhost/, in 79.53 seconds)
(finished: run the VM test script, in 394.69 seconds)
test script finished in 396.20s
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl7)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)

vde_switch: Caught signal 15, cleaning up and exiting
```
Aarch64
```
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t, debug
start all VMs
machine: starting vm
mke2fs 1.47.3 (8-Jul-2025)
qemu-system-aarch64: Could not access KVM kernel module: No such file or directory
qemu-system-aarch64: failed to initialize kvm: No such file or directory
qemu-system-aarch64: falling back to tcg
machine # Disk image does not exist, creating the virtualisation disk image...
machine: QEMU running (pid 9)
machine # Formatting '/build/vm-state-machine/tmp.slw7TMClpE', fmt=raw size=1073741824
machine # Discarding device blocks: done
(finished: start all VMs, in 0.26 seconds)
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine: waiting for unit phpfpm-mediawiki.service
machine # Filesystem UUID: 96702a9b-b8e4-4321-a401-080b05a534a0
machine: waiting for the VM to finish booting
machine # Superblock backups stored on blocks:
machine # 	32768, 98304, 163840, 229376
machine #
machine # Allocating group tables: done
machine # Writing inode tables: done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: done
machine #
machine # Virtualisation disk image created.
machine # [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x000f0510]
machine # [    0.000000] Linux version 6.12.65 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP Sun Jan 11 14:25:22 UTC 2026
machine # [    0.000000] KASLR enabled
machine # [    0.000000] random: crng init done
machine # [    0.000000] Machine model: linux,dummy-virt
machine # [    0.000000] efi: UEFI not found.
machine # [    0.000000] OF: reserved mem: Reserved memory: No reserved-memory node in the DT
machine # [    0.000000] NUMA: Faking a node at [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000] NODE_DATA(0) allocated [mem 0x7fc05780-0x7fc08ebf]
machine # [    0.000000] Zone ranges:
machine # [    0.000000]   DMA      [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000]   DMA32    empty
machine # [    0.000000]   Normal   empty
machine # [    0.000000]   Device   empty
machine # [    0.000000] Movable zone start for each node
machine # [    0.000000] Early memory node ranges
machine # [    0.000000]   node   0: [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000] Initmem setup node 0 [mem 0x0000000040000000-0x000000007fffffff]
machine # [    0.000000] cma: Reserved 32 MiB at 0x000000007ca00000 on node -1
machine # [    0.000000] psci: probing for conduit method from DT.
machine # [    0.000000] psci: PSCIv1.1 detected in firmware.
machine # [    0.000000] psci: Using standard PSCI v0.2 function IDs
machine # [    0.000000] psci: Trusted OS migration not required
machine # [    0.000000] psci: SMC Calling Convention v1.0
machine # [    0.000000] percpu: Embedded 89 pages/cpu s180376 r65536 d118632 u364544
machine # [    0.000000] Detected PIPT I-cache on CPU0
machine # [    0.000000] CPU features: detected: Address authentication (IMP DEF algorithm)
machine # [    0.000000] CPU features: detected: GIC system register CPU interface
machine # [    0.000000] CPU features: detected: HCRX_EL2 register
machine # [    0.000000] CPU features: detected: 52-bit Virtual Addressing (LPA2)
machine # [    0.000000] CPU features: detected: Spectre-v4
machine # [    0.000000] alternatives: applying boot alternatives
machine # [    0.000000] Kernel command line: console=ttyAMA0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/zii1rlxsfl0knarig0l8hjfjx5z92vsq-nixos-system-machine-test/init regInfo=/nix/store/qv9s8593npf7fiyrn14wixnrcmjz7b2p-closure-info/registration console=ttyAMA0,115200n8 console=tty0
machine # [    0.000000] Unknown kernel command line parameters "regInfo=/nix/store/qv9s8593npf7fiyrn14wixnrcmjz7b2p-closure-info/registration", will be passed to user space.
machine # [    0.000000] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
machine # [    0.000000] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
machine # [    0.000000] Fallback order for Node 0: 0
machine # [    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 262144
machine # [    0.000000] Policy zone: DMA
machine # [    0.000000] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
machine # [    0.000000] software IO TLB: SWIOTLB bounce buffer size adjusted to 1MB
machine # [    0.000000] software IO TLB: area num 1.
machine # [    0.000000] software IO TLB: mapped [mem 0x000000007c6da000-0x000000007c7da000] (1MB)
machine # [    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.000000] allocated 2097152 bytes of page_ext
machine # [    0.000000] ftrace: allocating 72352 entries in 283 pages
machine # [    0.000000] ftrace: allocated 283 pages with 5 groups
machine # [    0.000000] rcu: Hierarchical RCU implementation.
machine # [    0.000000] rcu: 	RCU event tracing is enabled.
machine # [    0.000000] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.000000] 	Rude variant of Tasks RCU enabled.
machine # [    0.000000] 	Tracing variant of Tasks RCU enabled.
machine # [    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
machine # [    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.000000] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.000000] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
machine # [    0.000000] GICv3: 256 SPIs implemented
machine # [    0.000000] GICv3: 0 Extended SPIs implemented
machine # [    0.000000] Root IRQ handler: gic_handle_irq
machine # [    0.000000] GICv3: GICv3 features: 16 PPIs
machine # [    0.000000] GICv3: GICD_CTRL.DS=1, SCR_EL3.FIQ=0
machine # [    0.000000] GICv3: CPU0: found redistributor 0 region 0:0x00000000080a0000
machine # [    0.000000] ITS [mem 0x08080000-0x0809ffff]
machine # [    0.000000] ITS@0x0000000008080000: allocated 8192 Devices @448c0000 (indirect, esz 8, psz 64K, shr 1)
machine # [    0.000000] ITS@0x0000000008080000: allocated 8192 Interrupt Collections @448d0000 (flat, esz 8, psz 64K, shr 1)
machine # [    0.000000] GICv3: using LPI property table @0x00000000448f0000
machine # [    0.000000] GICv3: CPU0: using allocated LPI pending table @0x0000000044900000
machine # [    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.000000] arch_timer: cp15 timer(s) running at 1000.00MHz (virt).
machine # [    0.000000] clocksource: arch_sys_counter: mask: 0x1fffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine # [    0.000075] sched_clock: 61 bits at 1000MHz, resolution 1ns, wraps every 4398046511103ns
machine # [    0.006484] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
machine # [    0.031099] Console: colour dummy device 80x25
machine # [    0.034646] printk: legacy console [tty0] enabled
machine # [    0.047957] Calibrating delay loop (skipped), value calculated using timer frequency.. 2000.00 BogoMIPS (lpj=4000000)
machine # [    0.048922] pid_max: default: 32768 minimum: 301
machine # [    0.054047] LSM: initializing lsm=capability,landlock,yama,bpf
machine # [    0.056990] landlock: Up and running.
machine # [    0.057183] Yama: becoming mindful.
machine # [    0.062535] LSM support for eBPF active
machine # [    0.068648] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.068898] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.137699] cacheinfo: Unable to detect cache hierarchy for CPU 0
machine # [    0.174373] rcu: Hierarchical SRCU implementation.
machine # [    0.174575] rcu: 	Max phase no-delay instances is 1000.
machine # [    0.199743] fsl-mc MSI: its@8080000 domain created
machine # [    0.203938] EFI services will not be available.
machine # [    0.207197] smp: Bringing up secondary CPUs ...
machine # [    0.208620] smp: Brought up 1 node, 1 CPU
machine # [    0.208754] SMP: Total of 1 processors activated.
machine # [    0.208845] CPU: All CPU(s) started at EL1
machine # [    0.209436] CPU features: detected: Branch Target Identification
machine # [    0.209588] CPU features: detected: 32-bit EL0 Support
machine # [    0.209659] CPU features: detected: 32-bit EL1 Support
machine # [    0.209714] CPU features: detected: ARMv8.4 Translation Table Level
machine # [    0.209788] CPU features: detected: Instruction cache invalidation not required for I/D coherence
machine # [    0.209883] CPU features: detected: Data cache clean to the PoU not required for I/D coherence
machine # [    0.210028] CPU features: detected: Common not Private translations
machine # [    0.210088] CPU features: detected: CRC32 instructions
machine # [    0.210141] CPU features: detected: Data cache clean to Point of Deep Persistence
machine # [    0.210206] CPU features: detected: Data cache clean to Point of Persistence
machine # [    0.210284] CPU features: detected: Data independent timing control (DIT)
machine # [    0.210347] CPU features: detected: E0PD
machine # [    0.210399] CPU features: detected: Enhanced Counter Virtualization
machine # [    0.210456] CPU features: detected: Enhanced Counter Virtualization (CNTPOFF)
machine # [    0.210517] CPU features: detected: Enhanced Privileged Access Never
machine # [    0.210574] CPU features: detected: Enhanced Virtualization Traps
machine # [    0.210632] CPU features: detected: Fine Grained Traps
machine # [    0.210783] CPU features: detected: Generic authentication (IMP DEF algorithm)
machine # [    0.210993] CPU features: detected: RCpc load-acquire (LDAPR)
machine # [    0.211510] CPU features: detected: 52-bit Virtual Addressing for KVM (LPA2)
machine # [    0.211583] CPU features: detected: LSE atomic instructions
machine # [    0.211647] CPU features: detected: Memory Copy and Memory Set instructions
machine # [    0.211709] CPU features: detected: Privileged Access Never
machine # [    0.211763] CPU features: detected: RAS Extension Support
machine # [    0.211816] CPU features: detected: Random Number Generator
machine # [    0.211869] CPU features: detected: Speculation barrier (SB)
machine # [    0.211924] CPU features: detected: Stage-2 Force Write-Back
machine # [    0.211983] CPU features: detected: Trap EL0 IMPLEMENTATION DEFINED functionality
machine # [    0.212049] CPU features: detected: TLB range maintenance instructions
machine # [    0.212107] CPU features: detected: WFx with timeout
machine # [    0.212209] CPU features: detected: Speculative Store Bypassing Safe (SSBS)
machine # [    0.212283] CPU features: detected: Scalable Vector Extension
machine # [    0.231846] alternatives: applying system-wide alternatives
machine # [    0.258948] CPU features: detected: Hardware dirty bit management on CPU0
machine # [    0.260404] SVE: maximum available vector length 256 bytes per vector
machine # [    0.260652] SVE: default vector length 64 bytes per vector
machine # [    0.292475] Memory: 909648K/1048576K available (23360K kernel code, 6546K rwdata, 24644K rodata, 4416K init, 1053K bss, 97756K reserved, 32768K cma-reserved)
machine # [    0.337931] devtmpfs: initialized
machine # [    0.389949] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
machine # [    0.393770] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
machine # [    0.399121] 2G module region forced by RANDOMIZE_MODULE_REGION_FULL
machine # [    0.399347] 0 pages in range for non-PLT usage
machine # [    0.399441] 509216 pages in range for PLT usage
machine # [    0.405441] pinctrl core: initialized pinctrl subsystem
machine # [    0.432317] DMI not present or invalid.
machine # [    0.462052] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.488433] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.492892] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.498401] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.499045] audit: initializing netlink subsys (disabled)
machine # [    0.505803] audit: type=2000 audit(0.412:1): state=initialized audit_enabled=0 res=1
machine # [    0.519171] thermal_sys: Registered thermal governor 'fair_share'
machine # [    0.519331] thermal_sys: Registered thermal governor 'bang_bang'
machine # [    0.519454] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.519515] thermal_sys: Registered thermal governor 'user_space'
machine # [    0.519573] thermal_sys: Registered thermal governor 'power_allocator'
machine # [    0.520602] cpuidle: using governor ladder
machine # [    0.521049] cpuidle: using governor menu
machine # [    0.528202] hw-breakpoint: found 6 breakpoint and 4 watchpoint registers.
machine # [    0.529764] ASID allocator initialised with 65536 entries
machine # [    0.546176] Serial: AMBA PL011 UART driver
machine # [    0.671181] 9000000.pl011: ttyAMA0 at MMIO 0x9000000 (irq = 13, base_baud = 0) is a PL011 rev1
machine # [    0.674418] printk: legacy console [ttyAMA0] enabled
machine # [    0.767533] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    0.768286] HugeTLB: 0 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    0.768708] HugeTLB: registered 32.0 MiB page size, pre-allocated 0 pages
machine # [    0.769119] HugeTLB: 0 KiB vmemmap can be freed for a 32.0 MiB page
machine # [    0.769511] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.769871] HugeTLB: 0 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    0.770292] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
machine # [    0.770673] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
machine # [    0.831258] fbcon: Taking over console
machine # [    0.837396] ACPI: Interpreter disabled.
machine # [    0.867177] iommu: Default domain type: Translated
machine # [    0.867626] iommu: DMA domain TLB invalidation policy: strict mode
machine # [    0.880145] SCSI subsystem initialized
machine # [    0.893853] usbcore: registered new interface driver usbfs
machine # [    0.894825] usbcore: registered new interface driver hub
machine # [    0.895520] usbcore: registered new device driver usb
machine # [    0.912844] pps_core: LinuxPPS API ver. 1 registered
machine # [    0.913406] pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
machine # [    0.914135] PTP clock support registered
machine # [    0.915613] EDAC MC: Ver: 3.0.0
machine # [    0.924371] scmi_core: SCMI protocol bus registered
machine # [    0.940433] FPGA manager framework
machine # [    0.943208] Advanced Linux Sound Architecture Driver Initialized.
machine # [    0.983107] vgaarb: loaded
machine # [    1.006863] clocksource: Switched to clocksource arch_sys_counter
machine # [    1.018171] VFS: Disk quotas dquot_6.6.0
machine # [    1.018865] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    1.027509] netfs: FS-Cache loaded
machine # [    1.034925] pnp: PnP ACPI: disabled
machine # [    1.174907] NET: Registered PF_INET protocol family
machine # [    1.180911] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    1.414088] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    1.415007] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    1.415993] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    1.417142] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    1.417892] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    1.421246] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
machine # [    1.422414] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    1.423255] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    1.426711] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    1.428199] NET: Registered PF_XDP protocol family
machine # [    1.428814] PCI: CLS 0 bytes, default 64
machine # [    1.434851] kvm [1]: HYP mode not available
machine # [    1.446032] Trying to unpack rootfs image as initramfs...
machine # [    1.872911] Initialise system trusted keyrings
machine # [    1.876174] workingset: timestamp_bits=42 max_order=18 bucket_order=0
machine # [    1.893365] squashfs: version 4.0 (2009/01/31) Phillip Lougher
machine # [    1.901842] 9p: Installing v9fs 9p2000 file system support
machine # [    2.144637] Key type asymmetric registered
machine # [    2.145202] Asymmetric key parser 'x509' registered
machine # [    2.146314] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 244)
machine # [    2.149860] io scheduler mq-deadline registered
machine # [    2.150361] io scheduler kyber registered
machine # [    2.288902] pl061_gpio 9030000.pl061: PL061 GPIO chip registered
machine # [    2.312345] ledtrig-cpu: registered to indicate activity on CPUs
machine # [    2.327935] pci-host-generic 4010000000.pcie: host bridge /pcie@10000000 ranges:
machine # [    2.337504] pci-host-generic 4010000000.pcie:       IO 0x003eff0000..0x003effffff -> 0x0000000000
machine # [    2.339319] pci-host-generic 4010000000.pcie:      MEM 0x0010000000..0x003efeffff -> 0x0010000000
machine # [    2.344438] pci-host-generic 4010000000.pcie:      MEM 0x8000000000..0xffffffffff -> 0x8000000000
machine # [    2.346023] pci-host-generic 4010000000.pcie: Memory resource size exceeds max for 32 bits
machine # [    2.347550] pci-host-generic 4010000000.pcie: ECAM at [mem 0x4010000000-0x401fffffff] for [bus 00-ff]
machine # [    2.354447] pci-host-generic 4010000000.pcie: PCI host bridge to bus 0000:00
machine # [    2.355483] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    2.361464] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
machine # [    2.361988] pci_bus 0000:00: root bus resource [mem 0x10000000-0x3efeffff]
machine # [    2.362453] pci_bus 0000:00: root bus resource [mem 0x8000000000-0xffffffffff]
machine # [    2.373682] pci 0000:00:00.0: [1b36:0008] type 00 class 0x060000 conventional PCI endpoint
machine # [    2.390807] pci 0000:00:01.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    2.392096] pci 0000:00:01.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.392629] pci 0000:00:01.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.393132] pci 0000:00:01.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.393650] pci 0000:00:01.0: ROM [mem 0x00000000-0x0003ffff pref]
machine # [    2.400464] pci 0000:00:02.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    2.401138] pci 0000:00:02.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.401537] pci 0000:00:02.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.401972] pci 0000:00:02.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.403508] pci 0000:00:03.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    2.404419] pci 0000:00:03.0: BAR 0 [io  0x0000-0x003f]
machine # [    2.404814] pci 0000:00:03.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.405274] pci 0000:00:03.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.412969] pci 0000:00:04.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    2.413622] pci 0000:00:04.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.413942] pci 0000:00:04.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.414351] pci 0000:00:04.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.422993] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    2.423696] pci 0000:00:05.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.424315] pci 0000:00:05.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.424743] pci 0000:00:05.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.426400] pci 0000:00:06.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
machine # [    2.426966] pci 0000:00:06.0: BAR 0 [io  0x0000-0x007f]
machine # [    2.427346] pci 0000:00:06.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.428079] pci 0000:00:06.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.433955] pci 0000:00:07.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    2.434555] pci 0000:00:07.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.434898] pci 0000:00:07.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.435333] pci 0000:00:07.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.436039] pci 0000:00:07.0: ROM [mem 0x00000000-0x0003ffff pref]
machine # [    2.441206] pci 0000:00:08.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
machine # [    2.441787] pci 0000:00:08.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.442193] pci 0000:00:08.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.444098] pci 0000:00:09.0: [1af4:1050] type 00 class 0x038000 conventional PCI endpoint
machine # [    2.444635] pci 0000:00:09.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.445075] pci 0000:00:09.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.455589] pci 0000:00:0a.0: [8086:24cd] type 00 class 0x0c0320 conventional PCI endpoint
machine # [    2.456715] pci 0000:00:0a.0: BAR 0 [mem 0x00000000-0x00000fff]
machine # [    2.462765] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
machine # [    2.463525] pci 0000:00:0b.0: BAR 0 [io  0x0000-0x003f]
machine # [    2.464317] pci 0000:00:0b.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.464714] pci 0000:00:0b.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.466466] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    2.467011] pci 0000:00:0c.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.467353] pci 0000:00:0c.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.468072] pci 0000:00:0c.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.476403] pci 0000:00:01.0: ROM [mem 0x10000000-0x1003ffff pref]: assigned
machine # [    2.477222] pci 0000:00:07.0: ROM [mem 0x10040000-0x1007ffff pref]: assigned
machine # [    2.477841] pci 0000:00:01.0: BAR 4 [mem 0x8000000000-0x8000003fff 64bit pref]: assigned
machine # [    2.478547] pci 0000:00:02.0: BAR 4 [mem 0x8000004000-0x8000007fff 64bit pref]: assigned
machine # [    2.479155] pci 0000:00:03.0: BAR 4 [mem 0x8000008000-0x800000bfff 64bit pref]: assigned
machine # [    2.480072] pci 0000:00:04.0: BAR 4 [mem 0x800000c000-0x800000ffff 64bit pref]: assigned
machine # [    2.480735] pci 0000:00:05.0: BAR 4 [mem 0x8000010000-0x8000013fff 64bit pref]: assigned
machine # [    2.481463] pci 0000:00:06.0: BAR 4 [mem 0x8000014000-0x8000017fff 64bit pref]: assigned
machine # [    2.482061] pci 0000:00:07.0: BAR 4 [mem 0x8000018000-0x800001bfff 64bit pref]: assigned
machine # [    2.482664] pci 0000:00:08.0: BAR 4 [mem 0x800001c000-0x800001ffff 64bit pref]: assigned
machine # [    2.483442] pci 0000:00:09.0: BAR 4 [mem 0x8000020000-0x8000023fff 64bit pref]: assigned
machine # [    2.484369] pci 0000:00:0b.0: BAR 4 [mem 0x8000024000-0x8000027fff 64bit pref]: assigned
machine # [    2.485075] pci 0000:00:0c.0: BAR 4 [mem 0x8000028000-0x800002bfff 64bit pref]: assigned
machine # [    2.485636] pci 0000:00:01.0: BAR 1 [mem 0x10080000-0x10080fff]: assigned
machine # [    2.486137] pci 0000:00:02.0: BAR 1 [mem 0x10081000-0x10081fff]: assigned
machine # [    2.486591] pci 0000:00:03.0: BAR 1 [mem 0x10082000-0x10082fff]: assigned
machine # [    2.487090] pci 0000:00:04.0: BAR 1 [mem 0x10083000-0x10083fff]: assigned
machine # [    2.487659] pci 0000:00:05.0: BAR 1 [mem 0x10084000-0x10084fff]: assigned
machine # [    2.488330] pci 0000:00:06.0: BAR 1 [mem 0x10085000-0x10085fff]: assigned
machine # [    2.488787] pci 0000:00:07.0: BAR 1 [mem 0x10086000-0x10086fff]: assigned
machine # [    2.489300] pci 0000:00:08.0: BAR 1 [mem 0x10087000-0x10087fff]: assigned
machine # [    2.489786] pci 0000:00:09.0: BAR 1 [mem 0x10088000-0x10088fff]: assigned
machine # [    2.490318] pci 0000:00:0a.0: BAR 0 [mem 0x10089000-0x10089fff]: assigned
machine # [    2.490819] pci 0000:00:0b.0: BAR 1 [mem 0x1008a000-0x1008afff]: assigned
machine # [    2.491348] pci 0000:00:0c.0: BAR 1 [mem 0x1008b000-0x1008bfff]: assigned
machine # [    2.492194] pci 0000:00:06.0: BAR 0 [io  0x1000-0x107f]: assigned
machine # [    2.492786] pci 0000:00:03.0: BAR 0 [io  0x1080-0x10bf]: assigned
machine # [    2.493296] pci 0000:00:0b.0: BAR 0 [io  0x10c0-0x10ff]: assigned
machine # [    2.493772] pci 0000:00:01.0: BAR 0 [io  0x1100-0x111f]: assigned
machine # [    2.494260] pci 0000:00:02.0: BAR 0 [io  0x1120-0x113f]: assigned
machine # [    2.494706] pci 0000:00:04.0: BAR 0 [io  0x1140-0x115f]: assigned
machine # [    2.495160] pci 0000:00:05.0: BAR 0 [io  0x1160-0x117f]: assigned
machine # [    2.495663] pci 0000:00:07.0: BAR 0 [io  0x1180-0x119f]: assigned
machine # [    2.496368] pci 0000:00:0c.0: BAR 0 [io  0x11a0-0x11bf]: assigned
machine # [    2.497417] pci_bus 0000:00: resource 4 [io  0x0000-0xffff]
machine # [    2.497871] pci_bus 0000:00: resource 5 [mem 0x10000000-0x3efeffff]
machine # [    2.498306] pci_bus 0000:00: resource 6 [mem 0x8000000000-0xffffffffff]
machine # [    2.529105] pci 0000:00:0a.0: enabling device (0000 -> 0002)
machine # [    2.828531] virtio-pci 0000:00:01.0: enabling device (0000 -> 0003)
machine # [    2.845542] virtio-pci 0000:00:02.0: enabling device (0000 -> 0003)
machine # [    2.855450] virtio-pci 0000:00:03.0: enabling device (0000 -> 0003)
machine # [    2.862819] virtio-pci 0000:00:04.0: enabling device (0000 -> 0003)
machine # [    2.876435] virtio-pci 0000:00:05.0: enabling device (0000 -> 0003)
machine # [    2.879568] virtio-pci 0000:00:06.0: enabling device (0000 -> 0003)
machine # [    2.891366] virtio-pci 0000:00:07.0: enabling device (0000 -> 0003)
machine # [    2.905577] virtio-pci 0000:00:08.0: enabling device (0000 -> 0002)
machine # [    2.913674] virtio-pci 0000:00:09.0: enabling device (0000 -> 0002)
machine # [    2.921494] virtio-pci 0000:00:0b.0: enabling device (0000 -> 0003)
machine # [    2.929624] virtio-pci 0000:00:0c.0: enabling device (0000 -> 0003)
machine # [    3.036993] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    3.083555] msm_serial: driver initialized
machine # [    3.096281] SuperH (H)SCI(F) driver initialized
machine # [    3.097604] STM32 USART driver initialized
machine # [    3.315371] loop: module loaded
machine # [    3.321722] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [    3.338464] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    3.403998] megasas: 07.727.03.00-rc1
machine # [    3.437783] physmap-flash 0.flash: physmap platform flash device: [mem 0x00000000-0x03ffffff]
machine # [    3.445943] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    3.447371] Intel/Sharp Extended Query Table at 0x0031
machine # [    3.455299] Using buffer write method
machine # [    3.460776] physmap-flash 0.flash: physmap platform flash device: [mem 0x04000000-0x07ffffff]
machine # [    3.464017] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    3.472208] Intel/Sharp Extended Query Table at 0x0031
machine # [    3.474043] Using buffer write method
machine # [    3.474698] Concatenating MTD devices:
machine # [    3.474976] (0): "0.flash"
machine # [    3.475148] (1): "0.flash"
machine # [    3.475383] into device "0.flash"
machine # [    3.488143] Freeing initrd memory: 10684K
machine # [    3.541981] tun: Universal TUN/TAP device driver, 1.6
machine # [    3.573193] thunder_xcv, ver 1.0
machine # [    3.573897] thunder_bgx, ver 1.0
machine # [    3.574500] nicpf, ver 1.0
machine # [    3.581639] hns3: Hisilicon Ethernet Network Driver for Hip08 Family - version
machine # [    3.582071] hns3: Copyright (c) 2017 Huawei Corporation.
machine # [    3.583195] hclge is initializing
machine # [    3.584057] e1000: Intel(R) PRO/1000 Network Driver
machine # [    3.584445] e1000: Copyright (c) 1999-2006 Intel Corporation.
machine # [    3.585146] e1000e: Intel(R) PRO/1000 Network Driver
machine # [    3.585508] e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
machine # [    3.586104] igb: Intel(R) Gigabit Ethernet Network Driver
machine # [    3.586455] igb: Copyright (c) 2007-2014 Intel Corporation.
machine # [    3.587114] igbvf: Intel(R) Gigabit Virtual Function Network Driver
machine # [    3.587544] igbvf: Copyright (c) 2009 - 2012 Intel Corporation.
machine # [    3.589919] sky2: driver version 1.30
machine # [    3.611030] ehci-pci 0000:00:0a.0: EHCI Host Controller
machine # [    3.615472] usbcore: registered new interface driver usb-storage
machine # [    3.616771] ehci-pci 0000:00:0a.0: new USB bus registered, assigned bus number 1
machine # [    3.621466] usbcore: registered new interface driver usbserial_generic
machine # [    3.622393] usbserial: USB Serial support registered for generic
machine # [    3.626048] ehci-pci 0000:00:0a.0: irq 15, io mem 0x10089000
machine # [    3.636290] ehci-pci 0000:00:0a.0: USB 2.0 started, EHCI 1.00
machine # [    3.666410] hub 1-0:1.0: USB hub found
machine # [    3.669328] rtc-pl031 9010000.pl031: registered as rtc0
machine # [    3.671113] rtc-pl031 9010000.pl031: setting system clock to 2026-01-18T11:10:23 UTC (1768734623)
machine # [    3.673053] hub 1-0:1.0: 6 ports detected
machine # [    3.689356] i2c_dev: i2c /dev entries driver
machine # [    3.730119] sdhci: Secure Digital Host Controller Interface driver
machine # [    3.730584] sdhci: Copyright(c) Pierre Ossman
machine # [    3.734587] Synopsys Designware Multimedia Card Interface Driver
machine # [    3.739424] sdhci-pltfm: SDHCI platform and OF driver helper
machine # [    3.755552] hid: raw HID events driver (C) Jiri Kosina
machine # [    3.761523] usbcore: registered new interface driver usbhid
machine # [    3.761947] usbhid: USB HID core driver
machine # [    3.779614] hw perfevents: enabled with armv8_pmuv3 PMU driver, 7 (0,8000003f) counters available
machine # [    3.811482] drop_monitor: Initializing network drop monitor service
machine # [    3.814882] NET: Registered PF_INET6 protocol family
machine # [    3.845460] Segment Routing with IPv6
machine # [    3.846330] In-situ OAM (IOAM) with IPv6
machine # [    3.848467] NET: Registered PF_PACKET protocol family
machine # [    3.853381] 9pnet: Installing 9P2000 support
machine # [    3.865058] Key type dns_resolver registered
machine # [    3.953153] usb 1-1: new high-speed USB device number 2 using ehci-pci
machine # [    3.975190] registered taskstats version 1
machine # [    3.980684] Loading compiled-in X.509 certificates
machine # [    4.113561] Demotion targets for Node 0: null
machine # [    4.117587] Key type .fscrypt registered
machine # [    4.117948] Key type fscrypt-provisioning registered
machine # [    4.147718] input: gpio-keys as /devices/platform/gpio-keys/input/input0
machine # [    4.176777] input: QEMU QEMU USB Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input1
machine # [    4.251172] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v1.11 Keyboard [QEMU QEMU USB Keyboard] on usb-0000:00:0a.0-1/input0
machine # [    4.278396] clk: Disabling unused clocks
machine # [    4.279063] PM: genpd: Disabling unused power domains
machine # [    4.280128] ALSA device list:
machine # [    4.280704]   No soundcards found.
machine # [    4.381774] Freeing unused kernel memory: 4416K
machine # [    4.384810] Run /init as init process
machine # [    4.436533] usb 1-2: new high-speed USB device number 3 using ehci-pci
machine # [    4.631045] input: QEMU QEMU USB Tablet as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-2/1-2:1.0/0003:0627:0001.0002/input/input2
machine # [    4.642627] hid-generic 0003:0627:0001.0002: input,hidraw1: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:0a.0-2/input0
machine # [    5.721725] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
machine # [    6.050308] [drm] pci: virtio-gpu-pci detected at 0000:00:09.0
machine # [    6.052156] [drm] features: -virgl +edid -resource_blob -host_visible
machine # [    6.052235] [drm] features: -context_init
machine # [    6.057398] [drm] number of scanouts: 1
machine # [    6.057843] [drm] number of cap sets: 0
machine # [    6.082771] [drm] Initialized virtio_gpu 0.1.0 for 0000:00:09.0 on minor 0
machine # [    6.161269] Console: switching to colour frame buffer device 160x50
machine # [    6.189418] virtio-pci 0000:00:09.0: [drm] fb0: virtio_gpudrmfb frame buffer device
machine # [   17.664259] EXT4-fs (vda): mounted filesystem 96702a9b-b8e4-4321-a401-080b05a534a0 r/w with ordered data mode. Quota mode: none.
machine # [   23.772935] EXT4-fs (vda): re-mounted 96702a9b-b8e4-4321-a401-080b05a534a0.
machine # [   23.815784] booting system configuration /nix/store/zii1rlxsfl0knarig0l8hjfjx5z92vsq-nixos-system-machine-test
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   49.439545] systemd[1]: systemd 258.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
machine # [   49.460403] systemd[1]: Detected virtualization qemu.
machine # [   49.469982] systemd[1]: Detected architecture arm64.
machine # [   49.481176] systemd[1]: Detected first boot.
machine # [   49.547435] systemd[1]: Initializing machine ID from random generator.
machine # [   49.609589] systemd[1]: Hostname set to <machine>.
machine # [   52.667476] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine # [   56.830011] systemd[1]: Applying preset policy.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   64.924706] systemd[1]: Populated /etc with preset unit settings.
machine # [   72.489521] systemd[1]: Queued start job for default target Multi-User System.
machine # [   72.933945] systemd[1]: Created slice Slice /system/getty.
machine # [   72.975205] systemd[1]: Created slice Slice /system/modprobe.
machine # [   73.012225] systemd[1]: Created slice PHP FastCGI Process Manager Slice.
machine # [   73.048067] systemd[1]: Created slice User and Session Slice.
machine # [   73.067135] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [   73.080415] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [   73.093756] systemd[1]: Expecting device /dev/hvc0...
machine # [   73.107653] systemd[1]: Expecting device /dev/ttyAMA0...
machine # [   73.119311] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [   73.130957] systemd[1]: Reached target Local Encrypted Volumes.
machine # [   73.142836] systemd[1]: Reached target Virtual Machines and Containers.
machine # [   73.154024] systemd[1]: Reached target Path Units.
machine # [   73.164570] systemd[1]: Reached target Remote File Systems.
machine # [   73.174907] systemd[1]: Reached target Slice Units.
machine # [   73.185836] systemd[1]: Reached target Swaps.
machine # [   73.269964] systemd[1]: Listening on Process Core Dump Socket.
machine # [   73.326478] systemd[1]: Listening on Credential Encryption/Decryption.
machine # [   73.354016] systemd[1]: Listening on Journal Audit Socket.
machine # [   73.369486] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [   73.384621] systemd[1]: Listening on Journal Sockets.
machine # [   73.403168] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [   73.414443] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [   73.429992] systemd[1]: Listening on udev Control Socket.
machine # [   73.443637] systemd[1]: Listening on udev Kernel Socket.
machine # [   73.581814] systemd[1]: Mounting Huge Pages File System...
machine # [   73.767432] systemd[1]: Mounting POSIX Message Queue File System...
machine # [   74.027525] systemd[1]: Mounting Kernel Debug File System...
machine # [   74.342619] systemd[1]: Mounting Kernel Trace File System...
machine # [   74.807568] systemd[1]: Starting Create List of Static Device Nodes...
machine # [   75.324973] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
machine # [   75.378088] systemd[1]: Load Kernel Module configfs was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!configfs).
machine # [   75.646981] systemd[1]: Mounting Kernel Configuration File System...
machine # [   75.694944] systemd[1]: Load Kernel Module drm was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!drm).
machine # [   75.725945] systemd[1]: Load Kernel Module efi_pstore was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!efi_pstore).
machine # [   75.955533] systemd[1]: Starting Load Kernel Module fuse...
machine # [   75.987667] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
machine # [   76.021913] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
machine # [   76.442532] systemd[1]: Starting Journal Service...
machine # [   76.643127] systemd[1]: Starting Load Kernel Modules...
machine # [   76.865150] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [   77.053963] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [   77.075354] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [   77.258991] systemd[1]: Starting Coldplug All udev Devices...
machine # [   77.546627] systemd[1]: Mounted Huge Pages File System.
machine # [   77.579484] systemd[1]: Mounted POSIX Message Queue File System.
machine # [   77.624919] systemd[1]: Mounted Kernel Debug File System.
machine # [   77.655580] systemd[1]: Mounted Kernel Trace File System.
machine # [   77.754119] systemd[1]: Finished Create List of Static Device Nodes.
machine # [   77.806727] systemd[1]: Mounted Kernel Configuration File System.
machine # [   78.009068] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [   80.645779] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
machine # [   80.702980] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
machine # [   81.156120] EXT4-fs (vda): re-mounted 96702a9b-b8e4-4321-a401-080b05a534a0.
machine # [   81.401400] systemd[1]: Finished Load Kernel Modules.
machine # [   81.581757] systemd[1]: Starting Firewall...
machine # [   81.744910] systemd[1]: Starting Apply Kernel Variables...
machine # [   81.818392] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [   81.858009] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [   82.031345] systemd[1]: Starting Load/Save OS Random Seed...
machine # [   82.052998] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [   82.710936] fuse: init (API version 7.41)
machine # [   83.002256] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [   83.050035] systemd[1]: Finished Load Kernel Module fuse.
machine # [   83.213452] systemd[1]: Mounting FUSE Control File System...
machine # [   83.849494] systemd[1]: Mounted FUSE Control File System.
machine # [   84.206048] systemd-journald[382]: Collecting audit messages is enabled.
machine # [   85.844949] systemd[1]: Finished Load/Save OS Random Seed.
machine # [   85.877191] systemd[1]: Reached target First Boot Complete.
machine # [   86.394760] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [   86.733970] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [   87.204593] systemd[1]: Finished Apply Kernel Variables.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   90.715001] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [   91.402480] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [   91.498969] systemd[1]: Reached target Preparation for Local File Systems.
machine # [   91.644940] systemd[1]: Mounting /run/wrappers...
machine # [   91.806381] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [   93.110714] systemd[1]: Mounted /run/wrappers.
machine # [   93.146568] systemd[1]: Reached target Local File Systems.
machine # [   93.246003] systemd[1]: Listening on Boot Entries Service Socket.
machine # [   93.417510] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [   93.433841] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
machine # [   93.613073] systemd[1]: Starting Save Transient machine-id to Disk...
machine # [   96.229046] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [   96.371149] systemd[1]: Finished Save Transient machine-id to Disk.
machine # [   99.485428] systemd[1]: Started Journal Service.
machine # [   99.521903] systemd-modules-load[383]: Module 'atkbd' is built in
machine # [   99.643678] systemd-modules-load[383]: Module 'loop' is built in
machine # [   99.905615] systemd-oomd[384]: No swap; memory pressure usage will be degraded
machine # [  100.122248] systemd-udevd[412]: Using default interface naming scheme 'v258'.
machine # [  100.302980] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [  102.957921] systemd-journald[382]: Received client request to flush runtime journal.
machine # [  105.723592] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [  105.898563] systemd[1]: Starting Create System Files and Directories...
machine # [  108.463122] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [  113.790600] systemd[1]: Finished Create System Files and Directories.
machine # [  113.945467] systemd[1]: Starting Rebuild Journal Catalog...
machine # [  114.079608] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [  117.678965] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  121.631055] systemd[1]: Finished Rebuild Journal Catalog.
machine # [  121.681578] systemd[1]: Starting Update is Completed...
machine # [  124.297527] systemd[1]: Finished Update is Completed.
machine # [  127.047072] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [  127.079295] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [  127.103304] systemd[1]: suid-sgid-wrappers.service: Consumed 4.523s CPU time, 5.5M memory peak.
machine # [  135.031441] systemd[1]: Finished Firewall.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  152.937807] systemd[1]: Finished Coldplug All udev Devices.
machine # [  152.943191] systemd[1]: Reached target System Initialization.
machine # [  152.974431] systemd[1]: Started Discard unused filesystem blocks once a week.
machine # [  153.002167] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [  153.019426] systemd[1]: Reached target Timer Units.
machine # [  153.046117] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [  153.055115] systemd[1]: Listening on Nix Daemon Socket.
machine # [  153.071211] systemd[1]: Listening on Hostname Service Socket.
machine # [  153.090336] systemd[1]: Reached target Socket Units.
machine # [  153.118728] systemd[1]: Reached target Basic System.
machine # [  153.134512] systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [  153.254452] systemd[1]: Starting mediawiki-init.service...
machine # [  153.385577] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [  153.549581] systemd[1]: Started Reset console on configuration changes.
machine # [  153.659837] systemd[1]: Starting resolvconf update...
machine # [  153.840025] systemd[1]: Starting D-Bus System Message Bus...
machine # [  157.287164] systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [  158.769934] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [  158.822723] systemd[1]: Reached target Host and Network Name Lookups.
machine # [  159.003519] nsncd[618]: Jan 18 11:12:58.453 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [  159.036097] systemd[1]: Reached target User and Group Name Lookups.
machine # [  159.090720] systemd[1]: Starting User Login Management...
machine # [  160.019367] dbus-daemon[621]: dbus[621]: Unknown username "systemd-timesync" in message bus configuration file
machine # [  161.335132] systemd[1]: Started D-Bus System Message Bus.
machine # [  164.363902] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [  164.455616] systemd[1]: Stopping Host and Network Name Lookups...
machine # [  164.527565] systemd[1]: Stopped target User and Group Name Lookups.
machine # [  164.574103] systemd[1]: Stopping User and Group Name Lookups...
machine # [  164.684590] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [  164.763419] systemd[1]: nscd.service: Deactivated successfully.
machine # [  164.819105] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [  165.025093] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [  167.763802] systemd-logind[640]: New seat seat0.
machine # [  168.110471] systemd[1]: Started User Login Management.
machine # [  168.178223] systemd[1]: Starting linger-users.service...
machine # [  168.486147] nsncd[682]: Jan 18 11:13:08.234 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [  168.519472] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [  168.571283] systemd[1]: Reached target Host and Network Name Lookups.
machine # [  168.617247] systemd[1]: Reached target User and Group Name Lookups.
machine # [  169.982523] systemd[1]: Finished resolvconf update.
machine # [  170.038941] systemd[1]: Reached target Preparation for Network.
machine # [  170.158437] systemd[1]: Starting DHCP Client...
machine # [  170.317356] systemd[1]: linger-users.service: Deactivated successfully.
machine # [  170.361183] systemd[1]: Finished linger-users.service.
machine # [  178.205627] dhcpcd[715]: dhcpcd-10.2.4 starting
machine # [  178.575473] dhcpcd[728]: dev: loaded udev
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  179.517726] 8021q: 802.1Q VLAN Support v1.8
machine # [  180.756529] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [  181.210122] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [  181.230191] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [  181.284452] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [  181.305725] cfg80211: failed to load regulatory.db
machine # [  184.446155] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [  184.414149] dhcpcd[728]: eth0: waiting for carrier
machine # [  184.427927] dhcpcd[728]: eth0: carrier acquired
machine # [  184.917742] dhcpcd[728]: DUID 00:01:00:01:30:ff:7c:d4:52:54:00:12:34:56
machine # [  184.935397] dhcpcd[728]: eth0: IAID 00:12:34:56
machine # [  184.959449] dhcpcd[728]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [  185.010759] dhcpcd[728]: eth0: soliciting a DHCP lease
machine # [  185.089042] dhcpcd[728]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [  185.128880] dhcpcd[728]: eth0: probing address 10.0.2.15/24
machine # [  186.619909] dhcpcd[728]: eth0: soliciting an IPv6 router
machine # [  186.642789] dhcpcd[728]: eth0: Router Advertisement from fe80::2
machine # [  186.674702] dhcpcd[728]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [  186.698774] dhcpcd[728]: eth0: adding route to fec0::/64
machine # [  186.714932] dhcpcd[728]: eth0: adding default route via fe80::2
machine # [  192.751436] dhcpcd[728]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [  192.781196] dhcpcd[728]: eth0: adding route to 10.0.2.0/24
machine # [  192.794854] dhcpcd[728]: eth0: adding default route via 10.0.2.2
machine # [  200.993191] systemd[1]: Started DHCP Client.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  245.083178] mediawiki-init-start[824]: PHP 8.3.29 is installed.
machine # [  245.118192] mediawiki-init-start[824]: ICU 73.2 is installed (supports Unicode 15.0.0).
machine # [  246.934975] mediawiki-init-start[824]: Warning: Could not find APCu. Object caching is not enabled.
machine # [  247.433361] mediawiki-init-start[824]: GNU diff3 text comparison utility not found. You can ignore this for now, but might run into edit conflicts more frequently.
machine # [  247.495974] mediawiki-init-start[824]: Found GD graphics library built-in. Image thumbnailing will be enabled if you enable uploads.
machine # [  247.559248] mediawiki-init-start[824]: Git version control software not found. You can ignore this for now. Note Special:Version will not display commit hashes.
machine # [  247.605072] mediawiki-init-start[824]: Using server name "http://localhost".
machine # [  247.644023] mediawiki-init-start[824]: Using server URL "http://localhost/".
machine # [  247.706227] mediawiki-init-start[824]: Warning: Your default directory for uploads (/nix/store/6f6xn42ra9p5q0n5g53lyvgb31yssya4-mediawiki-full-1.45.0/share/mediawiki/images/) is not checked for vulnerability to arbitrary script execution during the CLI install.
machine # [  249.679969] mediawiki-init-start[824]: Warning: Because of a connection error, it was not possibly to verify that images in your uploads directory, respond with the HTTP header X-Content-Type-Options: nosniff to protect browsers from potentially unsafe files. It is highly recommended to configure appropriate response headers on your webserver before enabling uploads.
machine # [  249.703810] mediawiki-init-start[824]: The environment has been checked. You can install MediaWiki.
machine # [  250.189132] mediawiki-init-start[824]: Including extensions... done
machine # [  251.089849] mediawiki-init-start[824]: Setting up database... done
machine # [  254.631416] mediawiki-init-start[824]: Creating tables... done
machine # [  255.041367] mediawiki-init-start[824]: Creating search index... done
machine # [  255.221170] mediawiki-init-start[824]: Initializing statistics... done
machine # [  255.434310] mediawiki-init-start[824]: Populating default interwiki table... done
machine # [  255.760071] mediawiki-init-start[824]: Prevent running unneeded updates... done
machine # [  265.535992] mediawiki-init-start[824]: Restoring MediaWiki services... done
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  275.039373] mediawiki-init-start[824]: Creating main page with default content... done
machine # [  276.865607] mediawiki-init-start[824]: Creating administrator user account... done
machine # [  276.886498] mediawiki-init-start[824]: Database was successfully set up
machine # [  277.092037] mediawiki-init-start[824]: MediaWiki has been successfully installed. You can now visit <http://localhost/> to view your wiki. If you have questions, check out our frequently asked questions list: <https://www.mediawiki.org/wiki/Special:MyLanguage/Manual:FAQ> or use one of the support forums linked on that page.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  300.923623] mediawiki-init-start[900]: MediaWiki 1.45.0 Updater
machine # [  300.961694] mediawiki-init-start[900]: Skipping checking whether external dependencies are up to date, proceed at your own risk
machine # [  302.382316] mediawiki-init-start[900]: Going to run database updates for mediawiki
machine # [  302.398918] mediawiki-init-start[900]: Using SQLite file: '/var/lib/mediawiki/data/mediawiki.sqlite'
machine # [  302.415831] mediawiki-init-start[900]: Depending on the size of your database this may take a while!
machine # [  302.662152] mediawiki-init-start[900]: ...user_autocreate_serial table already exists.
machine # [  303.235815] mediawiki-init-start[900]: Modifying ir_ipb_id field of table ipblocks_restrictions...done.
machine # [  303.390277] mediawiki-init-start[900]: ...ipblocks table does not exist, skipping modify field patch.
machine # [  303.745258] mediawiki-init-start[900]: Modifying user_editcount field of table user...done.
machine # [  303.805413] mediawiki-init-start[900]: Running MigrateRevisionActorTemp...
machine # [  303.873502] mediawiki-init-start[900]: revision_actor_temp does not exist, so nothing to do.
machine # [  303.914542] mediawiki-init-start[900]: done.
machine # [  303.926997] mediawiki-init-start[900]: ...revision_actor_temp doesn't exist.
machine # [  303.942936] mediawiki-init-start[900]: Running UpdateRestrictions...
machine # [  304.006165] mediawiki-init-start[900]: Migration is not needed.
machine # [  304.044748] mediawiki-init-start[900]: done.
machine # [  304.049848] mediawiki-init-start[900]: ...page table does not contain page_restrictions field.
machine # [  304.121376] mediawiki-init-start[900]: Running migrateLinksTable.php on templatelinks...
machine # [  304.157599] mediawiki-init-start[900]: Old fields don't exist. There is no need to run this script
machine # [  304.197369] mediawiki-init-start[900]: done.
machine # [  304.214201] mediawiki-init-start[900]: ...tl_namespace field does not exist in templatelinks table, skipping modify field patch.
machine # [  304.226526] mediawiki-init-start[900]: ...templatelinks table does not contain tl_title field.
machine # [  304.246841] mediawiki-init-start[900]: ...have el_to_path field in externallinks table.
machine # [  304.454766] mediawiki-init-start[900]: Adding user_is_temp field to table user...done.
machine # [  304.466713] mediawiki-init-start[900]: Running MigrateRevisionCommentTemp...
machine # [  304.485065] mediawiki-init-start[900]: revision_comment_temp does not exist, so nothing to do.
machine # [  304.523267] mediawiki-init-start[900]: done.
machine # [  304.536755] mediawiki-init-start[900]: ...revision_comment_temp doesn't exist.
machine # [  304.546332] mediawiki-init-start[900]: Running MigrateExternallinks...
machine # [  304.593070] mediawiki-init-start[900]: Old fields don't exist. There is no need to run this script
machine # [  304.626563] mediawiki-init-start[900]: done.
machine # [  304.653354] mediawiki-init-start[900]: ...el_to field does not exist in externallinks table, skipping modify field patch.
machine # [  304.666036] mediawiki-init-start[900]: ...have pl_target_id field in pagelinks table.
machine # [  304.677959] mediawiki-init-start[900]: ...externallinks table does not contain el_to field.
machine # [  304.685939] mediawiki-init-start[900]: Running FixInconsistentRedirects...
machine # [  304.728604] mediawiki-init-start[900]: Fixing inconsistent redirects ...
machine # [  304.745143] mediawiki-init-start[900]: Estimated redirect page count: 0
machine # [  304.762587] mediawiki-init-start[900]: 0/0
machine # [  304.773890] mediawiki-init-start[900]: Done, updated 0 of 0 rows.
machine # [  304.809546] mediawiki-init-start[900]: done.
machine # [  305.158168] mediawiki-init-start[900]: Modifying img_size field of table image...done.
machine # [  305.641757] mediawiki-init-start[900]: Modifying fa_size field of table filearchive...done.
machine # [  306.037339] mediawiki-init-start[900]: Modifying oi_size field of table oldimage...done.
machine # [  306.398242] mediawiki-init-start[900]: Modifying us_size field of table uploadstash...done.
machine # [  306.457139] mediawiki-init-start[900]: ...have uas_year field in user_autocreate_serial table.
machine # [  306.477406] mediawiki-init-start[900]: ...block_target table already exists.
machine # [  306.493334] mediawiki-init-start[900]: ...cl_collation_ext key doesn't exist.
machine # [  306.501745] mediawiki-init-start[900]: Running PopulateUserIsTemp...
machine # [  306.575938] mediawiki-init-start[900]: done.
machine # [  306.639210] mediawiki-init-start[900]: ...site_type key doesn't exist.
machine # [  306.654652] mediawiki-init-start[900]: ...iwl_prefix_from_title key doesn't exist.
machine # [  306.674908] mediawiki-init-start[900]: Running migrateLinksTable.php on pagelinks...
machine # [  306.687755] mediawiki-init-start[900]: Old fields don't exist. There is no need to run this script
machine # [  306.713085] mediawiki-init-start[900]: done.
machine # [  307.135773] mediawiki-init-start[900]: Modifying rev_id field of table revision...done.
machine # [  307.647676] mediawiki-init-start[900]: Modifying ct_rc_id field of table change_tag...done.
machine # [  307.662447] mediawiki-init-start[900]: Running MigrateBlocks...
machine # [  307.749740] mediawiki-init-start[900]: No ipblocks table, skipping migration to block_target.
machine # [  307.791138] mediawiki-init-start[900]: done.
machine # [  307.817535] mediawiki-init-start[900]: ...ipblocks doesn't exist.
machine # [  307.828056] mediawiki-init-start[900]: ...pagelinks table does not contain pl_title field.
machine # [  307.838703] mediawiki-init-start[900]: ...file table already exists.
machine # [  307.874034] mediawiki-init-start[900]: ...have cl_target_id field in categorylinks table.
machine # [  307.886586] mediawiki-init-start[900]: ...collation table already exists.
machine # [  307.898434] mediawiki-init-start[900]: ...module_deps doesn't exist.
machine # [  307.915446] mediawiki-init-start[900]: ...existencelinks table already exists.
machine # [  307.930957] mediawiki-init-start[900]: Running FixWrongPasswordPrefixes...
machine # [  308.101307] mediawiki-init-start[900]: Wrongly prefixed user password hashes, if present, have been fixed.
machine # [  308.155955] mediawiki-init-start[900]: done.
machine # [  308.179892] mediawiki-init-start[900]: ...index cl_timestamp_id already set on categorylinks table.
machine # [  308.218738] mediawiki-init-start[900]: Running migrateLinksTable.php on categorylinks...
machine # [  308.227359] mediawiki-init-start[900]: Old fields don't exist. There is no need to run this script
machine # [  308.273220] mediawiki-init-start[900]: done.
machine # [  308.377459] mediawiki-init-start[900]: Running updateCollation.php --only-migrate-normalization...
machine # [  308.487236] mediawiki-init-start[900]: The cl_collation column appears to already be normalized. Skipping.
machine # [  308.553852] mediawiki-init-start[900]: done.
machine # [  308.585311] mediawiki-init-start[900]: ...primary key already set on categorylinks table.
machine # [  308.662072] mediawiki-init-start[900]: ...index rc_source_name_timestamp already set on recentchanges table.
machine # [  308.676900] mediawiki-init-start[900]: ...index rc_name_source_patrolled_timestamp already set on recentchanges table.
machine # [  308.684112] mediawiki-init-start[900]: ...recentchanges table does not contain rc_new field.
machine # [  308.696102] mediawiki-init-start[900]: ...categorylinks table does not contain cl_to field.
machine # [  308.725833] mediawiki-init-start[900]: Updating category collations...
machine # [  308.822826] mediawiki-init-start[900]: Selecting next 100 pages from cl_from = 0... processing... 0 done.
machine # [  308.835786] mediawiki-init-start[900]: 0 rows processed
machine # [  308.847798] mediawiki-init-start[900]: ...done.
machine # [  308.894335] mediawiki-init-start[900]: ...site_stats is populated...done.
machine # [  309.750263] mediawiki-init-start[900]: Checking existence of old default messages...done.
machine # [  309.814360] mediawiki-init-start[900]: Adding empty categories with description pages...
machine # [  309.829110] mediawiki-init-start[900]: Removing empty categories without description pages...
machine # [  309.853003] mediawiki-init-start[900]: Category cleanup complete.
machine # [  309.933072] mediawiki-init-start[900]: Fixing log entries with log_title starting with 'User:#'
machine # [  309.951628] mediawiki-init-start[900]: done.
machine # [  316.442511] mediawiki-init-start[900]: Purging caches...
machine # [  316.468922] mediawiki-init-start[900]: Done in 8.7 s.
machine # [  317.594902] systemd[1]: mediawiki-init.service: Deactivated successfully.
machine # [  317.611204] systemd[1]: Finished mediawiki-init.service.
machine # [  317.631651] systemd[1]: mediawiki-init.service: Consumed 47.908s CPU time, 105M memory peak, 7.3M written to disk, 100B incoming IP traffic, 140B outgoing IP traffic.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  332.019269] systemd[1]: Found device /dev/hvc0.
machine # [  338.454822] (udev-worker)[998]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [  338.471122] (udev-worker)[998]: Network interface NamePolicy= disabled on kernel command line.
machine # [  338.502781] (udev-worker)[997]: Network interface NamePolicy= disabled on kernel command line.
machine # [  340.127766] dhcpcd[728]: eth0: IAID 00:12:34:56
machine # [  340.313912] systemd[1]: Found device Virtio network device.
machine # [  340.347721] dhcpcd[728]: eth0: rebinding lease of 10.0.2.15
machine # [  340.387274] dhcpcd[728]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [  340.451323] systemd[1]: Starting Address configuration of eth1...
machine # [  343.133661] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [  343.591804] dhcpcd[728]: eth0: soliciting an IPv6 router
machine # [  343.675416] network-addresses-eth1-start[1010]: adding address 192.168.1.1/24... done
machine # [  344.069458] network-addresses-eth1-start[1010]: adding address 2001:db8:1::1/64... done
machine # [  344.763321] systemd[1]: Finished Address configuration of eth1.
machine # [  344.865474] systemd[1]: Starting Networking Setup...
machine # [  350.678328] systemd[1]: Finished Networking Setup.
machine # [  350.721972] systemd[1]: Reached target Network.
machine # [  350.805520] systemd[1]: Starting Apache HTTPD...
machine # [  350.963129] systemd[1]: Starting PHP FastCGI Process Manager service for pool mediawiki...
machine # [  351.126355] systemd[1]: Starting Permit User Sessions...
machine # [  352.926544] systemd[1]: Found device /dev/ttyAMA0.
machine # [  353.029413] systemd[1]: Started backdoor.service.
machine # [  353.730070] systemd[1]: Finished Permit User Sessions.
machine # [  354.043745] systemd[1]: Started Getty on tty1.
machine # [  354.107319] systemd[1]: Reached target Login Prompts.
machine # connecting to host...
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 359.16 seconds)
machine: (finished: waiting for the VM to finish booting, in 359.16 seconds)
machine # [  368.190308] php-fpm[1086]: [18-Jan-2026 11:16:28] NOTICE: systemd watchdog configured to 7.5sec
machine # [  369.062621] php-fpm[1086]: [NOTICE] fpm is running, pid 1086
machine # [  369.372059] systemd[1]: httpd.service: Can't open PID file '/run/httpd/httpd.pid' (yet?) after start: No such file or directory
machine # [  369.455131] php-fpm[1086]: [NOTICE] ready to handle connections
machine # [  369.497171] systemd[1]: Started PHP FastCGI Process Manager service for pool mediawiki.
machine # [  369.539474] systemd[1]: Reached target PHP FastCGI Process manager pools target.
machine # [  369.551604] php-fpm[1086]: [NOTICE] systemd monitor interval set to 7500ms
machine # [  369.915299] systemd[1]: Started Apache HTTPD.
machine # [  370.005634] systemd[1]: Reached target Multi-User System.
machine # [  370.027359] systemd[1]: Startup finished in 48.137s (kernel) + 5min 21.866s (userspace) = 6min 10.003s.
machine: (finished: waiting for unit phpfpm-mediawiki.service, in 373.57 seconds)
machine: must succeed: curl -fL http://localhost/
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:02 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:03 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:04 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:05 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:06 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:07 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:08 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:09 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:10 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:11 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:12 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:13 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:14 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:15 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:16 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:17 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:18 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:19 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:20 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:21 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:22 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:23 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:24 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:25 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:25 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:26 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:28 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:29 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:30 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:31 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:32 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:33 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:34 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:35 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:36 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:37 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:38 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:39 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:40 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:41 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:42 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:43 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:44 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:45 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:46 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:47 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:48 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:49 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:49 --:--:--     0
machine #   0     0   0     0   0     0     0     0  --:--:--  0:00:50 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:51 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:52 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:53 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:54 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:55 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:56 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:57 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:58 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:59 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:00 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:01 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:02 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:03 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:04 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:05 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:06 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:07 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:08 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:09 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:10 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:11 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:12 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:13 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:14 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:15 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:16 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:17 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:18 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:18 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:19 --:--:--     0100 36202   0 36202   0     0   448     0  --:--:--  0:01:20 --:--:--  9486
machine: (finished: must succeed: curl -fL http://localhost/, in 82.47 seconds)
(finished: run the VM test script, in 456.30 seconds)
test script finished in 457.87s
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)
```
