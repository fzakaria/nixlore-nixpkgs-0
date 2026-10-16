From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: fix riscv64-linux build
Date: Fri, 16 Oct 2026 09:45:45 +0000
Message-ID: <574723.c6212760025@nixpkgs.nixlore.dev>
In-Reply-To: <574723@nixpkgs.nixlore.dev>
References: <574723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574723#issuecomment-6212760025
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cloud-hypervisor:   0.058940s: <vcpu0> WARN:vmm/src/cpu.rs:273 -- Kernel lacks CONFIG_SCHED_CORE support - no SMT isolation
[    0.000000] Booting Linux on hartid 0
[    0.000000] Linux version 7.3.0-rc7 (nixbld@localhost) (gcc (GCC) 15.3.0, GNU ld (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980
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
[    0.000000] ftrace: allocating 53101 entries in 208 pages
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
[    0.001467] riscv-timer: Timer interrupt in S-mode is available via sstc extension
[    0.002881] riscv-pv: SBI STA extension detected
[    0.003735] riscv-pv: Computing paravirt steal-time
[    0.004790] Console: colour dummy device 80x25
[    0.005738] Calibrating delay loop (skipped), value calculated using timer frequency.. 48.00 BogoMIPS (lpj=96000)
[    0.007696] pid_max: default: 32768 minimum: 301
[    0.008773] landlock: Up and running.
[    0.009509] Yama: becoming mindful.
[    0.010632] LSM support for eBPF active
[    0.011559] Mount-cache hash table entries: 1024 (order: 1, 8192 bytes, linear)
[    0.013004] Mountpoint-cache hash table entries: 1024 (order: 1, 8192 bytes, linear)
[    0.014798] VFS: Finished mounting rootfs on nullfs
[    0.017689] riscv: ELF compat mode unsupported
[    0.017716] ASID allocator using 16 bits (65536 entries)
[    0.019797] rcu: Hierarchical SRCU implementation.
[    0.020720] rcu: 	Max phase no-delay instances is 1000.
[    0.021937] Timer migration: 1 hierarchy levels; 8 children per group; 1 crossnode level
[    0.023879] EFI services will not be available.
[    0.024939] smp: Bringing up secondary CPUs ...
[    0.026502] smp: Brought up 1 node, 2 CPUs
[    0.027486] Memory: 429536K/524288K available (15667K kernel code, 5776K rwdata, 8192K rodata, 2942K init, 861K bss, 73108K reserved, 16384K cma-reserved)
[    0.030831] devtmpfs: initialized
[    0.033332] posixtimers hash table entries: 1024 (order: 2, 16384 bytes, linear)
[    0.034879] futex hash table entries: 512 (32768 bytes on 1 NUMA nodes, total 32 KiB, linear).
[    0.038677] DMI: not present or invalid.
[    0.040280] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.044727] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
[    0.048138] audit: initializing netlink subsys (disabled)
[    0.050717] audit: type=2000 audit(0.044:1): state=initialized audit_enabled=0 res=1
[    0.051051] thermal_sys: Registered thermal governor 'fair_share'
[    0.053354] thermal_sys: Registered thermal governor 'bang_bang'
[    0.054536] thermal_sys: Registered thermal governor 'step_wise'
[    0.055703] thermal_sys: Registered thermal governor 'user_space'
[    0.056863] thermal_sys: Registered thermal governor 'power_allocator'
[    0.058306] cpuidle: using governor menu
[    0.066344] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[    0.068505] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
[    0.070049] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
[    0.071302] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
[    0.072441] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[    0.073711] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
[    0.087689] ACPI: Interpreter disabled.
[    0.088718] iommu: Default domain type: Translated
[    0.089654] iommu: DMA domain TLB invalidation policy: strict mode
[    0.092171] SCSI subsystem initialized
[    0.095662] usbcore: registered new interface driver usbfs
[    0.096723] usbcore: registered new interface driver hub
[    0.097785] usbcore: registered new device driver usb
[    0.099615] Advanced Linux Sound Architecture Driver Initialized.
[    0.101616] vgaarb: loaded
[    0.102445] clocksource: Switched to clocksource riscv_clocksource
[    0.104236] VFS: Disk quotas dquot_6.6.0
[    0.105077] VFS: Dquot-cache hash table entries: 512 (4096 bytes)
[    0.106703] netfs: FS-Cache loaded
[    0.108065] pnp: PnP ACPI: disabled
[    0.114300] NET: Registered PF_INET protocol family
[    0.115404] IP idents hash table entries: 8192 (order: 4, 65536 bytes, linear)
[    0.117311] tcp_listen_portaddr_hash hash table entries: 256 (order: 0, 4096 bytes, linear)
[    0.118946] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
[    0.120383] TCP established hash table entries: 4096 (order: 3, 32768 bytes, linear)
[    0.122289] TCP bind hash table entries: 4096 (order: 5, 131072 bytes, linear)
[    0.123702] TCP: Hash tables configured (established 4096 bind 4096)
[    0.125215] MPTCP token hash table entries: 512 (order: 2, 12288 bytes, linear)
[    0.126753] UDP hash table entries: 256 (order: 2, 16384 bytes, linear)
[    0.128324] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    0.129678] NET: Registered PF_XDP protocol family
[    0.146781] cpu1: scalar unaligned word access speed is 3.56x byte access speed (fast)
[    0.146784] cpu0: scalar unaligned word access speed is 2.82x byte access speed (fast)
[    0.165915] cpu1: vector unaligned word access speed is 4.12x byte access speed (fast)
[    0.165922] cpu0: vector unaligned word access speed is 4.12x byte access speed (fast)
[    0.168974] PCI: CLS 0 bytes, default 64
[    0.170508] Initialise system trusted keyrings
[    0.170715] Trying to unpack rootfs image as initramfs...
[    0.172462] workingset: timestamp_bits=44 (anon: 39) max_order=17 bucket_order=0 (anon: 0)
[    0.174925] 9p: Installing v9fs 9p2000 file system support
[    0.176204] Key type asymmetric registered
[    0.177050] Asymmetric key parser 'x509' registered
[    0.178027] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 242)
[    0.179980] io scheduler mq-deadline registered
[    0.180839] io scheduler kyber registered
[    0.182679] riscv-imsic: imsics@4000000:  hart-index-bits: 1,  guest-index-bits: 0
[    0.184117] riscv-imsic: imsics@4000000: group-index-bits: 0, group-index-shift: 24
[    0.185621] riscv-imsic: imsics@4000000: per-CPU IDs 511 at base address 0x0000000004000000
[    0.187179] riscv-imsic: imsics@4000000: total 1020 interrupts available
[    0.189303] pci-host-generic 30000000.pci: host bridge /pci@30000000 ranges:
[    0.190658] pci-host-generic 30000000.pci:       IO 0x0009050000..0x000905ffff -> 0x0000000000
[    0.192230] pci-host-generic 30000000.pci:      MEM 0x0010000000..0x002fffffff -> 0x0010000000
[    0.193903] pci-host-generic 30000000.pci:      MEM 0x0200000000..0xffffeeffff -> 0x0200000000
[    0.195558] pci-host-generic 30000000.pci: Memory resource size exceeds max for 32 bits
[    0.197083] pci-host-generic 30000000.pci: ECAM at [mem 0x30000000-0x300fffff] for [bus 00]
[    0.198834] pci-host-generic 30000000.pci: PCI host bridge to bus 0000:00
[    0.200079] pci_bus 0000:00: root bus resource [bus 00]
[    0.201049] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
[    0.202224] pci_bus 0000:00: root bus resource [mem 0x10000000-0x2fffffff]
[    0.203489] pci_bus 0000:00: root bus resource [mem 0x200000000-0xffffeeffff]
[    0.204964] pci 0000:00:00.0: [8086:0d57] type 00 class 0x060000 conventional PCI endpoint
[    0.207211] pci 0000:00:01.0: [1af4:1044] type 00 class 0xffff00 conventional PCI endpoint
[    0.209024] pci 0000:00:01.0: BAR 0 [mem 0xffff800000-0xffff87ffff 64bit]
[    0.211090] pci 0000:00:01.0: BAR 0 [mem 0x200000000-0x20007ffff 64bit]: assigned
[    0.212551] pci_bus 0000:00: resource 4 [io  0x0000-0xffff]
[    0.213617] pci_bus 0000:00: resource 5 [mem 0x10000000-0x2fffffff]
[    0.214825] pci_bus 0000:00: resource 6 [mem 0x200000000-0xffffeeffff]
[    0.217924] virtio-pci 0000:00:01.0: enabling device (0000 -> 0002)
[    0.250703] Serial: 8250/16550 driver, 4 ports, IRQ sharing disabled
[    0.261122] loop: module loaded
[    0.262328] Key type psk registered
[    0.264085] random: crng init done
[    0.270543] usbcore: registered new interface driver uas
[    0.271664] usbcore: registered new interface driver usb-storage
[    0.273047] usbcore: registered new interface driver usbserial_generic
[    0.274245] usbserial: USB Serial support registered for generic
[    0.275580] mousedev: PS/2 mouse device common for all mice
[    0.277683] hid: raw HID events driver (C) Jiri Kosina
[    0.278842] usbcore: registered new interface driver usbhid
[    0.279898] usbhid: USB HID core driver
[    0.281006] riscv-pmu-sbi: SBI PMU extension is available
[    0.282095] riscv-pmu-sbi: 22 firmware and 18 hardware counters
[    0.283420] riscv-pmu-sbi: SBI PMU snapshot detected
[    0.286358] drop_monitor: Initializing network drop monitor service
[    0.287828] NET: Registered PF_INET6 protocol family
[    0.290237] Segment Routing with IPv6
[    0.291136] In-situ OAM (IOAM) with IPv6
[    0.292074] NET: Registered PF_PACKET protocol family
[    0.293375] 9pnet: Installing 9P2000 support
[    0.294295] Key type dns_resolver registered
[    0.303840] registered taskstats version 1
[    0.304851] Loading compiled-in X.509 certificates
[    0.319502] Demotion targets for Node 0: null
[    0.320650] Key type .fscrypt registered
[    0.321500] Key type fscrypt-provisioning registered
[    0.322674] ima: No TPM chip found, activating TPM-bypass!
[    0.323794] ima: Allocated hash algorithm: sha1
[    0.324824] ima: No architecture policies found
[    0.326514] riscv-aplic 400000.aplic: 96 interrupts forwarded to MSI base 0x0000000004000000
[    0.329109] printk: console [ttyS0] disabled
[    0.330286] 8000000.serial: ttyS0 MMIO:0x0000000008000000 (irq = 14, base_baud = 230400) is a 16550A
[    0.332260] printk: console [ttyS0] enabled
[    0.332260] printk: console [ttyS0] enabled
[    0.334024] printk: legacy bootconsole [uart0] disabled
[    0.334024] printk: legacy bootconsole [uart0] disabled
[    0.338066] clk: Disabling unused clocks
[    0.338076] PM: genpd: Disabling unused power domains
[    0.338084] ALSA device list:
[    0.338088]   No soundcards found.
[    0.401868] Freeing initrd memory: 12460K
[    0.407349] Freeing unused kernel image (initmem) memory: 2940K
[    0.407442] Run /init as init process
Linux (none) 7.3.0-rc7 #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980 riscv64 GNU/Linux
[    5.357038] irq 14: nobody cared (try booting with the "irqpoll" option)
[    5.357063] CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Not tainted 7.3.0-rc7 #1-NixOS PREEMPTLAZY 
[    5.357071] Hardware name: linux,dummy-virt (DT)
[    5.357074] Call Trace:
[    5.357079] [<ffffffff8001bdf8>] dump_backtrace+0x28/0x38
[    5.357095] [<ffffffff80002582>] show_stack+0x3a/0x50
[    5.357099] [<ffffffff80013eba>] dump_stack_lvl+0x5a/0x80
[    5.357105] [<ffffffff80013ef8>] dump_stack+0x18/0x20
[    5.357109] [<ffffffff8000440c>] __report_bad_irq+0x4c/0xd8
[    5.357113] [<ffffffff800d775a>] note_interrupt+0x2b2/0x308
[    5.357120] [<ffffffff800d37e8>] handle_irq_event+0x90/0xa0
[    5.357125] [<ffffffff800d8e7e>] handle_fasteoi_irq+0xde/0x1c0
isa		: rv64imafd[    5.357129] [<ffffffff800d2af6>] handle_irq_desc+0x2e/0x50
[    5.357134] [<ffffffff800d2b46>] generic_handle_irq+0x2e/0x40
[    5.357138] [<ffffffff8076422c>] imsic_handle_irq+0x94/0x128
[    5.357164] [<ffffffff800d2af6>] handle_irq_desc+0x2e/0x50
[    5.357169] [<ffffffff800d2bca>] generic_handle_domain_irq+0x22/0x38
[    5.357174] [<ffffffff807618d4>] riscv_intc_aia_irq+0x2c/0x48
[    5.357178] [<ffffffff80f3d682>] handle_riscv_irq+0x4a/0x78
[    5.357184] [<ffffffff80f4ec36>] call_on_irq_stack+0x32/0x40
[    5.357190] handlers:
[    5.357192] [<00000000853477a2>] serial8250_interrupt
[    5.357201] Disabling IRQ #14
cv_ziccamoa_ziccif_zicclsm_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_za64rs_zaamo_zalrsc_zawrs_zfa_zfbfmin_zfh_zfhmin_zca_zcb_zcd_zcmop_zba_zbb_zbc_zbs_zkt_zvbb_zvbc_zve32f_zve32x_zve64d_zve64f_zve64x_zvfbfmin_zvfbfwma_zvfh_zvfhmin_zvkb_zvkg_zvkned_zvknha_zvknhb_zvksed_zvksh_zvkt_smaia_smstateen_ssaia_sscofpmf_ssnpm_sstc_svade_svinval_svnapot_svpbmt
~ # 
```
