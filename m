From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: fix riscv64-linux build
Date: Sun, 11 Oct 2026 14:45:38 +0000
Message-ID: <572828.c6110208074@nixpkgs.nixlore.dev>
In-Reply-To: <572828@nixpkgs.nixlore.dev>
References: <572828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572828#issuecomment-6110208074
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cloud-hypervisor:   0.031050s: <vcpu0> WARN:vmm/src/cpu.rs:268 -- Kernel lacks CONFIG_SCHED_CORE support - no SMT isolation
[    0.000000] Booting Linux on hartid 0
[    0.000000] Linux version 7.3.0-rc5 (nixbld@localhost) (gcc (GCC) 15.3.0, GNU ld (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980
[    0.000000] Machine model: linux,dummy-virt
[    0.000000] SBI specification v3.0 detected
[    0.000000] SBI implementation ID=0x3 Version=0x70300
[    0.000000] SBI TIME extension detected
[    0.000000] SBI IPI extension detected
[    0.000000] SBI RFENCE extension detected
[    0.000000] SBI SRST extension detected
[    0.000000] SBI FWFT extension detected
[    0.000000] earlycon: uart0 MMIO:0x0000000008000000 (options '')
[    0.000000] printk: legacy bootconsole [uart0] enabled
[    0.000000] efi: UEFI not found.
[    0.000000] OF: reserved mem: Reserved memory: No reserved-memory node in the DT
[    0.000000] NUMA: Faking a node at [mem 0x0000000040000000-0x000000005fffffff]
[    0.000000] NODE_DATA(0) allocated [mem 0x5f3cd1c0-0x5f3cf27f]
[    0.000000] cma: Reserved 16 MiB at 0x000000005e200000
[    0.000000] SBI HSM extension detected
[    0.000000] Falling back to deprecated "riscv,isa"
[    0.000000] Zicbom detected in ISA string, disabling as no cbom-block-size found
[    0.000000] Zicboz detected in ISA string, disabling as no cboz-block-size found
[    0.000000] Zicbop detected in ISA string, disabling as no cbop-block-size found
[    0.000000] Zicbom detected in ISA string, disabling as no cbom-block-size found
[    0.000000] Zicboz detected in ISA string, disabling as no cboz-block-size found
[    0.000000] Zicbop detected in ISA string, disabling as no cbop-block-size found
[    0.000000] riscv: base ISA extensions acdfimv
[    0.000000] riscv: ELF capabilities acdfimv
[    0.000000] Queued spinlock using Ziccrse: enabled
[    0.000000] Zone ranges:
[    0.000000]   DMA32    [mem 0x0000000040000000-0x000000005fffffff]
[    0.000000]   Normal   empty
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: [mem 0x0000000040000000-0x000000005fffffff]
[    0.000000] Initmem setup node 0 [mem 0x0000000040000000-0x000000005fffffff]
[    0.000000] percpu: Embedded 54 pages/cpu s96152 r8192 d116840 u221184
[    0.000000] Kernel command line: console=ttyS0 earlycon=uart,mmio,0x08000000
[    0.000000] printk: log buffer data + meta data: 131072 + 557056 = 688128 bytes
[    0.000000] Dentry cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
[    0.000000] Inode-cache hash table entries: 32768 (order: 6, 262144 bytes, linear)
[    0.000000] Fallback order for Node 0: 0 
[    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 131072
[    0.000000] Policy zone: DMA32
[    0.000000] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
[    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=2, Nodes=1
[    0.000000] ftrace: allocating 53088 entries in 208 pages
[    0.000000] ftrace: allocated 208 pages with 3 groups
[    0.000000] rcu: Hierarchical RCU implementation.
[    0.000000] rcu: 	RCU event tracing is enabled.
[    0.000000] rcu: 	RCU restricting CPUs from NR_CPUS=256 to nr_cpu_ids=2.
[    0.000000] 	Trampoline variant of Tasks RCU enabled.
[    0.000000] 	Rude variant of Tasks RCU enabled.
[    0.000000] 	Tracing variant of Tasks RCU enabled.
[    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
[    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=2
[    0.000000] RCU Tasks: Setting shift to 1 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=2.
[    0.000000] RCU Tasks Rude: Setting shift to 1 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=2.
[    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
[    0.000000] riscv-intc: 64 local interrupts mapped using AIA
[    0.000000] riscv-imsic: imsics@4000000: providing IPIs using interrupt 1
[    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
[    0.000000] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
[    0.000000] clocksource: riscv_clocksource: mask: 0xffffffffffffffff max_cycles: 0x588fe9dc0, max_idle_ns: 440795202592 ns
[    0.000001] sched_clock: 64 bits at 24MHz, resolution 41ns, wraps every 4398046511097ns
[    0.001596] riscv-timer: Timer interrupt in S-mode is available via sstc extension
[    0.003139] riscv-pv: SBI STA extension detected
[    0.004101] riscv-pv: Computing paravirt steal-time
[    0.005286] Console: colour dummy device 80x25
[    0.006313] Calibrating delay loop (skipped), value calculated using timer frequency.. 48.00 BogoMIPS (lpj=96000)
[    0.008516] pid_max: default: 32768 minimum: 301
[    0.009733] landlock: Up and running.
[    0.010515] Yama: becoming mindful.
[    0.011763] LSM support for eBPF active
[    0.012795] Mount-cache hash table entries: 1024 (order: 1, 8192 bytes, linear)
[    0.014330] Mountpoint-cache hash table entries: 1024 (order: 1, 8192 bytes, linear)
[    0.016279] VFS: Finished mounting rootfs on nullfs
[    0.019474] riscv: ELF compat mode unsupported
[    0.019501] ASID allocator using 16 bits (65536 entries)
[    0.021657] rcu: Hierarchical SRCU implementation.
[    0.022648] rcu: 	Max phase no-delay instances is 1000.
[    0.023927] Timer migration: 1 hierarchy levels; 8 children per group; 1 crossnode level
[    0.026016] EFI services will not be available.
[    0.027120] smp: Bringing up secondary CPUs ...
[    0.028810] smp: Brought up 1 node, 2 CPUs
[    0.029898] Memory: 429384K/524288K available (15664K kernel code, 5778K rwdata, 8192K rodata, 2942K init, 861K bss, 73108K reserved, 16384K cma-reserved)
[    0.033411] devtmpfs: initialized
[    0.035808] posixtimers hash table entries: 1024 (order: 2, 16384 bytes, linear)
[    0.037406] futex hash table entries: 512 (32768 bytes on 1 NUMA nodes, total 32 KiB, linear).
[    0.040247] DMI: not present or invalid.
[    0.041559] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.044648] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
[    0.046352] audit: initializing netlink subsys (disabled)
[    0.047831] audit: type=2000 audit(0.040:1): state=initialized audit_enabled=0 res=1
[    0.048614] thermal_sys: Registered thermal governor 'fair_share'
[    0.049440] thermal_sys: Registered thermal governor 'bang_bang'
[    0.050946] thermal_sys: Registered thermal governor 'step_wise'
[    0.052256] thermal_sys: Registered thermal governor 'user_space'
[    0.053509] thermal_sys: Registered thermal governor 'power_allocator'
[    0.054871] cpuidle: using governor menu
[    0.064950] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[    0.066421] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
[    0.067824] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
[    0.069239] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
[    0.070546] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[    0.071972] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
[    0.078998] ACPI: Interpreter disabled.
[    0.081004] iommu: Default domain type: Translated
[    0.082011] iommu: DMA domain TLB invalidation policy: strict mode
[    0.085416] SCSI subsystem initialized
[    0.086506] usbcore: registered new interface driver usbfs
[    0.087746] usbcore: registered new interface driver hub
[    0.088885] usbcore: registered new device driver usb
[    0.091940] Advanced Linux Sound Architecture Driver Initialized.
[    0.095908] vgaarb: loaded
[    0.097298] clocksource: Switched to clocksource riscv_clocksource
[    0.099061] VFS: Disk quotas dquot_6.6.0
[    0.100170] VFS: Dquot-cache hash table entries: 512 (4096 bytes)
[    0.101802] netfs: FS-Cache loaded
[    0.102810] pnp: PnP ACPI: disabled
[    0.108854] NET: Registered PF_INET protocol family
[    0.110065] IP idents hash table entries: 8192 (order: 4, 65536 bytes, linear)
[    0.112194] tcp_listen_portaddr_hash hash table entries: 256 (order: 0, 4096 bytes, linear)
[    0.114011] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
[    0.115660] TCP established hash table entries: 4096 (order: 3, 32768 bytes, linear)
[    0.117339] TCP bind hash table entries: 4096 (order: 5, 131072 bytes, linear)
[    0.118922] TCP: Hash tables configured (established 4096 bind 4096)
[    0.120462] MPTCP token hash table entries: 512 (order: 2, 12288 bytes, linear)
[    0.122083] UDP hash table entries: 256 (order: 2, 16384 bytes, linear)
[    0.123671] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    0.124896] NET: Registered PF_XDP protocol family
[    0.142371] cpu1: scalar unaligned word access speed is 4.23x byte access speed (fast)
[    0.142390] cpu0: scalar unaligned word access speed is 4.09x byte access speed (fast)
[    0.161795] cpu0: vector unaligned word access speed is 4.15x byte access speed (fast)
[    0.161822] cpu1: vector unaligned word access speed is 4.15x byte access speed (fast)
[    0.165167] PCI: CLS 0 bytes, default 64
[    0.166285] Trying to unpack rootfs image as initramfs...
[    0.166866] Initialise system trusted keyrings
[    0.169529] workingset: timestamp_bits=44 (anon: 39) max_order=17 bucket_order=0 (anon: 0)
[    0.173365] 9p: Installing v9fs 9p2000 file system support
[    0.174806] Key type asymmetric registered
[    0.175732] Asymmetric key parser 'x509' registered
[    0.176811] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 242)
[    0.179726] io scheduler mq-deadline registered
[    0.180708] io scheduler kyber registered
[    0.183182] riscv-imsic: imsics@4000000:  hart-index-bits: 1,  guest-index-bits: 0
[    0.184851] riscv-imsic: imsics@4000000: group-index-bits: 0, group-index-shift: 24
[    0.186482] riscv-imsic: imsics@4000000: per-CPU IDs 511 at base address 0x0000000004000000
[    0.188274] riscv-imsic: imsics@4000000: total 1020 interrupts available
[    0.190474] pci-host-generic 30000000.pci: host bridge /pci@30000000 ranges:
[    0.192084] pci-host-generic 30000000.pci:       IO 0x0009050000..0x000905ffff -> 0x0000000000
[    0.193908] pci-host-generic 30000000.pci:      MEM 0x0010000000..0x002fffffff -> 0x0010000000
[    0.195798] pci-host-generic 30000000.pci:      MEM 0x0200000000..0xffffeeffff -> 0x0200000000
[    0.197698] pci-host-generic 30000000.pci: Memory resource size exceeds max for 32 bits
[    0.199462] pci-host-generic 30000000.pci: ECAM at [mem 0x30000000-0x300fffff] for [bus 00]
[    0.201408] pci-host-generic 30000000.pci: PCI host bridge to bus 0000:00
[    0.202861] pci_bus 0000:00: root bus resource [bus 00]
[    0.203982] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
[    0.205333] pci_bus 0000:00: root bus resource [mem 0x10000000-0x2fffffff]
[    0.206812] pci_bus 0000:00: root bus resource [mem 0x200000000-0xffffeeffff]
[    0.208427] pci 0000:00:00.0: [8086:0d57] type 00 class 0x060000 conventional PCI endpoint
[    0.211003] pci 0000:00:01.0: [1af4:1044] type 00 class 0xffff00 conventional PCI endpoint
[    0.213052] pci 0000:00:01.0: BAR 0 [mem 0xffff800000-0xffff87ffff 64bit]
[    0.215396] pci 0000:00:01.0: BAR 0 [mem 0x200000000-0x20007ffff 64bit]: assigned
[    0.217061] pci_bus 0000:00: resource 4 [io  0x0000-0xffff]
[    0.218243] pci_bus 0000:00: resource 5 [mem 0x10000000-0x2fffffff]
[    0.219609] pci_bus 0000:00: resource 6 [mem 0x200000000-0xffffeeffff]
[    0.222819] virtio-pci 0000:00:01.0: enabling device (0000 -> 0002)
[    0.261276] Serial: 8250/16550 driver, 4 ports, IRQ sharing disabled
[    0.269857] random: crng init done
[    0.275498] loop: module loaded
[    0.276651] Key type psk registered
[    0.281403] usbcore: registered new interface driver uas
[    0.282602] usbcore: registered new interface driver usb-storage
[    0.284130] usbcore: registered new interface driver usbserial_generic
[    0.285531] usbserial: USB Serial support registered for generic
[    0.286933] mousedev: PS/2 mouse device common for all mice
[    0.289083] hid: raw HID events driver (C) Jiri Kosina
[    0.290339] usbcore: registered new interface driver usbhid
[    0.291542] usbhid: USB HID core driver
[    0.292668] riscv-pmu-sbi: SBI PMU extension is available
[    0.293884] riscv-pmu-sbi: 22 firmware and 18 hardware counters
[    0.295445] riscv-pmu-sbi: SBI PMU snapshot detected
[    0.298160] drop_monitor: Initializing network drop monitor service
[    0.299835] NET: Registered PF_INET6 protocol family
[    0.301890] Segment Routing with IPv6
[    0.302721] In-situ OAM (IOAM) with IPv6
[    0.303668] NET: Registered PF_PACKET protocol family
[    0.305361] 9pnet: Installing 9P2000 support
[    0.306363] Key type dns_resolver registered
[    0.316207] registered taskstats version 1
[    0.317256] Loading compiled-in X.509 certificates
[    0.332997] Demotion targets for Node 0: null
[    0.334224] Key type .fscrypt registered
[    0.335544] Key type fscrypt-provisioning registered
[    0.336797] ima: No TPM chip found, activating TPM-bypass!
[    0.337978] ima: Allocated hash algorithm: sha1
[    0.339046] ima: No architecture policies found
[    0.340758] riscv-aplic 400000.aplic: 96 interrupts forwarded to MSI base 0x0000000004000000
[    0.343393] printk: console [ttyS0] disabled
[    0.344612] 8000000.serial: ttyS0 MMIO:0x0000000008000000 (irq = 14, base_baud = 230400) is a 16550A
[    0.346631] printk: console [ttyS0] enabled
[    0.346631] printk: console [ttyS0] enabled
[    0.348513] printk: legacy bootconsole [uart0] disabled
[    0.348513] printk: legacy bootconsole [uart0] disabled
[    0.353393] clk: Disabling unused clocks
[    0.353404] PM: genpd: Disabling unused power domains
[    0.353412] ALSA device list:
[    0.353418]   No soundcards found.
[    0.412670] Freeing initrd memory: 12460K
[    0.418597] Freeing unused kernel image (initmem) memory: 2940K
[    0.418688] Run /init as init process
Linux (none) 7.3.0-rc5 #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980 riscv64 GNU/Linux[    5.818415] irq 14: nobody cared (try booting with the "irqpoll" option)
[    5.818440] CPU: 0 UID: 0 PID: 67 Comm: uname Not tainted 7.3.0-rc5 #1-NixOS PREEMPTLAZY 

[    5.818449] Hardware name: linux,dummy-virt (DT)
[    5.818452] Call Trace:
[    5.818457] [<ffffffff8001bda8>] dump_backtrace+0x28/0x38
[    5.818472] [<ffffffff80002582>] show_stack+0x3a/0x50
[    5.818477] [<ffffffff80013eca>] dump_stack_lvl+0x5a/0x80
[    5.818482] [<ffffffff80013f08>] dump_stack+0x18/0x20
[    5.818486] [<ffffffff8000440c>] __report_bad_irq+0x4c/0xd8
[    5.818490] [<ffffffff800d738a>] note_interrupt+0x2b2/0x308
[    5.818496] [<ffffffff800d3418>] handle_irq_event+0x90/0xa0
isa[    5.818502] [<ffffffff800d8aae>] handle_fasteoi_irq+0xde/0x1c0
[    5.818505] [<ffffffff800d2726>] handle_irq_desc+0x2e/0x50
	[    5.818510] [<ffffffff800d2776>] generic_handle_irq+0x2e/0x40
[    5.818514] [<ffffffff80763f7c>] imsic_handle_irq+0x94/0x128
	: rv64imafdcv_z[    5.818520] [<ffffffff800d2726>] handle_irq_desc+0x2e/0x50
[    5.818524] [<ffffffff800d27fa>] generic_handle_domain_irq+0x22/0x38
[    5.818529] [<ffffffff80761624>] riscv_intc_aia_irq+0x2c/0x48
[    5.818533] [<ffffffff80f3ca52>] handle_riscv_irq+0x4a/0x78
[    5.818539] [<ffffffff80f4dfb6>] call_on_irq_stack+0x32/0x40
[    5.818544] handlers:
[    5.818546] [<00000000b4786c62>] serial8250_interrupt
[    5.818556] Disabling IRQ #14
iccamoa_ziccif_zicclsm_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_za64rs_zaamo_zalrsc_zawrs_zfa_zfbfmin_zfh_zfhmin_zca_zcb_zcd_zcmop_zba_zbb_zbc_zbs_zkt_zvbb_zvbc_zve32f_zve32x_zve64d_zve64f_zve64x_zvfbfmin_zvfbfwma_zvfh_zvfhmin_zvkb_zvkg_zvkned_zvknha_zvknhb_zvksed_zvksh_zvkt_smaia_smstateen_ssaia_sscofpmf_ssnpm_sstc_svade_svinval_svnapot_svpbmt
```
