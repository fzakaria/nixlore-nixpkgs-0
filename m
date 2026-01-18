From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sun, 18 Jan 2026 00:40:36 +0000
Message-ID: <480468.c3764536664@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#issuecomment-3764536664
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just attempted to build the test on my `aarch64-linux` VPS, and that also failed:
```console
building '/nix/store/0kj1jvb5kcj27mv4hjnq0jl5q0v3nzss-vm-test-run-mediawiki-sqlite.drv'...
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
machine: QEMU running (pid 9)
(finished: start all VMs, in 0.75 seconds)
machine: waiting for unit phpfpm-mediawiki.service
machine # Disk image does not exist, creating the virtualisation disk image...
machine # Formatting '/build/vm-state-machine/tmp.ThWBOaiyjT', fmt=raw size=1073741824
machine # Discarding device blocks: done         
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: d1936a83-08b1-4305-8af5-e8d2913e817f
machine # Superblock backups stored on blocks:
machine #       32768, 98304, 163840, 229376
machine # 
machine # Allocating group tables: done
machine # Writing inode tables: done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: done
machine: waiting for the VM to finish booting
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
machine # [    0.000000] rcu:   RCU event tracing is enabled.
machine # [    0.000000] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.000000]        Rude variant of Tasks RCU enabled.
machine # [    0.000000]        Tracing variant of Tasks RCU enabled.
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
machine # [    0.000000] GICv3: using LPI property table @0x00000000448e0000
machine # [    0.000000] GICv3: CPU0: using allocated LPI pending table @0x0000000044900000
machine # [    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.000000] arch_timer: cp15 timer(s) running at 1000.00MHz (virt).
machine # [    0.000000] clocksource: arch_sys_counter: mask: 0x1fffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine # [    0.000099] sched_clock: 61 bits at 1000MHz, resolution 1ns, wraps every 4398046511103ns
machine # [    0.005513] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
machine # [    0.035344] Console: colour dummy device 80x25
machine # [    0.040117] printk: legacy console [tty0] enabled
machine # [    0.055835] Calibrating delay loop (skipped), value calculated using timer frequency.. 2000.00 BogoMIPS (lpj=4000000)
machine # [    0.057534] pid_max: default: 32768 minimum: 301
machine # [    0.064617] LSM: initializing lsm=capability,landlock,yama,bpf
machine # [    0.068091] landlock: Up and running.
machine # [    0.068270] Yama: becoming mindful.
machine # [    0.072035] LSM support for eBPF active
machine # [    0.079928] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.080244] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.163714] cacheinfo: Unable to detect cache hierarchy for CPU 0
machine # [    0.209980] rcu: Hierarchical SRCU implementation.
machine # [    0.210265] rcu:   Max phase no-delay instances is 1000.
machine # [    0.237018] fsl-mc MSI: its@8080000 domain created
machine # [    0.242205] EFI services will not be available.
machine # [    0.245766] smp: Bringing up secondary CPUs ...
machine # [    0.247732] smp: Brought up 1 node, 1 CPU
machine # [    0.247899] SMP: Total of 1 processors activated.
machine # [    0.247999] CPU: All CPU(s) started at EL1
machine # [    0.248706] CPU features: detected: Branch Target Identification
machine # [    0.248867] CPU features: detected: 32-bit EL0 Support
machine # [    0.248959] CPU features: detected: 32-bit EL1 Support
machine # [    0.249025] CPU features: detected: ARMv8.4 Translation Table Level
machine # [    0.249106] CPU features: detected: Instruction cache invalidation not required for I/D coherence
machine # [    0.249201] CPU features: detected: Data cache clean to the PoU not required for I/D coherence
machine # [    0.249397] CPU features: detected: Common not Private translations
machine # [    0.249468] CPU features: detected: CRC32 instructions
machine # [    0.249523] CPU features: detected: Data cache clean to Point of Deep Persistence
machine # [    0.249590] CPU features: detected: Data cache clean to Point of Persistence
machine # [    0.249651] CPU features: detected: Data independent timing control (DIT)
machine # [    0.249711] CPU features: detected: E0PD
machine # [    0.249758] CPU features: detected: Enhanced Counter Virtualization
machine # [    0.249815] CPU features: detected: Enhanced Counter Virtualization (CNTPOFF)
machine # [    0.249876] CPU features: detected: Enhanced Privileged Access Never
machine # [    0.249934] CPU features: detected: Enhanced Virtualization Traps
machine # [    0.249992] CPU features: detected: Fine Grained Traps
machine # [    0.250213] CPU features: detected: Generic authentication (IMP DEF algorithm)
machine # [    0.250447] CPU features: detected: RCpc load-acquire (LDAPR)
machine # [    0.250980] CPU features: detected: 52-bit Virtual Addressing for KVM (LPA2)
machine # [    0.251079] CPU features: detected: LSE atomic instructions
machine # [    0.251136] CPU features: detected: Memory Copy and Memory Set instructions
machine # [    0.251197] CPU features: detected: Privileged Access Never
machine # [    0.251252] CPU features: detected: RAS Extension Support
machine # [    0.251307] CPU features: detected: Random Number Generator
machine # [    0.251422] CPU features: detected: Speculation barrier (SB)
machine # [    0.251486] CPU features: detected: Stage-2 Force Write-Back
machine # [    0.251546] CPU features: detected: Trap EL0 IMPLEMENTATION DEFINED functionality
machine # [    0.251614] CPU features: detected: TLB range maintenance instructions
machine # [    0.251673] CPU features: detected: WFx with timeout
machine # [    0.251800] CPU features: detected: Speculative Store Bypassing Safe (SSBS)
machine # [    0.251871] CPU features: detected: Scalable Vector Extension
machine # [    0.281183] alternatives: applying system-wide alternatives
machine # [    0.311179] CPU features: detected: Hardware dirty bit management on CPU0
machine # [    0.312901] SVE: maximum available vector length 256 bytes per vector
machine # [    0.313146] SVE: default vector length 64 bytes per vector
machine # [    0.352294] Memory: 909672K/1048576K available (23360K kernel code, 6546K rwdata, 24644K rodata, 4416K init, 1053K bss, 97756K reserved, 32768K cma-reserved)
machine # [    0.407104] devtmpfs: initialized
machine # [    0.470412] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
machine # [    0.471712] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
machine # [    0.479413] 2G module region forced by RANDOMIZE_MODULE_REGION_FULL
machine # [    0.479669] 0 pages in range for non-PLT usage
machine # [    0.479786] 509216 pages in range for PLT usage
machine # [    0.487058] pinctrl core: initialized pinctrl subsystem
machine # [    0.516598] DMI not present or invalid.
machine # [    0.556960] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.588162] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.592825] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.599544] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.600578] audit: initializing netlink subsys (disabled)
machine # [    0.605808] audit: type=2000 audit(0.488:1): state=initialized audit_enabled=0 res=1
machine # [    0.624455] thermal_sys: Registered thermal governor 'fair_share'
machine # [    0.624597] thermal_sys: Registered thermal governor 'bang_bang'
machine # [    0.624725] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.624791] thermal_sys: Registered thermal governor 'user_space'
machine # [    0.624852] thermal_sys: Registered thermal governor 'power_allocator'
machine # [    0.626336] cpuidle: using governor ladder
machine # [    0.626897] cpuidle: using governor menu
machine # [    0.631953] hw-breakpoint: found 6 breakpoint and 4 watchpoint registers.
machine # [    0.633181] ASID allocator initialised with 65536 entries
machine # [    0.653122] Serial: AMBA PL011 UART driver
machine # [    0.796192] 9000000.pl011: ttyAMA0 at MMIO 0x9000000 (irq = 13, base_baud = 0) is a PL011 rev1
machine # [    0.799777] printk: legacy console [ttyAMA0] enabled
machine # [    0.909386] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    0.909972] HugeTLB: 0 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    0.910456] HugeTLB: registered 32.0 MiB page size, pre-allocated 0 pages
machine # [    0.910845] HugeTLB: 0 KiB vmemmap can be freed for a 32.0 MiB page
machine # [    0.911228] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.911633] HugeTLB: 0 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    0.912049] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
machine # [    0.912764] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
machine # [    0.990840] fbcon: Taking over console
machine # [    0.992602] ACPI: Interpreter disabled.
machine # [    1.034921] iommu: Default domain type: Translated
machine # [    1.035419] iommu: DMA domain TLB invalidation policy: strict mode
machine # [    1.047222] SCSI subsystem initialized
machine # [    1.062152] usbcore: registered new interface driver usbfs
machine # [    1.063290] usbcore: registered new interface driver hub
machine # [    1.064394] usbcore: registered new device driver usb
machine # [    1.077487] pps_core: LinuxPPS API ver. 1 registered
machine # [    1.077918] pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
machine # [    1.078637] PTP clock support registered
machine # [    1.079827] EDAC MC: Ver: 3.0.0
machine # [    1.094929] scmi_core: SCMI protocol bus registered
machine # [    1.109253] FPGA manager framework
machine # [    1.117658] Advanced Linux Sound Architecture Driver Initialized.
machine # [    1.166924] vgaarb: loaded
machine # [    1.185545] clocksource: Switched to clocksource arch_sys_counter
machine # [    1.246035] VFS: Disk quotas dquot_6.6.0
machine # [    1.246867] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    1.255304] netfs: FS-Cache loaded
machine # [    1.259030] pnp: PnP ACPI: disabled
machine # [    1.338939] NET: Registered PF_INET protocol family
machine # [    1.342512] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    1.607832] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    1.609096] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    1.609904] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    1.611123] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    1.611919] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    1.615693] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
machine # [    1.617546] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    1.618612] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    1.622965] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    1.624606] NET: Registered PF_XDP protocol family
machine # [    1.625310] PCI: CLS 0 bytes, default 64
machine # [    1.635625] Trying to unpack rootfs image as initramfs...
machine # [    1.639686] kvm [1]: HYP mode not available
machine # [    2.123660] Initialise system trusted keyrings
machine # [    2.133124] workingset: timestamp_bits=42 max_order=18 bucket_order=0
machine # [    2.153184] squashfs: version 4.0 (2009/01/31) Phillip Lougher
machine # [    2.160145] 9p: Installing v9fs 9p2000 file system support
machine # [    2.420666] Key type asymmetric registered
machine # [    2.421459] Asymmetric key parser 'x509' registered
machine # [    2.422923] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 244)
machine # [    2.429714] io scheduler mq-deadline registered
machine # [    2.430461] io scheduler kyber registered
machine # [    2.589579] pl061_gpio 9030000.pl061: PL061 GPIO chip registered
machine # [    2.616935] ledtrig-cpu: registered to indicate activity on CPUs
machine # [    2.644515] pci-host-generic 4010000000.pcie: host bridge /pcie@10000000 ranges:
machine # [    2.646647] pci-host-generic 4010000000.pcie:       IO 0x003eff0000..0x003effffff -> 0x0000000000
machine # [    2.652971] pci-host-generic 4010000000.pcie:      MEM 0x0010000000..0x003efeffff -> 0x0010000000
machine # [    2.653806] pci-host-generic 4010000000.pcie:      MEM 0x8000000000..0xffffffffff -> 0x8000000000
machine # [    2.655634] pci-host-generic 4010000000.pcie: Memory resource size exceeds max for 32 bits
machine # [    2.661218] pci-host-generic 4010000000.pcie: ECAM at [mem 0x4010000000-0x401fffffff] for [bus 00-ff]
machine # [    2.672478] pci-host-generic 4010000000.pcie: PCI host bridge to bus 0000:00
machine # [    2.677622] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    2.678346] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
machine # [    2.678966] pci_bus 0000:00: root bus resource [mem 0x10000000-0x3efeffff]
machine # [    2.679401] pci_bus 0000:00: root bus resource [mem 0x8000000000-0xffffffffff]
machine # [    2.697724] pci 0000:00:00.0: [1b36:0008] type 00 class 0x060000 conventional PCI endpoint
machine # [    2.711670] pci 0000:00:01.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    2.713259] pci 0000:00:01.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.713939] pci 0000:00:01.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.714660] pci 0000:00:01.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.715276] pci 0000:00:01.0: ROM [mem 0x00000000-0x0003ffff pref]
machine # [    2.725697] pci 0000:00:02.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    2.726461] pci 0000:00:02.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.726811] pci 0000:00:02.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.727233] pci 0000:00:02.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.733493] pci 0000:00:03.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    2.734220] pci 0000:00:03.0: BAR 0 [io  0x0000-0x003f]
machine # [    2.734610] pci 0000:00:03.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.735040] pci 0000:00:03.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.741312] pci 0000:00:04.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    2.742044] pci 0000:00:04.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.742453] pci 0000:00:04.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.742860] pci 0000:00:04.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.749473] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    2.750166] pci 0000:00:05.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.750547] pci 0000:00:05.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.750966] pci 0000:00:05.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.759268] pci 0000:00:06.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
machine # [    2.760228] pci 0000:00:06.0: BAR 0 [io  0x0000-0x007f]
machine # [    2.760628] pci 0000:00:06.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.761003] pci 0000:00:06.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.762724] pci 0000:00:07.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    2.763477] pci 0000:00:07.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.764234] pci 0000:00:07.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.764819] pci 0000:00:07.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.765342] pci 0000:00:07.0: ROM [mem 0x00000000-0x0003ffff pref]
machine # [    2.771304] pci 0000:00:08.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
machine # [    2.772449] pci 0000:00:08.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.772935] pci 0000:00:08.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.778987] pci 0000:00:09.0: [1af4:1050] type 00 class 0x038000 conventional PCI endpoint
machine # [    2.779719] pci 0000:00:09.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.780501] pci 0000:00:09.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.788133] pci 0000:00:0a.0: [8086:24cd] type 00 class 0x0c0320 conventional PCI endpoint
machine # [    2.788848] pci 0000:00:0a.0: BAR 0 [mem 0x00000000-0x00000fff]
machine # [    2.790686] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
machine # [    2.791460] pci 0000:00:0b.0: BAR 0 [io  0x0000-0x003f]
machine # [    2.791825] pci 0000:00:0b.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.792577] pci 0000:00:0b.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.798508] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    2.799158] pci 0000:00:0c.0: BAR 0 [io  0x0000-0x001f]
machine # [    2.799508] pci 0000:00:0c.0: BAR 1 [mem 0x00000000-0x00000fff]
machine # [    2.799890] pci 0000:00:0c.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
machine # [    2.812697] pci 0000:00:01.0: ROM [mem 0x10000000-0x1003ffff pref]: assigned
machine # [    2.813655] pci 0000:00:07.0: ROM [mem 0x10040000-0x1007ffff pref]: assigned
machine # [    2.814324] pci 0000:00:01.0: BAR 4 [mem 0x8000000000-0x8000003fff 64bit pref]: assigned
machine # [    2.815146] pci 0000:00:02.0: BAR 4 [mem 0x8000004000-0x8000007fff 64bit pref]: assigned
machine # [    2.815797] pci 0000:00:03.0: BAR 4 [mem 0x8000008000-0x800000bfff 64bit pref]: assigned
machine # [    2.816824] pci 0000:00:04.0: BAR 4 [mem 0x800000c000-0x800000ffff 64bit pref]: assigned
machine # [    2.817501] pci 0000:00:05.0: BAR 4 [mem 0x8000010000-0x8000013fff 64bit pref]: assigned
machine # [    2.818110] pci 0000:00:06.0: BAR 4 [mem 0x8000014000-0x8000017fff 64bit pref]: assigned
machine # [    2.818750] pci 0000:00:07.0: BAR 4 [mem 0x8000018000-0x800001bfff 64bit pref]: assigned
machine # [    2.819513] pci 0000:00:08.0: BAR 4 [mem 0x800001c000-0x800001ffff 64bit pref]: assigned
machine # [    2.820470] pci 0000:00:09.0: BAR 4 [mem 0x8000020000-0x8000023fff 64bit pref]: assigned
machine # [    2.821086] pci 0000:00:0b.0: BAR 4 [mem 0x8000024000-0x8000027fff 64bit pref]: assigned
machine # [    2.821832] pci 0000:00:0c.0: BAR 4 [mem 0x8000028000-0x800002bfff 64bit pref]: assigned
machine # [    2.822480] pci 0000:00:01.0: BAR 1 [mem 0x10080000-0x10080fff]: assigned
machine # [    2.823020] pci 0000:00:02.0: BAR 1 [mem 0x10081000-0x10081fff]: assigned
machine # [    2.823597] pci 0000:00:03.0: BAR 1 [mem 0x10082000-0x10082fff]: assigned
machine # [    2.824572] pci 0000:00:04.0: BAR 1 [mem 0x10083000-0x10083fff]: assigned
machine # [    2.825106] pci 0000:00:05.0: BAR 1 [mem 0x10084000-0x10084fff]: assigned
machine # [    2.825597] pci 0000:00:06.0: BAR 1 [mem 0x10085000-0x10085fff]: assigned
machine # [    2.826161] pci 0000:00:07.0: BAR 1 [mem 0x10086000-0x10086fff]: assigned
machine # [    2.826768] pci 0000:00:08.0: BAR 1 [mem 0x10087000-0x10087fff]: assigned
machine # [    2.827269] pci 0000:00:09.0: BAR 1 [mem 0x10088000-0x10088fff]: assigned
machine # [    2.827788] pci 0000:00:0a.0: BAR 0 [mem 0x10089000-0x10089fff]: assigned
machine # [    2.828605] pci 0000:00:0b.0: BAR 1 [mem 0x1008a000-0x1008afff]: assigned
machine # [    2.829109] pci 0000:00:0c.0: BAR 1 [mem 0x1008b000-0x1008bfff]: assigned
machine # [    2.829784] pci 0000:00:06.0: BAR 0 [io  0x1000-0x107f]: assigned
machine # [    2.830423] pci 0000:00:03.0: BAR 0 [io  0x1080-0x10bf]: assigned
machine # [    2.830955] pci 0000:00:0b.0: BAR 0 [io  0x10c0-0x10ff]: assigned
machine # [    2.831437] pci 0000:00:01.0: BAR 0 [io  0x1100-0x111f]: assigned
machine # [    2.831833] pci 0000:00:02.0: BAR 0 [io  0x1120-0x113f]: assigned
machine # [    2.832670] pci 0000:00:04.0: BAR 0 [io  0x1140-0x115f]: assigned
machine # [    2.833114] pci 0000:00:05.0: BAR 0 [io  0x1160-0x117f]: assigned
machine # [    2.833527] pci 0000:00:07.0: BAR 0 [io  0x1180-0x119f]: assigned
machine # [    2.834010] pci 0000:00:0c.0: BAR 0 [io  0x11a0-0x11bf]: assigned
machine # [    2.835109] pci_bus 0000:00: resource 4 [io  0x0000-0xffff]
machine # [    2.835679] pci_bus 0000:00: resource 5 [mem 0x10000000-0x3efeffff]
machine # [    2.836423] pci_bus 0000:00: resource 6 [mem 0x8000000000-0xffffffffff]
machine # [    2.866918] pci 0000:00:0a.0: enabling device (0000 -> 0002)
machine # [    3.237593] virtio-pci 0000:00:01.0: enabling device (0000 -> 0003)
machine # [    3.254887] virtio-pci 0000:00:02.0: enabling device (0000 -> 0003)
machine # [    3.262828] virtio-pci 0000:00:03.0: enabling device (0000 -> 0003)
machine # [    3.276077] virtio-pci 0000:00:04.0: enabling device (0000 -> 0003)
machine # [    3.285688] virtio-pci 0000:00:05.0: enabling device (0000 -> 0003)
machine # [    3.296597] virtio-pci 0000:00:06.0: enabling device (0000 -> 0003)
machine # [    3.306303] virtio-pci 0000:00:07.0: enabling device (0000 -> 0003)
machine # [    3.310279] virtio-pci 0000:00:08.0: enabling device (0000 -> 0002)
machine # [    3.325302] virtio-pci 0000:00:09.0: enabling device (0000 -> 0002)
machine # [    3.334227] virtio-pci 0000:00:0b.0: enabling device (0000 -> 0003)
machine # [    3.342619] virtio-pci 0000:00:0c.0: enabling device (0000 -> 0003)
machine # [    3.458043] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    3.522180] msm_serial: driver initialized
machine # [    3.524859] SuperH (H)SCI(F) driver initialized
machine # [    3.526046] STM32 USART driver initialized
machine # [    3.787562] loop: module loaded
machine # [    3.793145] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [    3.811860] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    3.891621] megasas: 07.727.03.00-rc1
machine # [    3.921987] physmap-flash 0.flash: physmap platform flash device: [mem 0x00000000-0x03ffffff]
machine # [    3.937145] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    3.938805] Intel/Sharp Extended Query Table at 0x0031
machine # [    3.942185] Using buffer write method
machine # [    3.950463] physmap-flash 0.flash: physmap platform flash device: [mem 0x04000000-0x07ffffff]
machine # [    3.957512] 0.flash: Found 2 x16 devices at 0x0 in 32-bit bank. Manufacturer ID 0x000000 Chip ID 0x000000
machine # [    3.958372] Intel/Sharp Extended Query Table at 0x0031
machine # [    3.962815] Using buffer write method
machine # [    3.970806] Concatenating MTD devices:
machine # [    3.971205] (0): "0.flash"
machine # [    3.971484] (1): "0.flash"
machine # [    3.971713] into device "0.flash"
machine # [    4.081750] Freeing initrd memory: 10684K
machine # [    4.138964] tun: Universal TUN/TAP device driver, 1.6
machine # [    4.173325] thunder_xcv, ver 1.0
machine # [    4.174326] thunder_bgx, ver 1.0
machine # [    4.175172] nicpf, ver 1.0
machine # [    4.183330] hns3: Hisilicon Ethernet Network Driver for Hip08 Family - version
machine # [    4.183891] hns3: Copyright (c) 2017 Huawei Corporation.
machine # [    4.185616] hclge is initializing
machine # [    4.186511] e1000: Intel(R) PRO/1000 Network Driver
machine # [    4.186903] e1000: Copyright (c) 1999-2006 Intel Corporation.
machine # [    4.188179] e1000e: Intel(R) PRO/1000 Network Driver
machine # [    4.188604] e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
machine # [    4.189415] igb: Intel(R) Gigabit Ethernet Network Driver
machine # [    4.189829] igb: Copyright (c) 2007-2014 Intel Corporation.
machine # [    4.190931] igbvf: Intel(R) Gigabit Virtual Function Network Driver
machine # [    4.191446] igbvf: Copyright (c) 2009 - 2012 Intel Corporation.
machine # [    4.194738] sky2: driver version 1.30
machine # [    4.219865] ehci-pci 0000:00:0a.0: EHCI Host Controller
machine # [    4.224991] ehci-pci 0000:00:0a.0: new USB bus registered, assigned bus number 1
machine # [    4.230466] usbcore: registered new interface driver usb-storage
machine # [    4.236855] usbcore: registered new interface driver usbserial_generic
machine # [    4.238156] usbserial: USB Serial support registered for generic
machine # [    4.240595] ehci-pci 0000:00:0a.0: irq 15, io mem 0x10089000
machine # [    4.252579] ehci-pci 0000:00:0a.0: USB 2.0 started, EHCI 1.00
machine # [    4.283772] rtc-pl031 9010000.pl031: registered as rtc0
machine # [    4.287603] hub 1-0:1.0: USB hub found
machine # [    4.289833] rtc-pl031 9010000.pl031: setting system clock to 2026-01-17T23:19:12 UTC (1768691952)
machine # [    4.293787] hub 1-0:1.0: 6 ports detected
machine # [    4.303834] i2c_dev: i2c /dev entries driver
machine # [    4.354767] sdhci: Secure Digital Host Controller Interface driver
machine # [    4.355311] sdhci: Copyright(c) Pierre Ossman
machine # [    4.361541] Synopsys Designware Multimedia Card Interface Driver
machine # [    4.367104] sdhci-pltfm: SDHCI platform and OF driver helper
machine # [    4.385414] hid: raw HID events driver (C) Jiri Kosina
machine # [    4.391535] usbcore: registered new interface driver usbhid
machine # [    4.392523] usbhid: USB HID core driver
machine # [    4.412856] hw perfevents: enabled with armv8_pmuv3 PMU driver, 7 (0,8000003f) counters available
machine # [    4.451218] drop_monitor: Initializing network drop monitor service
machine # [    4.455034] NET: Registered PF_INET6 protocol family
machine # [    4.488949] Segment Routing with IPv6
machine # [    4.490099] In-situ OAM (IOAM) with IPv6
machine # [    4.491845] NET: Registered PF_PACKET protocol family
machine # [    4.495627] 9pnet: Installing 9P2000 support
machine # [    4.511335] Key type dns_resolver registered
machine # [    4.568929] usb 1-1: new high-speed USB device number 2 using ehci-pci
machine # [    4.633868] registered taskstats version 1
machine # [    4.639609] Loading compiled-in X.509 certificates
machine # [    4.800395] input: QEMU QEMU USB Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input0
machine # [    4.825487] Demotion targets for Node 0: null
machine # [    4.829806] Key type .fscrypt registered
machine # [    4.830257] Key type fscrypt-provisioning registered
machine # [    4.858865] input: gpio-keys as /devices/platform/gpio-keys/input/input1
machine # [    4.873313] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v1.11 Keyboard [QEMU QEMU USB Keyboard] on usb-0000:00:0a.0-1/input0
machine # [    4.978739] clk: Disabling unused clocks
machine # [    4.979622] PM: genpd: Disabling unused power domains
machine # [    4.981413] ALSA device list:
machine # [    4.981985]   No soundcards found.
machine # [    5.012403] usb 1-2: new high-speed USB device number 3 using ehci-pci
machine # [    5.090382] Freeing unused kernel memory: 4416K
machine # [    5.094334] Run /init as init process
machine # [    5.217672] input: QEMU QEMU USB Tablet as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-2/1-2:1.0/0003:0627:0001.0002/input/input2
machine # [    5.226331] hid-generic 0003:0627:0001.0002: input,hidraw1: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:0a.0-2/input0
machine # [    6.597220] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
machine # [    6.976254] [drm] pci: virtio-gpu-pci detected at 0000:00:09.0
machine # [    6.978232] [drm] features: -virgl +edid -resource_blob -host_visible
machine # [    6.978308] [drm] features: -context_init
machine # [    6.985026] [drm] number of scanouts: 1
machine # [    6.985497] [drm] number of cap sets: 0
machine # [    7.015649] [drm] Initialized virtio_gpu 0.1.0 for 0000:00:09.0 on minor 0
machine # [    7.118917] Console: switching to colour frame buffer device 160x50
machine # [    7.147177] virtio-pci 0000:00:09.0: [drm] fb0: virtio_gpudrmfb frame buffer device
machine # [   19.796330] EXT4-fs (vda): mounted filesystem d1936a83-08b1-4305-8af5-e8d2913e817f r/w with ordered data mode. Quota mode: none.
machine # [   26.022872] EXT4-fs (vda): re-mounted d1936a83-08b1-4305-8af5-e8d2913e817f.
machine # [   26.070785] booting system configuration /nix/store/zii1rlxsfl0knarig0l8hjfjx5z92vsq-nixos-system-machine-test
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   53.247625] systemd[1]: systemd 258.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
machine # [   53.272990] systemd[1]: Detected virtualization qemu.
machine # [   53.284244] systemd[1]: Detected architecture arm64.
machine # [   53.295672] systemd[1]: Detected first boot.
machine # [   53.362053] systemd[1]: Initializing machine ID from random generator.
machine # [   53.425189] systemd[1]: Hostname set to <machine>.
machine # [   56.895521] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   61.325226] systemd[1]: Applying preset policy.
machine # [   69.375761] systemd[1]: Populated /etc with preset unit settings.
machine # [   76.350025] systemd[1]: Queued start job for default target Multi-User System.
machine # [   76.807857] systemd[1]: Created slice Slice /system/getty.
machine # [   76.848900] systemd[1]: Created slice Slice /system/modprobe.
machine # [   76.882519] systemd[1]: Created slice PHP FastCGI Process Manager Slice.
machine # [   76.916472] systemd[1]: Created slice User and Session Slice.
machine # [   76.937112] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [   76.949957] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [   76.963697] systemd[1]: Expecting device /dev/hvc0...
machine # [   76.974110] systemd[1]: Expecting device /dev/ttyAMA0...
machine # [   76.983818] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [   76.995005] systemd[1]: Reached target Local Encrypted Volumes.
machine # [   77.006282] systemd[1]: Reached target Virtual Machines and Containers.
machine # [   77.017106] systemd[1]: Reached target Path Units.
machine # [   77.027470] systemd[1]: Reached target Remote File Systems.
machine # [   77.038771] systemd[1]: Reached target Slice Units.
machine # [   77.049279] systemd[1]: Reached target Swaps.
machine # [   77.127825] systemd[1]: Listening on Process Core Dump Socket.
machine # [   77.179494] systemd[1]: Listening on Credential Encryption/Decryption.
machine # [   77.207415] systemd[1]: Listening on Journal Audit Socket.
machine # [   77.223685] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [   77.239043] systemd[1]: Listening on Journal Sockets.
machine # [   77.259265] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [   77.270908] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [   77.287164] systemd[1]: Listening on udev Control Socket.
machine # [   77.300638] systemd[1]: Listening on udev Kernel Socket.
machine # [   77.445339] systemd[1]: Mounting Huge Pages File System...
machine # [   77.615344] systemd[1]: Mounting POSIX Message Queue File System...
machine # [   77.831429] systemd[1]: Mounting Kernel Debug File System...
machine # [   78.130378] systemd[1]: Mounting Kernel Trace File System...
machine # [   78.602807] systemd[1]: Starting Create List of Static Device Nodes...
machine # [   79.064414] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
machine # [   79.119034] systemd[1]: Load Kernel Module configfs was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!configfs).
machine # [   79.462718] systemd[1]: Mounting Kernel Configuration File System...
machine # [   79.513565] systemd[1]: Load Kernel Module drm was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!drm).
machine # [   79.547248] systemd[1]: Load Kernel Module efi_pstore was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!efi_pstore).
machine # [   79.806410] systemd[1]: Starting Load Kernel Module fuse...
machine # [   79.839702] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
machine # [   79.870601] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
machine # [   80.256981] systemd[1]: Starting Journal Service...
machine # [   80.427433] systemd[1]: Starting Load Kernel Modules...
machine # [   80.638755] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [   80.806542] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [   80.829513] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [   80.990496] systemd[1]: Starting Coldplug All udev Devices...
machine # [   81.261557] systemd[1]: Mounted Huge Pages File System.
machine # [   81.301134] systemd[1]: Mounted POSIX Message Queue File System.
machine # [   81.337808] systemd[1]: Mounted Kernel Debug File System.
machine # [   81.371912] systemd[1]: Mounted Kernel Trace File System.
machine # [   81.463199] systemd[1]: Finished Create List of Static Device Nodes.
machine # [   81.517682] systemd[1]: Mounted Kernel Configuration File System.
machine # [   81.729527] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [   84.628836] EXT4-fs (vda): re-mounted d1936a83-08b1-4305-8af5-e8d2913e817f.
machine # [   84.793283] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
machine # [   84.837718] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
machine # [   84.978010] systemd[1]: Finished Load Kernel Modules.
machine # [   85.149494] systemd[1]: Starting Firewall...
machine # [   85.317715] systemd[1]: Starting Apply Kernel Variables...
machine # [   85.378843] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [   85.411386] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [   85.605723] systemd[1]: Starting Load/Save OS Random Seed...
machine # [   85.629310] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [   86.532325] fuse: init (API version 7.41)
machine # [   86.858931] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [   86.906157] systemd[1]: Finished Load Kernel Module fuse.
machine # [   87.067181] systemd[1]: Mounting FUSE Control File System...
machine # [   87.737179] systemd[1]: Mounted FUSE Control File System.
machine # [   88.023460] systemd-journald[382]: Collecting audit messages is enabled.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [   89.603287] systemd[1]: Finished Load/Save OS Random Seed.
machine # [   89.642176] systemd[1]: Reached target First Boot Complete.
machine # [   90.222996] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [   90.603151] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [   91.077429] systemd[1]: Finished Apply Kernel Variables.
machine # [   94.323066] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [   95.034611] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [   95.107500] systemd[1]: Reached target Preparation for Local File Systems.
machine # [   95.262636] systemd[1]: Mounting /run/wrappers...
machine # [   95.423983] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [   96.699619] systemd[1]: Mounted /run/wrappers.
machine # [   96.729483] systemd[1]: Reached target Local File Systems.
machine # [   96.821254] systemd[1]: Listening on Boot Entries Service Socket.
machine # [   96.974324] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [   96.999447] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
machine # [   97.158763] systemd[1]: Starting Save Transient machine-id to Disk...
machine # [   99.858258] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [  100.034046] systemd[1]: Finished Save Transient machine-id to Disk.
machine # [  102.983665] systemd[1]: Started Journal Service.
machine # [  102.953859] systemd-modules-load[383]: Module 'atkbd' is built in
machine # [  103.041341] systemd-modules-load[383]: Module 'loop' is built in
machine # [  103.291869] systemd-oomd[384]: No swap; memory pressure usage will be degraded
machine # [  103.497392] systemd-udevd[412]: Using default interface naming scheme 'v258'.
machine # [  103.666280] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [  106.109772] systemd-journald[382]: Received client request to flush runtime journal.
machine # [  108.643842] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [  108.745555] systemd[1]: Starting Create System Files and Directories...
machine # [  111.207243] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [  116.382381] systemd[1]: Finished Create System Files and Directories.
machine # [  116.517431] systemd[1]: Starting Rebuild Journal Catalog...
machine # [  116.659777] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  120.399142] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [  124.162802] systemd[1]: Finished Rebuild Journal Catalog.
machine # [  124.223513] systemd[1]: Starting Update is Completed...
machine # [  126.974469] systemd[1]: Finished Update is Completed.
machine # [  129.577984] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [  129.607009] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [  129.630141] systemd[1]: suid-sgid-wrappers.service: Consumed 4.456s CPU time, 5.5M memory peak.
machine # [  137.242981] systemd[1]: Finished Firewall.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  153.998137] systemd[1]: Finished Coldplug All udev Devices.
machine # [  154.029391] systemd[1]: Reached target System Initialization.
machine # [  154.046563] systemd[1]: Started Discard unused filesystem blocks once a week.
machine # [  154.070287] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [  154.086825] systemd[1]: Reached target Timer Units.
machine # [  154.102787] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [  154.119334] systemd[1]: Listening on Nix Daemon Socket.
machine # [  154.146850] systemd[1]: Listening on Hostname Service Socket.
machine # [  154.159690] systemd[1]: Reached target Socket Units.
machine # [  154.187065] systemd[1]: Reached target Basic System.
machine # [  154.211148] systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [  154.325827] systemd[1]: Starting mediawiki-init.service...
machine # [  154.490130] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [  154.605359] systemd[1]: Started Reset console on configuration changes.
machine # [  154.789016] systemd[1]: Starting resolvconf update...
machine # [  155.077114] systemd[1]: Starting D-Bus System Message Bus...
machine # [  158.855428] systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [  160.431454] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [  160.475077] systemd[1]: Reached target Host and Network Name Lookups.
machine # [  160.702677] nsncd[618]: Jan 17 23:21:48.546 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [  160.792090] systemd[1]: Reached target User and Group Name Lookups.
machine # [  160.839029] systemd[1]: Starting User Login Management...
machine # [  161.763401] dbus-daemon[621]: dbus[621]: Unknown username "systemd-timesync" in message bus configuration file
machine # [  163.247852] systemd[1]: Started D-Bus System Message Bus.
machine # [  166.442179] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [  166.498117] systemd[1]: Stopping Host and Network Name Lookups...
machine # [  166.554282] systemd[1]: Stopped target User and Group Name Lookups.
machine # [  166.599375] systemd[1]: Stopping User and Group Name Lookups...
machine # [  166.651603] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [  166.714161] systemd[1]: nscd.service: Deactivated successfully.
machine # [  166.762217] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [  167.091201] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [  169.951504] systemd-logind[638]: New seat seat0.
machine # [  170.279874] systemd[1]: Started User Login Management.
machine # [  170.365324] systemd[1]: Starting linger-users.service...
machine # [  170.701429] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [  170.870671] nsncd[682]: Jan 17 23:21:59.072 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [  170.923783] systemd[1]: Reached target Host and Network Name Lookups.
machine # [  170.981505] systemd[1]: Reached target User and Group Name Lookups.
machine # [  172.634677] systemd[1]: Finished resolvconf update.
machine # [  172.687415] systemd[1]: Reached target Preparation for Network.
machine # [  172.846257] systemd[1]: Starting DHCP Client...
machine # [  172.901542] systemd[1]: linger-users.service: Deactivated successfully.
machine # [  172.927898] systemd[1]: Finished linger-users.service.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  181.577714] dhcpcd[715]: dhcpcd-10.2.4 starting
machine # [  181.996047] dhcpcd[728]: dev: loaded udev
machine # [  183.029913] 8021q: 802.1Q VLAN Support v1.8
machine # [  184.456734] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [  185.002069] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [  185.026458] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [  185.108804] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [  185.130987] cfg80211: failed to load regulatory.db
machine # [  188.735066] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [  188.678548] dhcpcd[728]: eth0: waiting for carrier
machine # [  188.717616] dhcpcd[728]: eth0: carrier acquired
machine # [  189.250109] dhcpcd[728]: DUID 00:01:00:01:30:fe:d6:29:52:54:00:12:34:56
machine # [  189.274348] dhcpcd[728]: eth0: IAID 00:12:34:56
machine # [  189.311445] dhcpcd[728]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [  189.742037] dhcpcd[728]: eth0: soliciting a DHCP lease
machine # [  189.837180] dhcpcd[728]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [  189.874017] dhcpcd[728]: eth0: probing address 10.0.2.15/24
machine # [  191.227515] dhcpcd[728]: eth0: soliciting an IPv6 router
machine # [  191.265201] dhcpcd[728]: eth0: Router Advertisement from fe80::2
machine # [  191.281326] dhcpcd[728]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [  191.322893] dhcpcd[728]: eth0: adding route to fec0::/64
machine # [  191.349677] dhcpcd[728]: eth0: adding default route via fe80::2
machine # [  196.719992] dhcpcd[728]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [  196.739039] dhcpcd[728]: eth0: adding route to 10.0.2.0/24
machine # [  196.783162] dhcpcd[728]: eth0: adding default route via 10.0.2.2
machine # [  206.247827] systemd[1]: Started DHCP Client.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  251.810051] mediawiki-init-start[824]: PHP 8.3.29 is installed.
machine # [  251.858649] mediawiki-init-start[824]: ICU 73.2 is installed (supports Unicode 15.0.0).
machine # [  253.495491] mediawiki-init-start[824]: Warning: Could not find APCu. Object caching is not enabled.
machine # [  253.937910] mediawiki-init-start[824]: GNU diff3 text comparison utility not found. You can ignore this for now, but might run into edit conflicts more frequently.
machine # [  253.997123] mediawiki-init-start[824]: Found GD graphics library built-in. Image thumbnailing will be enabled if you enable uploads.
machine # [  254.065418] mediawiki-init-start[824]: Git version control software not found. You can ignore this for now. Note Special:Version will not display commit hashes.
machine # [  254.118781] mediawiki-init-start[824]: Using server name "http://localhost".
machine # [  254.165051] mediawiki-init-start[824]: Using server URL "http://localhost/".
machine # [  254.226697] mediawiki-init-start[824]: Warning: Your default directory for uploads (/nix/store/6f6xn42ra9p5q0n5g53lyvgb31yssya4-mediawiki-full-1.45.0/share/mediawiki/images/) is not checked for vulnerability to arbitrary script execution during the CLI install.
machine # [  256.441562] mediawiki-init-start[824]: Warning: Because of a connection error, it was not possibly to verify that images in your uploads directory, respond with the HTTP header X-Content-Type-Options: nosniff to protect browsers from potentially unsafe files. It is highly recommended to configure appropriate response headers on your webserver before enabling uploads.
machine # [  256.471061] mediawiki-init-start[824]: The environment has been checked. You can install MediaWiki.
machine # [  257.125428] mediawiki-init-start[824]: Including extensions... done
machine # [  258.033871] mediawiki-init-start[824]: Setting up database... done
machine # [  261.543692] mediawiki-init-start[824]: Creating tables... done
machine # [  261.971018] mediawiki-init-start[824]: Creating search index... done
machine # [  262.113435] mediawiki-init-start[824]: Initializing statistics... done
machine # [  262.289739] mediawiki-init-start[824]: Populating default interwiki table... done
machine # [  262.544795] mediawiki-init-start[824]: Prevent running unneeded updates... done
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  272.387827] mediawiki-init-start[824]: Restoring MediaWiki services... done
machine # [  282.067237] mediawiki-init-start[824]: Creating main page with default content... done
machine # [  284.539197] mediawiki-init-start[824]: Creating administrator user account... done
machine # [  284.555136] mediawiki-init-start[824]: Database was successfully set up
machine # [  284.721325] mediawiki-init-start[824]: MediaWiki has been successfully installed. You can now visit <http://localhost/> to view your wiki. If you have questions, check out our frequently asked questions list: <https://www.mediawiki.org/wiki/Special:MyLanguage/Manual:FAQ> or use one of the support forums linked on that page.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  307.034842] mediawiki-init-start[895]: MediaWiki 1.45.0 Updater
machine # [  307.074826] mediawiki-init-start[895]: Skipping checking whether external dependencies are up to date, proceed at your own risk
machine # [  308.226200] mediawiki-init-start[895]: Going to run database updates for mediawiki
machine # [  308.234828] mediawiki-init-start[895]: Using SQLite file: '/var/lib/mediawiki/data/mediawiki.sqlite'
machine # [  308.250525] mediawiki-init-start[895]: Depending on the size of your database this may take a while!
machine # [  308.397438] mediawiki-init-start[895]: ...user_autocreate_serial table already exists.
machine # [  308.861121] mediawiki-init-start[895]: Modifying ir_ipb_id field of table ipblocks_restrictions...done.
machine # [  308.925261] mediawiki-init-start[895]: ...ipblocks table does not exist, skipping modify field patch.
machine # [  309.281736] mediawiki-init-start[895]: Modifying user_editcount field of table user...done.
machine # [  309.294854] mediawiki-init-start[895]: Running MigrateRevisionActorTemp...
machine # [  309.374256] mediawiki-init-start[895]: revision_actor_temp does not exist, so nothing to do.
machine # [  309.413012] mediawiki-init-start[895]: done.
machine # [  309.426667] mediawiki-init-start[895]: ...revision_actor_temp doesn't exist.
machine # [  309.443738] mediawiki-init-start[895]: Running UpdateRestrictions...
machine # [  309.486410] mediawiki-init-start[895]: Migration is not needed.
machine # [  309.498411] mediawiki-init-start[895]: done.
machine # [  309.510753] mediawiki-init-start[895]: ...page table does not contain page_restrictions field.
machine # [  309.569486] mediawiki-init-start[895]: Running migrateLinksTable.php on templatelinks...
machine # [  309.601376] mediawiki-init-start[895]: Old fields don't exist. There is no need to run this script
machine # [  309.637392] mediawiki-init-start[895]: done.
machine # [  309.657368] mediawiki-init-start[895]: ...tl_namespace field does not exist in templatelinks table, skipping modify field patch.
machine # [  309.670735] mediawiki-init-start[895]: ...templatelinks table does not contain tl_title field.
machine # [  309.692755] mediawiki-init-start[895]: ...have el_to_path field in externallinks table.
machine # [  309.847945] mediawiki-init-start[895]: Adding user_is_temp field to table user...done.
machine # [  309.866895] mediawiki-init-start[895]: Running MigrateRevisionCommentTemp...
machine # [  309.913028] mediawiki-init-start[895]: revision_comment_temp does not exist, so nothing to do.
machine # [  309.938140] mediawiki-init-start[895]: done.
machine # [  309.950053] mediawiki-init-start[895]: ...revision_comment_temp doesn't exist.
machine # [  309.962006] mediawiki-init-start[895]: Running MigrateExternallinks...
machine # [  310.016990] mediawiki-init-start[895]: Old fields don't exist. There is no need to run this script
machine # [  310.049063] mediawiki-init-start[895]: done.
machine # [  310.073163] mediawiki-init-start[895]: ...el_to field does not exist in externallinks table, skipping modify field patch.
machine # [  310.092079] mediawiki-init-start[895]: ...have pl_target_id field in pagelinks table.
machine # [  310.107086] mediawiki-init-start[895]: ...externallinks table does not contain el_to field.
machine # [  310.126749] mediawiki-init-start[895]: Running FixInconsistentRedirects...
machine # [  310.169222] mediawiki-init-start[895]: Fixing inconsistent redirects ...
machine # [  310.190501] mediawiki-init-start[895]: Estimated redirect page count: 0
machine # [  310.217723] mediawiki-init-start[895]: 0/0
machine # [  310.293041] mediawiki-init-start[895]: Done, updated 0 of 0 rows.
machine # [  310.299465] mediawiki-init-start[895]: done.
machine # [  310.753513] mediawiki-init-start[895]: Modifying img_size field of table image...done.
machine # [  311.229988] mediawiki-init-start[895]: Modifying fa_size field of table filearchive...done.
machine # [  311.762720] mediawiki-init-start[895]: Modifying oi_size field of table oldimage...done.
machine # [  312.143319] mediawiki-init-start[895]: Modifying us_size field of table uploadstash...done.
machine # [  312.215377] mediawiki-init-start[895]: ...have uas_year field in user_autocreate_serial table.
machine # [  312.226747] mediawiki-init-start[895]: ...block_target table already exists.
machine # [  312.238308] mediawiki-init-start[895]: ...cl_collation_ext key doesn't exist.
machine # [  312.246984] mediawiki-init-start[895]: Running PopulateUserIsTemp...
machine # [  312.319478] mediawiki-init-start[895]: done.
machine # [  312.333226] mediawiki-init-start[895]: ...site_type key doesn't exist.
machine # [  312.353293] mediawiki-init-start[895]: ...iwl_prefix_from_title key doesn't exist.
machine # [  312.372092] mediawiki-init-start[895]: Running migrateLinksTable.php on pagelinks...
machine # [  312.386035] mediawiki-init-start[895]: Old fields don't exist. There is no need to run this script
machine # [  312.429581] mediawiki-init-start[895]: done.
machine # [  312.942543] mediawiki-init-start[895]: Modifying rev_id field of table revision...done.
machine # [  313.310051] mediawiki-init-start[895]: Modifying ct_rc_id field of table change_tag...done.
machine # [  313.353098] mediawiki-init-start[895]: Running MigrateBlocks...
machine # [  313.445063] mediawiki-init-start[895]: No ipblocks table, skipping migration to block_target.
machine # [  313.492867] mediawiki-init-start[895]: done.
machine # [  313.513334] mediawiki-init-start[895]: ...ipblocks doesn't exist.
machine # [  313.525210] mediawiki-init-start[895]: ...pagelinks table does not contain pl_title field.
machine # [  313.545214] mediawiki-init-start[895]: ...file table already exists.
machine # [  313.563946] mediawiki-init-start[895]: ...have cl_target_id field in categorylinks table.
machine # [  313.581015] mediawiki-init-start[895]: ...collation table already exists.
machine # [  313.594040] mediawiki-init-start[895]: ...module_deps doesn't exist.
machine # [  313.606413] mediawiki-init-start[895]: ...existencelinks table already exists.
machine # [  313.619924] mediawiki-init-start[895]: Running FixWrongPasswordPrefixes...
machine # [  313.747846] mediawiki-init-start[895]: Wrongly prefixed user password hashes, if present, have been fixed.
machine # [  313.789445] mediawiki-init-start[895]: done.
machine # [  313.809419] mediawiki-init-start[895]: ...index cl_timestamp_id already set on categorylinks table.
machine # [  313.833688] mediawiki-init-start[895]: Running migrateLinksTable.php on categorylinks...
machine # [  313.847739] mediawiki-init-start[895]: Old fields don't exist. There is no need to run this script
machine # [  313.897196] mediawiki-init-start[895]: done.
machine # [  314.037695] mediawiki-init-start[895]: Running updateCollation.php --only-migrate-normalization...
machine # [  314.130103] mediawiki-init-start[895]: The cl_collation column appears to already be normalized. Skipping.
machine # [  314.177374] mediawiki-init-start[895]: done.
machine # [  314.202525] mediawiki-init-start[895]: ...primary key already set on categorylinks table.
machine # [  314.229558] mediawiki-init-start[895]: ...index rc_source_name_timestamp already set on recentchanges table.
machine # [  314.269460] mediawiki-init-start[895]: ...index rc_name_source_patrolled_timestamp already set on recentchanges table.
machine # [  314.282610] mediawiki-init-start[895]: ...recentchanges table does not contain rc_new field.
machine # [  314.294164] mediawiki-init-start[895]: ...categorylinks table does not contain cl_to field.
machine # [  314.319875] mediawiki-init-start[895]: Updating category collations...
machine # [  314.426695] mediawiki-init-start[895]: Selecting next 100 pages from cl_from = 0... processing... 0 done.
machine # [  314.438431] mediawiki-init-start[895]: 0 rows processed
machine # [  314.449652] mediawiki-init-start[895]: ...done.
machine # [  314.504045] mediawiki-init-start[895]: ...site_stats is populated...done.
machine # [  315.411317] mediawiki-init-start[895]: Checking existence of old default messages...done.
machine # [  315.485362] mediawiki-init-start[895]: Adding empty categories with description pages...
machine # [  315.501195] mediawiki-init-start[895]: Removing empty categories without description pages...
machine # [  315.521055] mediawiki-init-start[895]: Category cleanup complete.
machine # [  315.613372] mediawiki-init-start[895]: Fixing log entries with log_title starting with 'User:#'
machine # [  315.645372] mediawiki-init-start[895]: done.
machine # [  321.763373] mediawiki-init-start[895]: Purging caches...
machine # [  321.784044] mediawiki-init-start[895]: Done in 8.6 s.
machine # [  322.761189] systemd[1]: mediawiki-init.service: Deactivated successfully.
machine # [  322.783198] systemd[1]: Finished mediawiki-init.service.
machine # [  322.823147] systemd[1]: mediawiki-init.service: Consumed 49.080s CPU time, 104.8M memory peak, 7.3M written to disk, 100B incoming IP traffic, 140B outgoing IP traffic.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine # [  340.795513] systemd[1]: Found device /dev/hvc0.
machine # [  341.230993] (udev-worker)[987]: Network interface NamePolicy= disabled on kernel command line.
machine # [  342.343163] dhcpcd[728]: eth0: IAID 00:12:34:56
machine # [  342.581830] dhcpcd[728]: eth0: rebinding lease of 10.0.2.15
machine # [  342.606456] dhcpcd[728]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [  344.579371] dhcpcd[728]: eth0: soliciting an IPv6 router
machine # [  348.611329] (udev-worker)[1012]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [  348.665305] (udev-worker)[1012]: Network interface NamePolicy= disabled on kernel command line.
machine # [  349.727362] systemd[1]: Found device Virtio network device.
machine # [  349.809412] systemd[1]: Starting Address configuration of eth1...
machine # [  351.743191] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [  352.071566] network-addresses-eth1-start[1023]: adding address 192.168.1.1/24... done
machine # [  352.394157] network-addresses-eth1-start[1023]: adding address 2001:db8:1::1/64... done
machine # [  352.978003] systemd[1]: Finished Address configuration of eth1.
machine # [  353.125483] systemd[1]: Starting Networking Setup...
machine # [  354.037653] systemd[1]: Found device /dev/ttyAMA0.
machine # [  354.161166] systemd[1]: Started backdoor.service.
machine # connecting to host...
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 358.52 seconds)
machine: (finished: waiting for the VM to finish booting, in 358.52 seconds)
machine # [  361.693874] systemd[1]: Finished Networking Setup.
machine # [  361.711938] systemd[1]: Reached target Network.
machine # [  361.801132] systemd[1]: Starting Apache HTTPD...
machine # [  361.958414] systemd[1]: Starting PHP FastCGI Process Manager service for pool mediawiki...
machine # [  362.123364] systemd[1]: Starting Permit User Sessions...
machine # [  364.863343] systemd[1]: Finished Permit User Sessions.
machine # [  364.961353] systemd[1]: Started Getty on tty1.
machine # [  365.010467] systemd[1]: Reached target Login Prompts.
machine # [  378.699560] php-fpm[1096]: [17-Jan-2026 23:25:26] NOTICE: systemd watchdog configured to 7.5sec
machine # [  379.342774] php-fpm[1096]: [NOTICE] fpm is running, pid 1096
machine # [  379.834093] systemd[1]: httpd.service: Can't open PID file '/run/httpd/httpd.pid' (yet?) after start: No such file or directory
machine # [  379.918541] php-fpm[1096]: [NOTICE] ready to handle connections
machine # [  379.985346] php-fpm[1096]: [NOTICE] systemd monitor interval set to 7500ms
machine # [  380.022078] systemd[1]: Started PHP FastCGI Process Manager service for pool mediawiki.
machine # [  380.040104] systemd[1]: Reached target PHP FastCGI Process manager pools target.
machine # [  380.623567] systemd[1]: Started Apache HTTPD.
machine # [  380.734127] systemd[1]: Reached target Multi-User System.
machine # [  380.870114] systemd[1]: Startup finished in 51.719s (kernel) + 5min 29.017s (userspace) = 6min 20.737s.
machine: (finished: waiting for unit phpfpm-mediawiki.service, in 382.14 seconds)
machine: must succeed: curl -fL http://localhost/
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:02 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:03 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:04 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:05 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:06 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:07 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:08 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:09 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:10 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:11 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:12 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:13 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:14 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:15 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:16 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:17 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:18 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:19 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:20 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:21 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:22 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:23 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:24 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:25 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:27 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:28 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:29 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:30 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:31 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:32 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:33 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:34 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:35 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:36 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:37 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:38 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:39 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:40 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:41 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:42 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:43 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:44 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:45 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:46 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:47 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:48 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:49 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:50 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:50 --:--:--     0
machine #   0     0   0     0   0     0     0     0  --:--:--  0:00:51 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:52 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:53 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:54 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:55 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:56 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:57 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:58 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:59 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:00 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:01 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:02 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:03 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:04 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:06 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:07 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:08 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:09 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:10 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:11 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:12 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:13 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:14 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:15 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:16 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:16 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:17 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:18 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:19 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:01:20 --:--:--     0
machine # curl: (22) The requested URL returned error: 500
machine: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     page = machine.succeed("curl -fL http://localhost/")
!!! 
!!! RequestedAssertionFailed: command `curl -fL http://localhost/` failed (exit code 22)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)
vde_switch: Caught signal 15, cleaning up and exiting
```
So it doesn't seem to be because of the architecture, weird.
