From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.30.2 -> 1.30.3; nginxMainline: 1.31.1 -> 1.31.2
Date: Fri, 19 Jun 2026 09:56:12 +0000
Message-ID: <533009.c4750501344@nixpkgs.nixlore.dev>
In-Reply-To: <533009@nixpkgs.nixlore.dev>
References: <533009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533009#issuecomment-4750501344
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run the package/nixos tests with `nix-build -A nginxMainline.tests -A nginx.tests`, I get one test failure for `/nix/store/4ld1nf6c4288w8wx5ynglf3bjlrmldb4-vm-test-run-nginx-etag.drv`. On master, it works fine.

Log
<pre>`
Machine state will be reset. To keep it, pass --keep-machine-state
[1m[32mstart all VLans[0m
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
[1m[32mrun the VM test script[0m
additionally exposed symbols:
    client, server,
    vlan1,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
[1m[32mstart all VMs[0m
client: starting vm
server: starting vm
client: QEMU running (pid 14)
[2mclient # Disk image does not exist, creating the virtualisation disk image...[0m
[2mclient # Formatting '/build/vm-state-client/tmp.q35K0JTb1a', fmt=raw size=1073741824[0m
[2mclient # mke2fs 1.47.3 (8-Jul-2025)[0m
[2mclient # Discarding device blocks:      0/262144             done[0m
[2mclient # Creating filesystem with 262144 4k blocks and 65536 inodes[0m
[2mclient # Filesystem UUID: 9db1eb27-dc16-4e30-9cc5-e5bd230324d8[0m
[2mclient # Superblock backups stored on blocks:[0m
[2mclient # 	32768, 98304, 163840, 229376[0m
[2mclient # [0m
[2mclient # Allocating group tables: 0/8   done[0m
[2mclient # Writing inode tables: 0/8   done[0m
[2mclient # Creating journal (8192 blocks): done[0m
[2mclient # Writing superblocks and filesystem accounting information: 0/8   done[0m
[2mclient # [0m
[2mclient # Virtualisation disk image created.[0m
[2mclient # qemu-system-x86_64: Could not access KVM kernel module: Permission denied[0m
[2mclient # qemu-system-x86_64: failed to initialize kvm: Permission denied[0m
[2mclient # qemu-system-x86_64: falling back to tcg[0m
[2mserver # Disk image does not exist, creating the virtualisation disk image...[0m
server: QEMU running (pid 15)
[2mserver # Formatting '/build/vm-state-server/tmp.6fkkcIHkD9', fmt=raw size=1073741824[0m
[2mserver # mke2fs 1.47.3 (8-Jul-2025)[0m
[2mserver # Discarding device blocks:      0/262144             done[0m
[2mserver # Creating filesystem with 262144 4k blocks and 65536 inodes[0m
[2mserver # Filesystem UUID: 8cfd28ce-4c50-4972-bb19-ad9836a1cb0f[0m
[2mserver # Superblock backups stored on blocks:[0m
[2mserver # 	32768, 98304, 163840, 229376[0m
[2mserver # [0m
(finished: start all VMs, in 0.22 seconds)
[2mserver # Allocating group tables: 0/8   done[0m
server: [1m[32mwaiting for unit nginx.service[0m
[2mserver # Writing inode tables: 0/8   done[0m
server: [1m[32mwaiting for the VM to finish booting[0m
[2mserver # Creating journal (8192 blocks): done[0m
[2mserver # Writing superblocks and filesystem accounting information: 0/8   done[0m
[2mserver # [0m
[2mserver # Virtualisation disk image created.[0m
[2mserver # qemu-system-x86_64: Could not access KVM kernel module: Permission denied[0m
[2mserver # qemu-system-x86_64: failed to initialize kvm: Permission denied[0m
[2mserver # qemu-system-x86_64: falling back to tcg[0m
[2mclient # c[?7l[2J[0mSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)[0m
[2mserver # c[?7l[2J[0mSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)[0m
[2mclient # [0m
[2mclient # [0m
[2mclient # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1950+3EF31950 CA00[0m
[2mclient # Press Ctrl-B to configure iPXE (PCI 00:03.0)...[0m
[2mclient # [0m
[2mclient # [0m
[2mclient # [0m
[2mclient # [0m
[2mserver # [0m
[2mserver # [0m
[2mclient # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1950 3EF31950 CB00[0m
[2mserver # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1950+3EF31950 CA00[0m
[2mclient # Press Ctrl-B to configure iPXE (PCI 00:09.0)...[0m
[2mclient # [0m
[2mclient # [0m
[2mserver # Press Ctrl-B to configure iPXE (PCI 00:03.0)...[0m
[2mserver # [0m
[2mserver # [0m
[2mserver # [0m
[2mserver # [0m
[2mserver # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1950 3EF31950 CB00[0m
[2mserver # Press Ctrl-B to configure iPXE (PCI 00:09.0)...[0m
[2mserver # [0m
[2mserver # [0m
[2mclient # Booting from ROM...[0m
[2mserver # Booting from ROM...[0m
[2mclient # Probing EDD (edd=off to disable)... oc[?7l[2J[    0.000000] Linux version 6.18.35 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU ld (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT_DYNAMIC Tue Jun  9 10:28:53 UTC 2026[0m
[2mclient # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/b7pdn0mhvg78sqqv4pq9jwh5sf13fb74-nixos-system-client-test/init regInfo=/nix/store/08icjyfqs201925pgckqf4xbj3lnd0cq-closure-info/registration console=ttyS0,115200n8 console=tty0[0m
[2mclient # [    0.000000] BIOS-provided physical RAM map:[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved[0m
[2mclient # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved[0m
[2mclient # [    0.000000] NX (Execute Disable) protection: active[0m
[2mclient # [    0.000000] APIC: Static calls initialized[0m
[2mclient # [    0.000000] SMBIOS 2.8 present.[0m
[2mclient # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014[0m
[2mclient # [    0.000000] DMI: Memory slots populated: 1/1[0m
[2mclient # [    0.000000] tsc: Fast TSC calibration using PIT[0m
[2mclient # [    0.000000] tsc: Detected 2400.004 MHz processor[0m
[2mclient # [    0.022859] last_pfn = 0x3ffdb max_arch_pfn = 0x10000000000[0m
[2mclient # [    0.023952] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs[0m
[2mclient # [    0.024248] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT[0m
[2mclient # [    0.062564] found SMP MP-table at [mem 0x000f5470-0x000f547f][0m
[2mclient # [    0.065836] Using GB pages for direct mapping[0m
[2mclient # [    0.071113] RAMDISK: [mem 0x3e4ef000-0x3ffcffff][0m
[2mclient # [    0.071873] ACPI: Early table checksum verification disabled[0m
[2mclient # [    0.072663] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )[0m
[2mclient # [    0.073153] ACPI: RSDT 0x000000003FFE23CC 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient # [    0.074307] ACPI: FACP 0x000000003FFE2280 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient # [    0.075530] ACPI: DSDT 0x000000003FFE0040 002240 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient # [    0.075686] ACPI: FACS 0x000000003FFE0000 000040[0m
[2mclient # [    0.075795] ACPI: APIC 0x000000003FFE22F4 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient # [    0.075852] ACPI: HPET 0x000000003FFE236C 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient # [    0.075901] ACPI: WAET 0x000000003FFE23A4 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient # [    0.076068] ACPI: Reserving FACP table memory at [mem 0x3ffe2280-0x3ffe22f3][0m
[2mclient # [    0.076119] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe227f][0m
[2mclient # [    0.076145] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f][0m
[2mclient # [    0.076162] ACPI: Reserving APIC table memory at [mem 0x3ffe22f4-0x3ffe236b][0m
[2mclient # [    0.076172] ACPI: Reserving HPET table memory at [mem 0x3ffe236c-0x3ffe23a3][0m
[2mclient # [    0.076182] ACPI: Reserving WAET table memory at [mem 0x3ffe23a4-0x3ffe23cb][0m
[2mclient # [    0.084262] No NUMA configuration found[0m
[2mclient # [    0.084304] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff][0m
[2mclient # [    0.085322] NODE_DATA(0) allocated [mem 0x3ffd5780-0x3ffdacff][0m
[2mclient # [    0.091239] Zone ranges:[0m
[2mclient # [    0.091285]   DMA      [mem 0x0000000000001000-0x0000000000ffffff][0m
[2mclient # [    0.091414]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff][0m
[2mclient # [    0.091437]   Normal   empty[0m
[2mclient # [    0.091468]   Device   empty[0m
[2mclient # [    0.091491] Movable zone start for each node[0m
[2mclient # [    0.091543] Early memory node ranges[0m
[2mclient # [    0.091592]   node   0: [mem 0x0000000000001000-0x000000000009efff][0m
[2mclient # [    0.091852]   node   0: [mem 0x0000000000100000-0x000000003ffdafff][0m
[2mclient # [    0.092088] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff][0m
[2mclient # [    0.093845] On node 0, zone DMA: 1 pages in unavailable ranges[0m
[2mclient # [    0.094394] On node 0, zone DMA: 97 pages in unavailable ranges[0m
[2mclient # [    0.113092] On node 0, zone DMA32: 37 pages in unavailable ranges[0m
[2mclient # [    0.113936] ACPI: PM-Timer IO Port: 0x608[0m
[2mclient # [    0.114749] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])[0m
[2mclient # [    0.115494] IOAPIC[0]: apic_id 0, version 32, address 0xfec00000, GSI 0-23[0m
[2mclient # [    0.115713] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)[0m
[2mclient # [    0.116181] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)[0m
[2mclient # [    0.116275] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)[0m
[2mclient # [    0.116444] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)[0m
[2mclient # [    0.116465] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)[0m
[2mclient # [    0.116790] ACPI: Using ACPI (MADT) for SMP configuration information[0m
[2mclient # [    0.116877] ACPI: HPET id: 0x8086a201 base: 0xfed00000[0m
[2mclient # [    0.117549] CPU topo: Max. logical packages:   1[0m
[2mclient # [    0.117576] CPU topo: Max. logical dies:       1[0m
[2mclient # [    0.117595] CPU topo: Max. dies per package:   1[0m
[2mclient # [    0.117693] CPU topo: Max. threads per core:   1[0m
[2mclient # [    0.117954] CPU topo: Num. cores per package:     1[0m
[2mclient # [    0.117986] CPU topo: Num. threads per package:   1[0m
[2mclient # [    0.118005] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs[0m
[2mclient # [    0.119419] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff][0m
[2mclient # [    0.119477] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff][0m
[2mclient # [    0.119675] [mem 0x40000000-0xfffbffff] available for PCI devices[0m
[2mclient # [    0.119775] Booting paravirtualized kernel on bare hardware[0m
[2mclient # [    0.120659] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns[0m
[2mclient # [    0.140558] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1[0m
[2mclient # [    0.145202] percpu: Embedded 98 pages/cpu s278528 r8192 d114688 u2097152[0m
[2mclient # [    0.147429] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/b7pdn0mhvg78sqqv4pq9jwh5sf13fb74-nixos-system-client-test/init regInfo=/nix/store/08icjyfqs201925pgckqf4xbj3lnd0cq-closure-info/registration console=ttyS0,115200n8 console=tty0[0m
[2mclient # [    0.150575] Unknown kernel command line parameters "regInfo=/nix/store/08icjyfqs201925pgckqf4xbj3lnd0cq-closure-info/registration", will be passed to user space.[0m
[2mclient # [    0.151770] random: crng init done[0m
[2mclient # [    0.151916] printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes[0m
[2mclient # [    0.152533] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)[0m
[2mclient # [    0.153201] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)[0m
[2mclient # [    0.158814] Fallback order for Node 0: 0[0m
[2mclient # [    0.159344] Built 1 zonelists, mobility grouping on.  Total pages: 262009[0m
[2mclient # [    0.159379] Policy zone: DMA32[0m
[2mclient # [    0.162642] mem auto-init: stack:all(zero), heap alloc:on, heap free:off[0m
[2mclient # [    0.201044] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1[0m
[2mclient # [    0.206797] allocated 2097152 bytes of page_ext[0m
[2mclient # [    0.282973] ftrace: allocating 48584 entries in 192 pages[0m
[2mclient # [    0.283349] ftrace: allocated 192 pages with 2 groups[0m
[2mclient # [    0.299823] Dynamic Preempt: lazy[0m
[2mclient # [    0.306669] rcu: Preemptible hierarchical RCU implementation.[0m
[2mclient # [    0.306690] rcu: 	RCU event tracing is enabled.[0m
[2mclient # [    0.306731] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.[0m
[2mclient # [    0.306932] 	Trampoline variant of Tasks RCU enabled.[0m
[2mclient # [    0.306948] 	Rude variant of Tasks RCU enabled.[0m
[2mclient # [    0.306962] 	Tracing variant of Tasks RCU enabled.[0m
[2mclient # [    0.307157] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.[0m
[2mclient # [    0.307213] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1[0m
[2mclient # [    0.309463] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.[0m
[2mclient # [    0.309504] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.[0m
[2mclient # [    0.309526] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.[0m
[2mclient # [    0.377864] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16[0m
[2mclient # [    0.395282] rcu: srcu_init: Setting srcu_struct sizes based on contention.[0m
[2mclient # [    0.403450] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)[0m
[2mclient # [    0.412632] Console: colour VGA+ 80x25[0m
[2mclient # [    0.413340] printk: legacy console [tty0] enabled[0m
[2mclient # [    0.427900] printk: legacy console [ttyS0] enabled[0m
[2mclient # [    0.450822] ACPI: Core revision 20250807[0m
[2mclient # [    0.461289] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns[0m
[2mclient # [    0.469887] APIC: Switch to symmetric I/O mode setup[0m
[2mclient # [    0.471992] x2apic: IRQ remapping doesn't support X2APIC mode[0m
[2mserver # Probing EDD (edd=off to disable)... oc[?7l[2J[    0.000000] Linux version 6.18.35 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU ld (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT_DYNAMIC Tue Jun  9 10:28:53 UTC 2026[0m
[2mserver # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/3x7vhjry4cv51na09igqv68k99gzyzzm-nixos-system-server-test/init regInfo=/nix/store/iqmxblj0pnyiv4g3m00l71w0khfanrkz-closure-info/registration console=ttyS0,115200n8 console=tty0[0m
[2mserver # [    0.000000] BIOS-provided physical RAM map:[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved[0m
[2mserver # [    0.000000] NX (Execute Disable) protection: active[0m
[2mserver # [    0.000000] APIC: Static calls initialized[0m
[2mserver # [    0.000000] SMBIOS 2.8 present.[0m
[2mserver # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014[0m
[2mserver # [    0.000000] DMI: Memory slots populated: 1/1[0m
[2mserver # [    0.000000] tsc: Fast TSC calibration using PIT[0m
[2mserver # [    0.000000] tsc: Detected 2400.010 MHz processor[0m
[2mserver # [    0.022862] last_pfn = 0x3ffdb max_arch_pfn = 0x10000000000[0m
[2mserver # [    0.023938] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs[0m
[2mserver # [    0.024213] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT[0m
[2mserver # [    0.063992] found SMP MP-table at [mem 0x000f5470-0x000f547f][0m
[2mserver # [    0.067389] Using GB pages for direct mapping[0m
[2mserver # [    0.073857] RAMDISK: [mem 0x3e4ee000-0x3ffcffff][0m
[2mclient # [    0.480487] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1[0m
[2mserver # [    0.074587] ACPI: Early table checksum verification disabled[0m
[2mserver # [    0.075356] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )[0m
[2mserver # [    0.075846] ACPI: RSDT 0x000000003FFE23CC 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mserver # [    0.077028] ACPI: FACP 0x000000003FFE2280 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mserver # [    0.078065] ACPI: DSDT 0x000000003FFE0040 002240 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mserver # [    0.078221] ACPI: FACS 0x000000003FFE0000 000040[0m
[2mserver # [    0.078331] ACPI: APIC 0x000000003FFE22F4 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mserver # [    0.078387] ACPI: HPET 0x000000003FFE236C 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mserver # [    0.078437] ACPI: WAET 0x000000003FFE23A4 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mserver # [    0.078604] ACPI: Reserving FACP table memory at [mem 0x3ffe2280-0x3ffe22f3][0m
[2mserver # [    0.078655] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe227f][0m
[2mserver # [    0.078671] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f][0m
[2mserver # [    0.078681] ACPI: Reserving APIC table memory at [mem 0x3ffe22f4-0x3ffe236b][0m
[2mserver # [    0.078692] ACPI: Reserving HPET table memory at [mem 0x3ffe236c-0x3ffe23a3][0m
[2mserver # [    0.078701] ACPI: Reserving WAET table memory at [mem 0x3ffe23a4-0x3ffe23cb][0m
[2mserver # [    0.086728] No NUMA configuration found[0m
[2mserver # [    0.086768] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff][0m
[2mserver # [    0.087775] NODE_DATA(0) allocated [mem 0x3ffd5780-0x3ffdacff][0m
[2mserver # [    0.093843] Zone ranges:[0m
[2mserver # [    0.093891]   DMA      [mem 0x0000000000001000-0x0000000000ffffff][0m
[2mserver # [    0.094017]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff][0m
[2mserver # [    0.094041]   Normal   empty[0m
[2mserver # [    0.094073]   Device   empty[0m
[2mserver # [    0.094097] Movable zone start for each node[0m
[2mserver # [    0.094149] Early memory node ranges[0m
[2mserver # [    0.094198]   node   0: [mem 0x0000000000001000-0x000000000009efff][0m
[2mserver # [    0.094460]   node   0: [mem 0x0000000000100000-0x000000003ffdafff][0m
[2mserver # [    0.094699] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff][0m
[2mserver # [    0.096416] On node 0, zone DMA: 1 pages in unavailable ranges[0m
[2mserver # [    0.096955] On node 0, zone DMA: 97 pages in unavailable ranges[0m
[2mserver # [    0.115576] On node 0, zone DMA32: 37 pages in unavailable ranges[0m
[2mserver # [    0.116359] ACPI: PM-Timer IO Port: 0x608[0m
[2mserver # [    0.117153] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])[0m
[2mserver # [    0.117886] IOAPIC[0]: apic_id 0, version 32, address 0xfec00000, GSI 0-23[0m
[2mserver # [    0.118106] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)[0m
[2mclient # [    0.487615] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x22983b44418, max_idle_ns: 440795259572 ns[0m
[2mserver # [    0.118551] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)[0m
[2mserver # [    0.118644] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)[0m
[2mserver # [    0.118812] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)[0m
[2mserver # [    0.118841] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)[0m
[2mserver # [    0.119168] ACPI: Using ACPI (MADT) for SMP configuration information[0m
[2mserver # [    0.119257] ACPI: HPET id: 0x8086a201 base: 0xfed00000[0m
[2mserver # [    0.119980] CPU topo: Max. logical packages:   1[0m
[2mserver # [    0.120008] CPU topo: Max. logical dies:       1[0m
[2mserver # [    0.120029] CPU topo: Max. dies per package:   1[0m
[2mserver # [    0.120133] CPU topo: Max. threads per core:   1[0m
[2mserver # [    0.120414] CPU topo: Num. cores per package:     1[0m
[2mserver # [    0.120448] CPU topo: Num. threads per package:   1[0m
[2mserver # [    0.120466] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs[0m
[2mclient # [    0.490400] Calibrating delay loop (skipped), value calculated using timer frequency.. 4800.00 BogoMIPS (lpj=2400004)[0m
[2mserver # [    0.121858] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff][0m
[2mserver # [    0.121916] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff][0m
[2mserver # [    0.122099] [mem 0x40000000-0xfffbffff] available for PCI devices[0m
[2mserver # [    0.122200] Booting paravirtualized kernel on bare hardware[0m
[2mserver # [    0.123074] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns[0m
[2mserver # [    0.142805] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1[0m
[2mserver # [    0.147292] percpu: Embedded 98 pages/cpu s278528 r8192 d114688 u2097152[0m
[2mserver # [    0.149498] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/3x7vhjry4cv51na09igqv68k99gzyzzm-nixos-system-server-test/init regInfo=/nix/store/iqmxblj0pnyiv4g3m00l71w0khfanrkz-closure-info/registration console=ttyS0,115200n8 console=tty0[0m
[2mserver # [    0.152654] Unknown kernel command line parameters "regInfo=/nix/store/iqmxblj0pnyiv4g3m00l71w0khfanrkz-closure-info/registration", will be passed to user space.[0m
[2mserver # [    0.153851] random: crng init done[0m
[2mserver # [    0.153996] printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes[0m
[2mserver # [    0.154597] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)[0m
[2mserver # [    0.155264] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)[0m
[2mserver # [    0.160804] Fallback order for Node 0: 0[0m
[2mserver # [    0.161326] Built 1 zonelists, mobility grouping on.  Total pages: 262009[0m
[2mserver # [    0.161360] Policy zone: DMA32[0m
[2mserver # [    0.164595] mem auto-init: stack:all(zero), heap alloc:on, heap free:off[0m
[2mserver # [    0.203061] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1[0m
[2mserver # [    0.208710] allocated 2097152 bytes of page_ext[0m
[2mserver # [    0.283389] ftrace: allocating 48584 entries in 192 pages[0m
[2mserver # [    0.283733] ftrace: allocated 192 pages with 2 groups[0m
[2mserver # [    0.299807] Dynamic Preempt: lazy[0m
[2mserver # [    0.306354] rcu: Preemptible hierarchical RCU implementation.[0m
[2mserver # [    0.306375] rcu: 	RCU event tracing is enabled.[0m
[2mserver # [    0.306415] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.[0m
[2mserver # [    0.306616] 	Trampoline variant of Tasks RCU enabled.[0m
[2mserver # [    0.306632] 	Rude variant of Tasks RCU enabled.[0m
[2mserver # [    0.306645] 	Tracing variant of Tasks RCU enabled.[0m
[2mserver # [    0.306840] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.[0m
[2mserver # [    0.306895] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1[0m
[2mserver # [    0.309225] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.[0m
[2mserver # [    0.309265] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.[0m
[2mserver # [    0.309288] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.[0m
[2mserver # [    0.376958] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16[0m
[2mserver # [    0.397060] rcu: srcu_init: Setting srcu_struct sizes based on contention.[0m
[2mserver # [    0.408270] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)[0m
[2mserver # [    0.417664] Console: colour VGA+ 80x25[0m
[2mserver # [    0.418368] printk: legacy console [tty0] enabled[0m
[2mserver # [    0.433443] printk: legacy console [ttyS0] enabled[0m
[2mserver # [    0.460632] ACPI: Core revision 20250807[0m
[2mserver # [    0.471272] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns[0m
[2mclient # [    0.498429] x86/cpu: User Mode Instruction Prevention (UMIP) activated[0m
[2mserver # [    0.481232] APIC: Switch to symmetric I/O mode setup[0m
[2mserver # [    0.482657] x2apic: IRQ remapping doesn't support X2APIC mode[0m
[2mclient # [    0.514947] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0[0m
[2mclient # [    0.515462] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0[0m
[2mclient # [    0.518895] mitigations: Enabled attack vectors: user_kernel, user_user, guest_host, guest_guest, SMT mitigations: auto[0m
[2mclient # [    0.521037] Speculative Store Bypass: Vulnerable[0m
[2mclient # [    0.521977] Spectre V2 : Mitigation: Retpolines[0m
[2mclient # [    0.522515] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization[0m
[2mserver # [    0.491784] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1[0m
[2mclient # [    0.523296] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT[0m
[2mserver # [    0.498683] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x229840d1729, max_idle_ns: 440795276167 ns[0m
[2mserver # [    0.501475] Calibrating delay loop (skipped), value calculated using timer frequency.. 4800.02 BogoMIPS (lpj=2400010)[0m
[2mclient # [    0.529700] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'[0m
[2mclient # [    0.534981] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'[0m
[2mclient # [    0.535367] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'[0m
[2mclient # [    0.535687] x86/fpu: Supporting XSAVE feature 0x008: 'MPX bounds registers'[0m
[2mclient # [    0.536007] x86/fpu: Supporting XSAVE feature 0x010: 'MPX CSR'[0m
[2mclient # [    0.536446] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'[0m
[2mclient # [    0.537247] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256[0m
[2mclient # [    0.537827] x86/fpu: xstate_offset[3]:  960, xstate_sizes[3]:   64[0m
[2mclient # [    0.538156] x86/fpu: xstate_offset[4]: 1024, xstate_sizes[4]:   64[0m
[2mclient # [    0.538471] x86/fpu: xstate_offset[9]: 2688, xstate_sizes[9]:    8[0m
[2mclient # [    0.539159] x86/fpu: Enabled xstate features 0x21f, context size is 2696 bytes, using 'standard' format.[0m
[2mserver # [    0.505676] x86/cpu: User Mode Instruction Prevention (UMIP) activated[0m
[2mserver # [    0.526291] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0[0m
[2mserver # [    0.526799] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0[0m
[2mserver # [    0.530379] mitigations: Enabled attack vectors: user_kernel, user_user, guest_host, guest_guest, SMT mitigations: auto[0m
[2mserver # [    0.532308] Speculative Store Bypass: Vulnerable[0m
[2mserver # [    0.533355] Spectre V2 : Mitigation: Retpolines[0m
[2mserver # [    0.534137] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization[0m
[2mserver # [    0.535025] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT[0m
[2mserver # [    0.543502] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'[0m
[2mserver # [    0.548515] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'[0m
[2mserver # [    0.548932] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'[0m
[2mserver # [    0.549262] x86/fpu: Supporting XSAVE feature 0x008: 'MPX bounds registers'[0m
[2mserver # [    0.549922] x86/fpu: Supporting XSAVE feature 0x010: 'MPX CSR'[0m
[2mserver # [    0.550441] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'[0m
[2mserver # [    0.551145] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256[0m
[2mserver # [    0.551976] x86/fpu: xstate_offset[3]:  960, xstate_sizes[3]:   64[0m
[2mserver # [    0.552355] x86/fpu: xstate_offset[4]: 1024, xstate_sizes[4]:   64[0m
[2mserver # [    0.552698] x86/fpu: xstate_offset[9]: 2688, xstate_sizes[9]:    8[0m
[2mserver # [    0.553213] x86/fpu: Enabled xstate features 0x21f, context size is 2696 bytes, using 'standard' format.[0m
[2mclient # [    1.282412] Freeing SMP alternatives memory: 44K[0m
[2mclient # [    1.284839] pid_max: default: 32768 minimum: 301[0m
[2mclient # [    1.301278] LSM: initializing lsm=capability,landlock,yama,bpf,ima[0m
[2mclient # [    1.305974] landlock: Up and running.[0m
[2mclient # [    1.306926] Yama: becoming mindful.[0m
[2mclient # [    1.309534] LSM support for eBPF active[0m
[2mclient # [    1.317250] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    1.275045] Freeing SMP alternatives memory: 44K[0m
[2mclient # [    1.317817] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    1.277562] pid_max: default: 32768 minimum: 301[0m
[2mserver # [    1.294066] LSM: initializing lsm=capability,landlock,yama,bpf,ima[0m
[2mserver # [    1.299042] landlock: Up and running.[0m
[2mserver # [    1.300047] Yama: becoming mindful.[0m
[2mserver # [    1.302617] LSM support for eBPF active[0m
[2mserver # [    1.309181] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    1.309717] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mclient # [    1.485749] smpboot: CPU0: AMD QEMU TCG CPU version 2.5+ (family: 0x6, model: 0x6, stepping: 0x3)[0m
[2mclient # [    1.512352] Performance Events: PMU not available due to virtualization, using software events only.[0m
[2mclient # [    1.514958] signal: max sigframe size: 3632[0m
[2mserver # [    1.476887] smpboot: CPU0: AMD QEMU TCG CPU version 2.5+ (family: 0x6, model: 0x6, stepping: 0x3)[0m
[2mclient # [    1.518802] rcu: Hierarchical SRCU implementation.[0m
[2mclient # [    1.519119] rcu: 	Max phase no-delay instances is 400.[0m
[2mclient # [    1.537103] NMI watchdog: Perf NMI watchdog permanently disabled[0m
[2mclient # [    1.542375] smp: Bringing up secondary CPUs ...[0m
[2mclient # [    1.545630] smp: Brought up 1 node, 1 CPU[0m
[2mclient # [    1.546092] smpboot: Total of 1 processors activated (4800.00 BogoMIPS)[0m
[2mserver # [    1.504335] Performance Events: PMU not available due to virtualization, using software events only.[0m
[2mserver # [    1.507074] signal: max sigframe size: 3632[0m
[2mserver # [    1.510681] rcu: Hierarchical SRCU implementation.[0m
[2mserver # [    1.510969] rcu: 	Max phase no-delay instances is 400.[0m
[2mclient # [    1.560596] Memory: 942596K/1048036K available (17155K kernel code, 2721K rwdata, 13560K rodata, 3640K init, 3016K bss, 98048K reserved, 0K cma-reserved)[0m
[2mserver # [    1.526648] NMI watchdog: Perf NMI watchdog permanently disabled[0m
[2mclient # [    1.574811] devtmpfs: initialized[0m
[2mserver # [    1.533613] smp: Bringing up secondary CPUs ...[0m
[2mserver # [    1.537171] smp: Brought up 1 node, 1 CPU[0m
[2mserver # [    1.537580] smpboot: Total of 1 processors activated (4800.02 BogoMIPS)[0m
[2mclient # [    1.584446] x86/mm: Memory block size: 128MB[0m
[2mserver # [    1.552958] Memory: 942648K/1048036K available (17155K kernel code, 2721K rwdata, 13560K rodata, 3640K init, 3016K bss, 98052K reserved, 0K cma-reserved)[0m
[2mclient # [    1.606097] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns[0m
[2mclient # [    1.608300] posixtimers hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mclient # [    1.609385] futex hash table entries: 256 (16384 bytes on 1 NUMA nodes, total 16 KiB, linear).[0m
[2mserver # [    1.567637] devtmpfs: initialized[0m
[2mclient # [    1.616561] pinctrl core: initialized pinctrl subsystem[0m
[2mserver # [    1.577243] x86/mm: Memory block size: 128MB[0m
[2mclient # [    1.630389] PM: RTC time: 09:24:30, date: 2026-06-19[0m
[2mserver # [    1.598766] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns[0m
[2mserver # [    1.601478] posixtimers hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mserver # [    1.602537] futex hash table entries: 256 (16384 bytes on 1 NUMA nodes, total 16 KiB, linear).[0m
[2mserver # [    1.609089] pinctrl core: initialized pinctrl subsystem[0m
[2mclient # [    1.665178] NET: Registered PF_NETLINK/PF_ROUTE protocol family[0m
[2mserver # [    1.622685] PM: RTC time: 09:24:30, date: 2026-06-19[0m
[2mclient # [    1.673569] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations[0m
[2mclient # [    1.675243] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations[0m
[2mclient # [    1.676853] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations[0m
[2mclient # [    1.677629] audit: initializing netlink subsys (disabled)[0m
[2mclient # [    1.682347] audit: type=2000 audit(1781861070.210:1): state=initialized audit_enabled=0 res=1[0m
[2mclient # [    1.692312] thermal_sys: Registered thermal governor 'fair_share'[0m
[2mclient # [    1.692380] thermal_sys: Registered thermal governor 'bang_bang'[0m
[2mclient # [    1.692793] thermal_sys: Registered thermal governor 'step_wise'[0m
[2mclient # [    1.693069] thermal_sys: Registered thermal governor 'user_space'[0m
[2mclient # [    1.693320] thermal_sys: Registered thermal governor 'power_allocator'[0m
[2mclient # [    1.694837] cpuidle: using governor menu[0m
[2mclient # [    1.698792] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5[0m
[2mserver # [    1.658587] NET: Registered PF_NETLINK/PF_ROUTE protocol family[0m
[2mclient # [    1.704399] PCI: Using configuration type 1 for base access[0m
[2mserver # [    1.667188] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations[0m
[2mclient # [    1.711127] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.[0m
[2mserver # [    1.669378] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations[0m
[2mserver # [    1.670589] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations[0m
[2mserver # [    1.671312] audit: initializing netlink subsys (disabled)[0m
[2mserver # [    1.675394] audit: type=2000 audit(1781861070.193:1): state=initialized audit_enabled=0 res=1[0m
[2mserver # [    1.685983] thermal_sys: Registered thermal governor 'fair_share'[0m
[2mserver # [    1.686054] thermal_sys: Registered thermal governor 'bang_bang'[0m
[2mserver # [    1.686383] thermal_sys: Registered thermal governor 'step_wise'[0m
[2mserver # [    1.686678] thermal_sys: Registered thermal governor 'user_space'[0m
[2mserver # [    1.686936] thermal_sys: Registered thermal governor 'power_allocator'[0m
[2mserver # [    1.688543] cpuidle: using governor menu[0m
[2mserver # [    1.692547] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5[0m
[2mclient # [    1.741043] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages[0m
[2mclient # [    1.741451] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page[0m
[2mclient # [    1.741824] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages[0m
[2mclient # [    1.742111] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page[0m
[2mserver # [    1.698937] PCI: Using configuration type 1 for base access[0m
[2mserver # [    1.705193] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.[0m
[2mserver # [    1.733014] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages[0m
[2mserver # [    1.733400] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page[0m
[2mserver # [    1.733744] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages[0m
[2mserver # [    1.734121] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page[0m
[2mclient # [    1.833101] ACPI: Added _OSI(Module Device)[0m
[2mclient # [    1.833429] ACPI: Added _OSI(Processor Device)[0m
[2mclient # [    1.833714] ACPI: Added _OSI(Processor Aggregator Device)[0m
[2mserver # [    1.821687] ACPI: Added _OSI(Module Device)[0m
[2mserver # [    1.825956] ACPI: Added _OSI(Processor Device)[0m
[2mserver # [    1.826193] ACPI: Added _OSI(Processor Aggregator Device)[0m
[2mclient # [    1.979143] ACPI: 1 ACPI AML tables successfully acquired and loaded[0m
[2mserver # [    1.964997] ACPI: 1 ACPI AML tables successfully acquired and loaded[0m
[2mclient # [    2.064687] ACPI: Interpreter enabled[0m
[2mclient # [    2.071236] ACPI: PM: (supports S0 S3 S4 S5)[0m
[2mclient # [    2.071535] ACPI: Using IOAPIC for interrupt routing[0m
[2mclient # [    2.076685] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug[0m
[2mclient # [    2.077208] PCI: Using E820 reservations for host bridge windows[0m
[2mclient # [    2.090923] ACPI: Enabled 2 GPEs in block 00 to 0F[0m
[2mserver # [    2.047939] ACPI: Interpreter enabled[0m
[2mserver # [    2.054427] ACPI: PM: (supports S0 S3 S4 S5)[0m
[2mserver # [    2.054729] ACPI: Using IOAPIC for interrupt routing[0m
[2mserver # [    2.060098] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug[0m
[2mserver # [    2.060589] PCI: Using E820 reservations for host bridge windows[0m
[2mserver # [    2.068246] ACPI: Enabled 2 GPEs in block 00 to 0F[0m
[2mclient # [    2.180402] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])[0m
[2mclient # [    2.182137] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3][0m
[2mclient # [    2.182892] acpi PNP0A03:00: _OSC: not requesting OS control; OS requires [ExtendedConfig ASPM ClockPM MSI][0m
[2mclient # [    2.184913] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended configuration space under this bridge[0m
[2mclient # [    2.194522] acpiphp: Slot [3] registered[0m
[2mclient # [    2.195173] acpiphp: Slot [4] registered[0m
[2mclient # [    2.195622] acpiphp: Slot [5] registered[0m
[2mclient # [    2.196245] acpiphp: Slot [6] registered[0m
[2mclient # [    2.196784] acpiphp: Slot [7] registered[0m
[2mclient # [    2.197294] acpiphp: Slot [8] registered[0m
[2mclient # [    2.197822] acpiphp: Slot [9] registered[0m
[2mclient # [    2.198259] acpiphp: Slot [10] registered[0m
[2mclient # [    2.198698] acpiphp: Slot [11] registered[0m
[2mclient # [    2.199247] acpiphp: Slot [12] registered[0m
[2mclient # [    2.199783] acpiphp: Slot [13] registered[0m
[2mclient # [    2.200270] acpiphp: Slot [14] registered[0m
[2mclient # [    2.200824] acpiphp: Slot [15] registered[0m
[2mclient # [    2.201330] acpiphp: Slot [16] registered[0m
[2mclient # [    2.201934] acpiphp: Slot [17] registered[0m
[2mclient # [    2.202385] acpiphp: Slot [18] registered[0m
[2mclient # [    2.203047] acpiphp: Slot [19] registered[0m
[2mclient # [    2.203476] acpiphp: Slot [20] registered[0m
[2mclient # [    2.204004] acpiphp: Slot [21] registered[0m
[2mclient # [    2.204463] acpiphp: Slot [22] registered[0m
[2mclient # [    2.205083] acpiphp: Slot [23] registered[0m
[2mclient # [    2.205542] acpiphp: Slot [24] registered[0m
[2mclient # [    2.206134] acpiphp: Slot [25] registered[0m
[2mclient # [    2.206549] acpiphp: Slot [26] registered[0m
[2mclient # [    2.207155] acpiphp: Slot [27] registered[0m
[2mclient # [    2.207612] acpiphp: Slot [28] registered[0m
[2mclient # [    2.208027] acpiphp: Slot [29] registered[0m
[2mclient # [    2.208514] acpiphp: Slot [30] registered[0m
[2mclient # [    2.209170] acpiphp: Slot [31] registered[0m
[2mclient # [    2.210132] PCI host bridge to bus 0000:00[0m
[2mclient # [    2.211033] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window][0m
[2mclient # [    2.211552] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window][0m
[2mclient # [    2.211984] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window][0m
[2mclient # [    2.212443] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window][0m
[2mclient # [    2.212779] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window][0m
[2mclient # [    2.213457] pci_bus 0000:00: root bus resource [bus 00-ff][0m
[2mserver # [    2.169843] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])[0m
[2mserver # [    2.171829] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3][0m
[2mserver # [    2.172370] acpi PNP0A03:00: _OSC: not requesting OS control; OS requires [ExtendedConfig ASPM ClockPM MSI][0m
[2mserver # [    2.174490] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended configuration space under this bridge[0m
[2mclient # [    2.220509] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint[0m
[2mserver # [    2.184087] acpiphp: Slot [3] registered[0m
[2mserver # [    2.184714] acpiphp: Slot [4] registered[0m
[2mserver # [    2.185153] acpiphp: Slot [5] registered[0m
[2mserver # [    2.185650] acpiphp: Slot [6] registered[0m
[2mserver # [    2.186142] acpiphp: Slot [7] registered[0m
[2mclient # [    2.229955] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint[0m
[2mserver # [    2.186681] acpiphp: Slot [8] registered[0m
[2mserver # [    2.187273] acpiphp: Slot [9] registered[0m
[2mserver # [    2.187749] acpiphp: Slot [10] registered[0m
[2mserver # [    2.188305] acpiphp: Slot [11] registered[0m
[2mclient # [    2.232109] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint[0m
[2mserver # [    2.189013] acpiphp: Slot [12] registered[0m
[2mserver # [    2.189529] acpiphp: Slot [13] registered[0m
[2mserver # [    2.190114] acpiphp: Slot [14] registered[0m
[2mserver # [    2.190628] acpiphp: Slot [15] registered[0m
[2mserver # [    2.191270] acpiphp: Slot [16] registered[0m
[2mclient # [    2.235144] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef][0m
[2mserver # [    2.191752] acpiphp: Slot [17] registered[0m
[2mclient # [    2.235649] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk[0m
[2mserver # [    2.192295] acpiphp: Slot [18] registered[0m
[2mclient # [    2.236168] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk[0m
[2mserver # [    2.193050] acpiphp: Slot [19] registered[0m
[2mclient # [    2.236585] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk[0m
[2mserver # [    2.193587] acpiphp: Slot [20] registered[0m
[2mclient # [    2.237048] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk[0m
[2mserver # [    2.194172] acpiphp: Slot [21] registered[0m
[2mserver # [    2.194669] acpiphp: Slot [22] registered[0m
[2mserver # [    2.195252] acpiphp: Slot [23] registered[0m
[2mserver # [    2.195824] acpiphp: Slot [24] registered[0m
[2mserver # [    2.196384] acpiphp: Slot [25] registered[0m
[2mclient # [    2.239835] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint[0m
[2mserver # [    2.197006] acpiphp: Slot [26] registered[0m
[2mserver # [    2.197590] acpiphp: Slot [27] registered[0m
[2mserver # [    2.198144] acpiphp: Slot [28] registered[0m
[2mclient # [    2.241543] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f][0m
[2mserver # [    2.198638] acpiphp: Slot [29] registered[0m
[2mserver # [    2.199151] acpiphp: Slot [30] registered[0m
[2mserver # [    2.199742] acpiphp: Slot [31] registered[0m
[2mserver # [    2.200613] PCI host bridge to bus 0000:00[0m
[2mserver # [    2.201595] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window][0m
[2mserver # [    2.202239] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window][0m
[2mserver # [    2.202587] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window][0m
[2mserver # [    2.202936] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window][0m
[2mserver # [    2.203316] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window][0m
[2mserver # [    2.204291] pci_bus 0000:00: root bus resource [bus 00-ff][0m
[2mserver # [    2.211140] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint[0m
[2mclient # [    2.258241] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint[0m
[2mclient # [    2.259393] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI[0m
[2mclient # [    2.259858] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB[0m
[2mclient # [    2.261899] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint[0m
[2mserver # [    2.220483] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint[0m
[2mserver # [    2.222343] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint[0m
[2mclient # [    2.263827] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref][0m
[2mclient # [    2.264244] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff][0m
[2mclient # [    2.264814] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref][0m
[2mserver # [    2.224991] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef][0m
[2mclient # [    2.265673] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff][0m
[2mserver # [    2.225456] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk[0m
[2mserver # [    2.225798] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk[0m
[2mserver # [    2.226293] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk[0m
[2mserver # [    2.226682] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk[0m
[2mclient # [    2.268089] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint[0m
[2mserver # [    2.228598] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint[0m
[2mserver # [    2.229953] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f][0m
[2mclient # [    2.269804] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f][0m
[2mclient # [    2.270979] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff][0m
[2mclient # [    2.272234] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref][0m
[2mclient # [    2.272819] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref][0m
[2mclient # [    2.285969] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint[0m
[2mserver # [    2.247006] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint[0m
[2mserver # [    2.248229] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI[0m
[2mserver # [    2.248667] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB[0m
[2mserver # [    2.250502] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint[0m
[2mclient # [    2.287806] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f][0m
[2mclient # [    2.288797] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff][0m
[2mclient # [    2.289088] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref][0m
[2mserver # [    2.252963] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref][0m
[2mserver # [    2.254088] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff][0m
[2mserver # [    2.254393] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref][0m
[2mserver # [    2.255326] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff][0m
[2mserver # [    2.257433] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint[0m
[2mserver # [    2.258969] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f][0m
[2mserver # [    2.259923] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff][0m
[2mserver # [    2.261061] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref][0m
[2mserver # [    2.261525] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref][0m
[2mclient # [    2.303345] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint[0m
[2mclient # [    2.306749] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf][0m
[2mclient # [    2.307787] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff][0m
[2mclient # [    2.308072] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref][0m
[2mserver # [    2.275615] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint[0m
[2mserver # [    2.279921] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f][0m
[2mserver # [    2.280231] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff][0m
[2mserver # [    2.280537] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref][0m
[2mclient # [    2.321671] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint[0m
[2mclient # [    2.323749] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f][0m
[2mclient # [    2.324061] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff][0m
[2mclient # [    2.324387] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref][0m
[2mserver # [    2.294278] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint[0m
[2mserver # [    2.295926] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf][0m
[2mserver # [    2.296244] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff][0m
[2mserver # [    2.296525] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref][0m
[2mclient # [    2.339084] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint[0m
[2mclient # [    2.340749] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f][0m
[2mclient # [    2.341103] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff][0m
[2mclient # [    2.341937] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref][0m
[2mserver # [    2.310679] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint[0m
[2mserver # [    2.313922] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f][0m
[2mserver # [    2.314923] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff][0m
[2mserver # [    2.315237] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref][0m
[2mclient # [    2.356450] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint[0m
[2mclient # [    2.358749] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f][0m
[2mclient # [    2.359932] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff][0m
[2mclient # [    2.360211] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref][0m
[2mserver # [    2.327565] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint[0m
[2mserver # [    2.329951] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f][0m
[2mserver # [    2.331072] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff][0m
[2mserver # [    2.331381] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref][0m
[2mclient # [    2.375131] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint[0m
[2mclient # [    2.376749] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf][0m
[2mclient # [    2.377075] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff][0m
[2mclient # [    2.377931] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref][0m
[2mclient # [    2.378248] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref][0m
[2mserver # [    2.346376] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint[0m
[2mserver # [    2.347939] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f][0m
[2mserver # [    2.348263] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff][0m
[2mserver # [    2.348913] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref][0m
[2mclient # [    2.393223] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint[0m
[2mclient # [    2.395749] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff][0m
[2mclient # [    2.396789] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref][0m
[2mserver # [    2.362076] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint[0m
[2mserver # [    2.363946] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf][0m
[2mserver # [    2.364254] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff][0m
[2mserver # [    2.364552] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref][0m
[2mserver # [    2.364942] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref][0m
[2mclient # [    2.410105] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint[0m
[2mclient # [    2.411806] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff][0m
[2mclient # [    2.412786] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff][0m
[2mclient # [    2.413937] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref][0m
[2mserver # [    2.380205] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint[0m
[2mserver # [    2.381938] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff][0m
[2mserver # [    2.382392] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref][0m
[2mclient # [    2.428009] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint[0m
[2mclient # [    2.429749] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df][0m
[2mclient # [    2.430072] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff][0m
[2mclient # [    2.430931] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref][0m
[2mserver # [    2.397373] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint[0m
[2mserver # [    2.399998] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff][0m
[2mserver # [    2.400945] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff][0m
[2mserver # [    2.402209] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref][0m
[2mserver # [    2.416283] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint[0m
[2mclient # [    2.456093] ACPI: PCI: Interrupt link LNKA configured for IRQ 10[0m
[2mserver # [    2.417980] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df][0m
[2mserver # [    2.418332] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff][0m
[2mserver # [    2.418936] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref][0m
[2mclient # [    2.458561] ACPI: PCI: Interrupt link LNKB configured for IRQ 10[0m
[2mclient # [    2.460315] ACPI: PCI: Interrupt link LNKC configured for IRQ 11[0m
[2mclient # [    2.462128] ACPI: PCI: Interrupt link LNKD configured for IRQ 11[0m
[2mclient # [    2.463071] ACPI: PCI: Interrupt link LNKS configured for IRQ 9[0m
[2mclient # [    2.472150] iommu: Default domain type: Translated[0m
[2mclient # [    2.472454] iommu: DMA domain TLB invalidation policy: lazy mode[0m
[2mclient # [    2.475226] ACPI: bus type USB registered[0m
[2mclient # [    2.476569] usbcore: registered new interface driver usbfs[0m
[2mclient # [    2.477591] usbcore: registered new interface driver hub[0m
[2mclient # [    2.478264] usbcore: registered new device driver usb[0m
[2mserver # [    2.443027] ACPI: PCI: Interrupt link LNKA configured for IRQ 10[0m
[2mserver # [    2.445249] ACPI: PCI: Interrupt link LNKB configured for IRQ 10[0m
[2mserver # [    2.447042] ACPI: PCI: Interrupt link LNKC configured for IRQ 11[0m
[2mserver # [    2.448699] ACPI: PCI: Interrupt link LNKD configured for IRQ 11[0m
[2mserver # [    2.449526] ACPI: PCI: Interrupt link LNKS configured for IRQ 9[0m
[2mserver # [    2.458448] iommu: Default domain type: Translated[0m
[2mserver # [    2.458748] iommu: DMA domain TLB invalidation policy: lazy mode[0m
[2mserver # [    2.461370] ACPI: bus type USB registered[0m
[2mserver # [    2.462786] usbcore: registered new interface driver usbfs[0m
[2mclient # [    2.501484] NetLabel: Initializing[0m
[2mclient # [    2.501798] NetLabel:  domain hash size = 128[0m
[2mclient # [    2.502034] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO[0m
[2mserver # [    2.463732] usbcore: registered new interface driver hub[0m
[2mserver # [    2.464407] usbcore: registered new device driver usb[0m
[2mclient # [    2.504169] NetLabel:  unlabeled traffic allowed by default[0m
[2mclient # [    2.504590] PCI: Using ACPI for IRQ routing[0m
[2mclient # [    2.514529] pci 0000:00:02.0: vgaarb: setting as boot VGA device[0m
[2mclient # [    2.514749] pci 0000:00:02.0: vgaarb: bridge control possible[0m
[2mclient # [    2.514749] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none[0m
[2mclient # [    2.514862] vgaarb: loaded[0m
[2mclient # [    2.516604] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0[0m
[2mclient # [    2.517107] hpet0: 3 comparators, 64-bit 100.000000 MHz counter[0m
[2mserver # [    2.486503] NetLabel: Initializing[0m
[2mclient # [    2.522749] clocksource: Switched to clocksource tsc-early[0m
[2mserver # [    2.486747] NetLabel:  domain hash size = 128[0m
[2mserver # [    2.487045] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO[0m
[2mserver # [    2.489240] NetLabel:  unlabeled traffic allowed by default[0m
[2mserver # [    2.489676] PCI: Using ACPI for IRQ routing[0m
[2mserver # [    2.498887] pci 0000:00:02.0: vgaarb: setting as boot VGA device[0m
[2mserver # [    2.498887] pci 0000:00:02.0: vgaarb: bridge control possible[0m
[2mserver # [    2.498887] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none[0m
[2mserver # [    2.498984] vgaarb: loaded[0m
[2mserver # [    2.501383] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0[0m
[2mserver # [    2.501809] hpet0: 3 comparators, 64-bit 100.000000 MHz counter[0m
[2mclient # [    2.546532] VFS: Disk quotas dquot_6.6.0[0m
[2mclient # [    2.547212] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)[0m
[2mserver # [    2.508773] clocksource: Switched to clocksource tsc-early[0m
[2mclient # [    2.555250] pnp: PnP ACPI init[0m
[2mclient # [    2.566301] pnp: PnP ACPI: found 6 devices[0m
[2mserver # [    2.530106] VFS: Disk quotas dquot_6.6.0[0m
[2mserver # [    2.530835] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)[0m
[2mserver # [    2.540848] pnp: PnP ACPI init[0m
[2mserver # [    2.551309] pnp: PnP ACPI: found 6 devices[0m
[2mclient # [    2.618182] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns[0m
[2mclient # [    2.619032] clocksource: Switched to clocksource acpi_pm[0m
[2mclient # [    2.621311] NET: Registered PF_INET protocol family[0m
[2mclient # [    2.624347] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)[0m
[2mserver # [    2.602719] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns[0m
[2mserver # [    2.603690] clocksource: Switched to clocksource acpi_pm[0m
[2mserver # [    2.606029] NET: Registered PF_INET protocol family[0m
[2mserver # [    2.608879] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)[0m
[2mclient # [    2.750348] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mclient # [    2.751968] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)[0m
[2mclient # [    2.752813] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)[0m
[2mclient # [    2.754622] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)[0m
[2mclient # [    2.755355] TCP: Hash tables configured (established 8192 bind 8192)[0m
[2mclient # [    2.758913] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)[0m
[2mclient # [    2.759964] UDP hash table entries: 512 (order: 3, 32768 bytes, linear)[0m
[2mclient # [    2.760967] UDP-Lite hash table entries: 512 (order: 3, 32768 bytes, linear)[0m
[2mclient # [    2.764170] NET: Registered PF_UNIX/PF_LOCAL protocol family[0m
[2mclient # [    2.765495] NET: Registered PF_XDP protocol family[0m
[2mclient # [    2.767556] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window][0m
[2mclient # [    2.768089] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window][0m
[2mclient # [    2.768372] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window][0m
[2mclient # [    2.768840] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window][0m
[2mclient # [    2.769203] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window][0m
[2mclient # [    2.771352] pci 0000:00:01.0: PIIX3: Enabling Passive Release[0m
[2mclient # [    2.771912] pci 0000:00:00.0: Limiting direct PCI/PCI transfers[0m
[2mserver # [    2.734529] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mserver # [    2.736196] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)[0m
[2mserver # [    2.737155] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)[0m
[2mserver # [    2.739105] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)[0m
[2mserver # [    2.740038] TCP: Hash tables configured (established 8192 bind 8192)[0m
[2mserver # [    2.743559] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)[0m
[2mserver # [    2.744731] UDP hash table entries: 512 (order: 3, 32768 bytes, linear)[0m
[2mserver # [    2.745814] UDP-Lite hash table entries: 512 (order: 3, 32768 bytes, linear)[0m
[2mserver # [    2.749002] NET: Registered PF_UNIX/PF_LOCAL protocol family[0m
[2mserver # [    2.750819] NET: Registered PF_XDP protocol family[0m
[2mserver # [    2.752817] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window][0m
[2mserver # [    2.753269] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window][0m
[2mserver # [    2.753838] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window][0m
[2mserver # [    2.754304] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window][0m
[2mserver # [    2.754896] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window][0m
[2mserver # [    2.757098] pci 0000:00:01.0: PIIX3: Enabling Passive Release[0m
[2mserver # [    2.757759] pci 0000:00:00.0: Limiting direct PCI/PCI transfers[0m
[2mclient # [    2.795654] ACPI: \_SB_.LNKD: Enabled at IRQ 11[0m
[2mclient # [    2.812110] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x7c0 took 38810 usecs[0m
[2mclient # [    2.813183] PCI: CLS 0 bytes, default 64[0m
[2mserver # [    2.780348] ACPI: \_SB_.LNKD: Enabled at IRQ 11[0m
[2mclient # [    2.829933] Trying to unpack rootfs image as initramfs...[0m
[2mserver # [    2.796533] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x7c0 took 37312 usecs[0m
[2mserver # [    2.797697] PCI: CLS 0 bytes, default 64[0m
[2mserver # [    2.812833] Trying to unpack rootfs image as initramfs...[0m
[2mclient # [    3.167194] Initialise system trusted keyrings[0m
[2mclient # [    3.177980] workingset: timestamp_bits=40 max_order=18 bucket_order=0[0m
[2mserver # [    3.145268] Initialise system trusted keyrings[0m
[2mserver # [    3.150381] workingset: timestamp_bits=40 max_order=18 bucket_order=0[0m
[2mclient # [    3.452013] Key type asymmetric registered[0m
[2mclient # [    3.452492] Asymmetric key parser 'x509' registered[0m
[2mclient # [    3.455288] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 248)[0m
[2mclient # [    3.459723] io scheduler mq-deadline registered[0m
[2mclient # [    3.460095] io scheduler kyber registered[0m
[2mserver # [    3.426137] Key type asymmetric registered[0m
[2mserver # [    3.428765] Asymmetric key parser 'x509' registered[0m
[2mserver # [    3.429871] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 248)[0m
[2mserver # [    3.435284] io scheduler mq-deadline registered[0m
[2mserver # [    3.437703] io scheduler kyber registered[0m
[2mclient # [    3.486083] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled[0m
[2mserver # [    3.460955] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled[0m
[2mclient # [    3.503347] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A[0m
[2mserver # [    3.477755] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A[0m
[2mclient # [    3.538743] Linux agpgart interface v0.103[0m
[2mclient # [    3.542184] ACPI: bus type drm_connector registered[0m
[2mserver # [    3.513202] Linux agpgart interface v0.103[0m
[2mserver # [    3.516789] ACPI: bus type drm_connector registered[0m
[2mclient # [    3.564404] usbcore: registered new interface driver usbserial_generic[0m
[2mclient # [    3.565337] usbserial: USB Serial support registered for generic[0m
[2mclient # [    3.567920] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled[0m
[2mclient # [    3.572918] drop_monitor: Initializing network drop monitor service[0m
[2mserver # [    3.539570] usbcore: registered new interface driver usbserial_generic[0m
[2mclient # [    3.577377] NET: Registered PF_INET6 protocol family[0m
[2mserver # [    3.540655] usbserial: USB Serial support registered for generic[0m
[2mserver # [    3.543541] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled[0m
[2mserver # [    3.549135] drop_monitor: Initializing network drop monitor service[0m
[2mserver # [    3.555337] NET: Registered PF_INET6 protocol family[0m
[2mclient # [    3.610074] Segment Routing with IPv6[0m
[2mclient # [    3.610951] In-situ OAM (IOAM) with IPv6[0m
[2mserver # [    3.583888] Segment Routing with IPv6[0m
[2mclient # [    3.622059] IPI shorthand broadcast: enabled[0m
[2mserver # [    3.588915] In-situ OAM (IOAM) with IPv6[0m
[2mserver # [    3.599392] IPI shorthand broadcast: enabled[0m
[2mclient # [    3.724752] sched_clock: Marking stable (3651062969, 73527237)->(3770848796, -46258590)[0m
[2mserver # [    3.696590] sched_clock: Marking stable (3614051092, 82406077)->(3738621810, -42164591)[0m
[2mclient # [    3.736878] registered taskstats version 1[0m
[2mserver # [    3.708798] registered taskstats version 1[0m
[2mclient # [    3.748007] Loading compiled-in X.509 certificates[0m
[2mserver # [    3.721857] Loading compiled-in X.509 certificates[0m
[2mclient # [    3.831811] tsc: Refined TSC clocksource calibration: 2399.987 MHz[0m
[2mclient # [    3.832834] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x22982b3251b, max_idle_ns: 440795323400 ns[0m
[2mserver # [    3.841730] tsc: Refined TSC clocksource calibration: 2399.987 MHz[0m
[2mserver # [    3.842934] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x22982b3251b, max_idle_ns: 440795323400 ns[0m
[2mclient # [    3.919991] Demotion targets for Node 0: null[0m
[2mclient # [    3.925306] Key type .fscrypt registered[0m
[2mclient # [    3.925556] Key type fscrypt-provisioning registered[0m
[2mserver # [    3.893837] Demotion targets for Node 0: null[0m
[2mclient # [    3.936275] ima: No TPM chip found, activating TPM-bypass![0m
[2mserver # [    3.899251] Key type .fscrypt registered[0m
[2mserver # [    3.899709] Key type fscrypt-provisioning registered[0m
[2mclient # [    3.938790] ima: Allocated hash algorithm: sha1[0m
[2mclient # [    3.948419] ima: No architecture policies found[0m
[2mserver # [    3.912838] ima: No TPM chip found, activating TPM-bypass![0m
[2mserver # [    3.913371] ima: Allocated hash algorithm: sha1[0m
[2mserver # [    3.921357] ima: No architecture policies found[0m
[2mclient # [    3.962956] PM:   Magic number: 14:754:424[0m
[2mserver # [    3.935571] PM:   Magic number: 14:754:424[0m
[2mclient # [    3.980109] RAS: Correctable Errors collector initialized.[0m
[2mserver # [    3.952874] RAS: Correctable Errors collector initialized.[0m
[2mclient # [    4.069578] clk: Disabling unused clocks[0m
[2mclient # [    4.070306] PM: genpd: Disabling unused power domains[0m
[2mserver # [    4.047225] clk: Disabling unused clocks[0m
[2mserver # [    4.048008] PM: genpd: Disabling unused power domains[0m
[2mserver # [    6.117054] Freeing initrd memory: 27528K[0m
[2mclient # [    6.174806] Freeing initrd memory: 27524K[0m
[2mserver # [    6.289224] Freeing unused decrypted memory: 2028K[0m
[2mclient # [    6.349046] Freeing unused decrypted memory: 2028K[0m
[2mserver # [    6.398293] Freeing unused kernel image (initmem) memory: 3640K[0m
[2mserver # [    6.399208] Write protecting the kernel read-only data: 32768k[0m
[2mserver # [    6.405304] Freeing unused kernel image (text/rodata gap) memory: 1276K[0m
[2mserver # [    6.407338] Freeing unused kernel image (rodata/data gap) memory: 776K[0m
[2mclient # [    6.460170] Freeing unused kernel image (initmem) memory: 3640K[0m
[2mclient # [    6.461119] Write protecting the kernel read-only data: 32768k[0m
[2mclient # [    6.467749] Freeing unused kernel image (text/rodata gap) memory: 1276K[0m
[2mclient # [    6.469952] Freeing unused kernel image (rodata/data gap) memory: 776K[0m
[2mserver # [    6.672308] x86/mm: Checked W+X mappings: passed, no W+X pages found.[0m
[2mserver # [    6.673313] Run /init as init process[0m
[2mclient # [    6.740790] x86/mm: Checked W+X mappings: passed, no W+X pages found.[0m
[2mclient # [    6.742219] Run /init as init process[0m
[2mserver # [    7.077410] systemd[1]: Inserted module 'autofs4'[0m
[2mclient # [    7.155676] systemd[1]: Inserted module 'autofs4'[0m
[2mserver # [    7.288583] fuse: init (API version 7.45)[0m
[2mclient # [    7.368942] fuse: init (API version 7.45)[0m
[2mserver # [    7.363936] ACPI: \_SB_.LNKC: Enabled at IRQ 10[0m
[2mclient # [    7.445661] ACPI: \_SB_.LNKC: Enabled at IRQ 10[0m
[2mserver # [    7.419543] ACPI: \_SB_.LNKA: Enabled at IRQ 10[0m
[2mserver # [    7.438006] ACPI: \_SB_.LNKB: Enabled at IRQ 11[0m
[2mclient # [    7.502926] ACPI: \_SB_.LNKA: Enabled at IRQ 10[0m
[2mclient # [    7.520911] ACPI: \_SB_.LNKB: Enabled at IRQ 11[0m
[2mserver # [    7.659145] systemd[1]: Successfully made /usr/ read-only.[0m
[2mclient # [    7.747175] systemd[1]: Successfully made /usr/ read-only.[0m
[2mserver # [    8.042021] systemd[1]: systemd 260.1 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)[0m
[2mserver # [    8.047658] systemd[1]: Detected virtualization qemu.[0m
[2mserver # [    8.050761] systemd[1]: Detected architecture x86-64.[0m
[2mserver # [    8.052127] systemd[1]: Running in initrd.[0m
[2mserver # [    8.095201] systemd[1]: Initializing machine ID from random generator.[0m
[2mclient # [    8.131252] systemd[1]: systemd 260.1 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)[0m
[2mclient # [    8.135301] systemd[1]: Detected virtualization qemu.[0m
[2mclient # [    8.138305] systemd[1]: Detected architecture x86-64.[0m
[2mclient # [    8.139449] systemd[1]: Running in initrd.[0m
[2mserver # [    8.109904] systemd[1]: Hostname set to <server>.[0m
[2mclient # [    8.181744] systemd[1]: Initializing machine ID from random generator.[0m
[2mclient # [    8.197989] systemd[1]: Hostname set to <client>.[0m
[2mclient # [    9.866949] systemd[1]: Queued start job for default target Initrd Default Target.[0m
[2mserver # [    9.885988] systemd[1]: Queued start job for default target Initrd Default Target.[0m
[2mclient # [   10.974987] systemd[1]: Created slice Slice /system/modprobe.[0m
[2mclient # [   10.984698] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mclient # [   10.987059] systemd[1]: Expecting device /dev/disk/by-label/nixos...[0m
[2mclient # [   10.988433] systemd[1]: Reached target Path Units.[0m
[2mclient # [   10.989209] systemd[1]: Reached target Slice Units.[0m
[2mclient # [   10.989905] systemd[1]: Reached target Swaps.[0m
[2mclient # [   10.990564] systemd[1]: Reached target Timer Units.[0m
[2mclient # [   10.997949] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mclient # [   11.001722] systemd[1]: Listening on Journal Socket (/dev/log).[0m
[2mclient # [   11.003887] systemd[1]: Listening on Journal Sockets.[0m
[2mclient # [   11.006306] systemd[1]: Listening on udev Control Socket.[0m
[2mclient # [   11.008108] systemd[1]: Listening on udev Kernel Socket.[0m
[2mclient # [   11.008823] systemd[1]: Reached target Socket Units.[0m
[2mserver # [   10.997554] systemd[1]: Created slice Slice /system/modprobe.[0m
[2mserver # [   11.006670] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mserver # [   11.009032] systemd[1]: Expecting device /dev/disk/by-label/nixos...[0m
[2mserver # [   11.010392] systemd[1]: Reached target Path Units.[0m
[2mserver # [   11.011171] systemd[1]: Reached target Slice Units.[0m
[2mserver # [   11.011889] systemd[1]: Reached target Swaps.[0m
[2mserver # [   11.012701] systemd[1]: Reached target Timer Units.[0m
[2mserver # [   11.019755] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mserver # [   11.023326] systemd[1]: Listening on Journal Socket (/dev/log).[0m
[2mserver # [   11.025367] systemd[1]: Listening on Journal Sockets.[0m
[2mserver # [   11.027994] systemd[1]: Listening on udev Control Socket.[0m
[2mserver # [   11.029878] systemd[1]: Listening on udev Kernel Socket.[0m
[2mserver # [   11.030647] systemd[1]: Reached target Socket Units.[0m
[2mclient # [   11.078180] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mserver # [   11.097948] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mclient # [   11.168109] systemd[1]: Starting Load Kernel Module 9pnet_virtio...[0m
[2mserver # [   11.186985] systemd[1]: Starting Load Kernel Module 9pnet_virtio...[0m
[2mclient # [   11.278008] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mserver # [   11.290557] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mclient # [   11.692483] systemd[1]: Starting Journal Service...[0m
[2mserver # [   11.713286] systemd[1]: Starting Journal Service...[0m
[2mclient # [   11.923997] systemd[1]: Starting Load Kernel Modules...[0m
[2mclient # [   11.942918] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mserver # [   11.934583] systemd[1]: Starting Load Kernel Modules...[0m
[2mserver # [   11.954854] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mclient # [   12.131868] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mserver # [   12.136790] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mclient # [   12.523760] netfs: FS-Cache loaded[0m
[2mserver # [   12.524931] netfs: FS-Cache loaded[0m
[2mclient # [   12.736739] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mserver # [   12.752979] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mclient # [   12.813145] 9pnet: Installing 9P2000 support[0m
[2mserver # [   12.800765] 9pnet: Installing 9P2000 support[0m
[2mclient # [   12.891719] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
[2mserver # [   12.917801] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
[2mclient # [   13.043145] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mserver # [   13.061155] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mclient # [   13.323405] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.[0m
[2mserver # [   13.340982] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.[0m
[2mclient # [   13.440022] systemd[1]: Finished Load Kernel Module 9pnet_virtio.[0m
[2mserver # [   13.458043] systemd[1]: Finished Load Kernel Module 9pnet_virtio.[0m
[2mclient # [   13.645219] device-mapper: core: CONFIG_IMA_DISABLE_HTABLE is disabled. Duplicate IMA measurements will not be recorded in the IMA log.[0m
[2mclient # [   13.658038] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev[0m
[2mserver # [   13.638400] device-mapper: core: CONFIG_IMA_DISABLE_HTABLE is disabled. Duplicate IMA measurements will not be recorded in the IMA log.[0m
[2mserver # [   13.654652] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev[0m
[2mclient # [   13.707341] systemd[1]: Kernel Configuration File System skipped, unmet condition check ConditionPathExists=/sys/kernel/config[0m
[2mserver # [   13.698363] systemd[1]: Kernel Configuration File System skipped, unmet condition check ConditionPathExists=/sys/kernel/config[0m
[2mclient # [   13.886899] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...[0m
[2mserver # [   13.881755] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...[0m
[2mclient # [   14.141906] systemd-journald[126]: Collecting audit messages is disabled.[0m
[2mclient # [   14.244446] systemd[1]: Finished Load Kernel Modules.[0m
[2mserver # [   14.214964] systemd-journald[126]: Collecting audit messages is disabled.[0m
[2mserver # [   14.238106] systemd[1]: Finished Load Kernel Modules.[0m
[2mclient # [   14.438937] systemd[1]: Starting Apply Kernel Variables...[0m
[2mserver # [   14.431675] systemd[1]: Starting Apply Kernel Variables...[0m
[2mclient # [   14.948533] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.[0m
[2mserver # [   14.941201] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.[0m
[2mclient # [   15.165055] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mserver # [   15.150933] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mclient # [   15.459090] systemd[1]: Finished Apply Kernel Variables.[0m
[2mserver # [   15.452008] systemd[1]: Finished Apply Kernel Variables.[0m
[2mclient # [   16.058199] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mserver # [   16.032986] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mclient # [   16.081396] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mclient # [   16.085426] systemd[1]: Reached target Local File Systems.[0m
[2mserver # [   16.055564] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mserver # [   16.059322] systemd[1]: Reached target Local File Systems.[0m
[2mclient # [   16.247156] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mserver # [   16.223849] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mclient # [   17.181833] systemd[1]: Started Journal Service.[0m
[2mserver # [   17.190329] systemd[1]: Started Journal Service.[0m
[2mclient # [   17.137707] systemd-modules-load[128]: Inserted module 'dm_mod'[0m
[2mserver # [   17.140010] systemd-modules-load[128]: Inserted module 'dm_mod'[0m
[2mclient # [   17.246504] systemd-modules-load[128]: Inserted module 'virtio_balloon'[0m
[2mclient # [   17.272946] systemd-modules-load[128]: Inserted module 'virtio_gpu'[0m
[2mserver # [   17.245958] systemd-modules-load[128]: Inserted module 'virtio_balloon'[0m
[2mserver # [   17.276506] systemd-modules-load[128]: Inserted module 'virtio_gpu'[0m
[2mclient # [   17.354622] systemd[1]: Starting Create System Files and Directories...[0m
[2mserver # [   17.343706] systemd[1]: Starting Create System Files and Directories...[0m
[2mclient # [   17.914467] systemd-udevd[152]: Using default interface naming scheme 'v260'.[0m
[2mserver # [   17.913631] systemd-udevd[152]: Using default interface naming scheme 'v260'.[0m
[2mclient # [   18.454494] systemd[1]: Finished Create System Files and Directories.[0m
[2mserver # [   18.442487] systemd[1]: Finished Create System Files and Directories.[0m
[2mclient # [   19.166252] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mserver # [   19.170514] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mserver # [   22.475727] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mclient # [   22.523397] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mserver # [   22.495705] systemd[1]: Reached target System Initialization.[0m
[2mclient # [   22.541609] systemd[1]: Reached target System Initialization.[0m
[2mserver # [   22.502515] systemd[1]: Reached target Basic System.[0m
[2mclient # [   22.549315] systemd[1]: Reached target Basic System.[0m
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run 'systemctl status backdoor.service'.
[2mserver # [   29.215374] uhci_hcd 0000:00:01.2: UHCI Host Controller[0m
[2mserver # [   29.240368] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1[0m
[2mserver # [   29.251385] uhci_hcd 0000:00:01.2: detected 2 ports[0m
[2mserver # [   29.283227] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100[0m
[2mclient # [   29.355397] uhci_hcd 0000:00:01.2: UHCI Host Controller[0m
[2mserver # [   29.328998] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18[0m
[2mserver # [   29.334612] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1[0m
[2mserver # [   29.335073] usb usb1: Product: UHCI Host Controller[0m
[2mserver # [   29.335350] usb usb1: Manufacturer: Linux 6.18.35 uhci_hcd[0m
[2mclient # [   29.365527] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1[0m
[2mclient # [   29.376132] uhci_hcd 0000:00:01.2: detected 2 ports[0m
[2mserver # [   29.340687] usb usb1: SerialNumber: 0000:00:01.2[0m
[2mclient # [   29.402863] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100[0m
[2mserver # [   29.378866] hub 1-0:1.0: USB hub found[0m
[2mserver # [   29.392993] hub 1-0:1.0: 2 ports detected[0m
[2mclient # [   29.479920] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18[0m
[2mclient # [   29.480392] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1[0m
[2mclient # [   29.489485] usb usb1: Product: UHCI Host Controller[0m
[2mclient # [   29.494143] usb usb1: Manufacturer: Linux 6.18.35 uhci_hcd[0m
[2mclient # [   29.494476] usb usb1: SerialNumber: 0000:00:01.2[0m
[2mclient # [   29.524894] hub 1-0:1.0: USB hub found[0m
[2mclient # [   29.535939] hub 1-0:1.0: 2 ports detected[0m
[2mserver # [   29.510220] SCSI subsystem initialized[0m
[2mclient # [   29.680811] SCSI subsystem initialized[0m
[2mserver # [   29.648912] usb 1-1: new full-speed USB device number 2 using uhci_hcd[0m
[2mclient # [   29.788149] usb 1-1: new full-speed USB device number 2 using uhci_hcd[0m
[2mserver # [   29.827347] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00[0m
[2mserver # [   29.827996] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10[0m
[2mserver # [   29.828360] usb 1-1: Product: QEMU USB Tablet[0m
[2mserver # [   29.829732] usb 1-1: Manufacturer: QEMU[0m
[2mserver # [   29.829985] usb 1-1: SerialNumber: 28754-0000:00:01.2-1[0m
[2mclient # [   29.973255] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00[0m
[2mclient # [   29.973877] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10[0m
[2mclient # [   29.974228] usb 1-1: Product: QEMU USB Tablet[0m
[2mclient # [   29.974485] usb 1-1: Manufacturer: QEMU[0m
[2mclient # [   29.976775] usb 1-1: SerialNumber: 28754-0000:00:01.2-1[0m
[2mserver # [   30.235358] scsi host0: ata_piix[0m
[2mserver # [   30.256134] scsi host1: ata_piix[0m
[2mserver # [   30.261247] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0[0m
[2mserver # [   30.266677] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0[0m
[2mclient # [   30.446815] scsi host0: ata_piix[0m
[2mserver # [   30.426458] ata2: found unknown device (class 0)[0m
[2mclient # [   30.467073] scsi host1: ata_piix[0m
[2mclient # [   30.473080] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0[0m
[2mclient # [   30.473503] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0[0m
[2mserver # [   30.441414] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100[0m
[2mserver # [   30.490196] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5[0m
[2mclient # [   30.647536] ata2: found unknown device (class 0)[0m
[2mclient # [   30.662398] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100[0m
[2mclient # [   30.712286] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5[0m
[2mserver # [   31.426091] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12[0m
[2mserver # [   31.497197] serio: i8042 KBD port at 0x60,0x64 irq 1[0m
[2mserver # [   31.507280] serio: i8042 AUX port at 0x60,0x64 irq 12[0m
[2mclient # [   31.685958] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12[0m
[2mclient # [   31.741815] serio: i8042 KBD port at 0x60,0x64 irq 1[0m
[2mclient # [   31.755104] serio: i8042 AUX port at 0x60,0x64 irq 12[0m
[2mserver # [   33.443084] virtio_blk virtio5: 1/0/0 default/read/poll queues[0m
[2mclient # [   33.549984] virtio_blk virtio5: 1/0/0 default/read/poll queues[0m
[2mserver # [   33.569259] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)[0m
[2mclient # [   33.677133] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)[0m
[2mclient # [   35.128941] (udev-worker)[221]: [0;1;33m[0;1;38:5:185meth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.[0m[0m
[2mclient # [   35.138557] (udev-worker)[221]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mclient # [   35.161546] (udev-worker)[219]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mserver # [   35.188791] systemd[1]: Starting Virtual Console Setup...[0m
[2mclient # [   35.334804] systemd[1]: Starting Virtual Console Setup...[0m
[2mserver # [   36.272928] systemd-vconsole-setup[225]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mserver # [   36.354966] systemd[1]: Finished Virtual Console Setup.[0m
[2mclient # [   36.501433] systemd-vconsole-setup[227]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mclient # [   36.596970] systemd[1]: Finished Virtual Console Setup.[0m
[2mserver # [   36.947862] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0[0m
[2mserver # [   37.261304] (udev-worker)[237]: [0;1;33m[0;1;38:5:185meth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.[0m[0m
[2mserver # [   37.283975] (udev-worker)[236]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mserver # [   37.289395] (udev-worker)[237]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mserver # [   37.680236] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray[0m
[2mserver # [   37.717980] cdrom: Uniform CD-ROM driver Revision: 3.20[0m
[2mclient # [   37.810934] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0[0m
[2mclient # [   38.111230] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray[0m
[2mclient # [   38.143130] cdrom: Uniform CD-ROM driver Revision: 3.20[0m
[2mclient # [   38.916376] systemd[1]: Found device /dev/disk/by-label/nixos.[0m
[2mclient # [   38.926410] systemd[1]: Reached target Initrd Root Device.[0m
[2mserver # [   38.893720] systemd[1]: Found device /dev/disk/by-label/nixos.[0m
[2mserver # [   38.903658] systemd[1]: Reached target Initrd Root Device.[0m
[2mclient # [   39.003585] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...[0m
[2mserver # [   38.984515] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...[0m
[2mclient # [   39.788068] systemd-fsck[254]: nixos: clean, 12/65536 files, 13019/262144 blocks[0m
[2mserver # [   39.792584] systemd-fsck[250]: nixos: clean, 12/65536 files, 13019/262144 blocks[0m
[2mclient # [   39.937896] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.[0m
[2mserver # [   39.929459] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.[0m
[2mserver # [   40.042140] hid: raw HID events driver (C) Jiri Kosina[0m
[2mclient # [   40.042716] systemd[1]: Mounting /sysroot...[0m
[2mserver # [   40.039760] systemd[1]: Mounting /sysroot...[0m
[2mserver # [   40.506195] usbcore: registered new interface driver usbhid[0m
[2mserver # [   40.506750] usbhid: USB HID core driver[0m
[2mclient # [   40.602047] hid: raw HID events driver (C) Jiri Kosina[0m
[2mclient # [   41.067465] usbcore: registered new interface driver usbhid[0m
[2mclient # [   41.079845] usbhid: USB HID core driver[0m
[2mclient # [   42.853778] EXT4-fs (vda): mounted filesystem 9db1eb27-dc16-4e30-9cc5-e5bd230324d8 r/w with ordered data mode. Quota mode: none.[0m
[2mserver # [   42.846961] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2[0m
[2mserver # [   42.866175] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0[0m
[2mclient # [   42.913742] systemd[1]: Mounted /sysroot.[0m
[2mclient # [   42.937753] systemd[1]: Reached target Initrd Root File System.[0m
[2mserver # [   42.980802] EXT4-fs (vda): mounted filesystem 8cfd28ce-4c50-4972-bb19-ad9836a1cb0f r/w with ordered data mode. Quota mode: none.[0m
[2mserver # [   43.039782] systemd[1]: Mounted /sysroot.[0m
[2mserver # [   43.061612] systemd[1]: Reached target Initrd Root File System.[0m
[2mclient # [   43.119884] systemd[1]: Mounting /sysroot/nix/.ro-store...[0m
[2mclient # [   43.204401] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2[0m
[2mclient # [   43.220193] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0[0m
[2mclient # [   43.295626] systemd[1]: Mounting /sysroot/nix/.rw-store...[0m
[2mserver # [   43.248685] systemd[1]: Mounting /sysroot/nix/.ro-store...[0m
[2mserver # [   43.406280] systemd[1]: Mounting /sysroot/nix/.rw-store...[0m
[2mclient # [   43.506632] systemd[1]: Mounting /sysroot/run...[0m
[2mserver # [   43.623351] systemd[1]: Mounting /sysroot/run...[0m
[2mclient # [   43.782207] systemd[1]: Mounting /sysroot/tmp/shared...[0m
[2mserver # [   43.899263] systemd[1]: Mounting /sysroot/tmp/shared...[0m
[2mclient # [   44.105831] systemd[1]: Mounting /sysroot/tmp/xchg...[0m
[2mserver # [   44.212539] systemd[1]: Mounting /sysroot/tmp/xchg...[0m
[2mclient # [   44.441631] systemd[1]: Starting Mountpoints Configured in the Real Root...[0m
[2mclient # [   44.616330] 9p: Installing v9fs 9p2000 file system support[0m
[2mserver # [   44.549448] systemd[1]: Starting Mountpoints Configured in the Real Root...[0m
[2mserver # [   44.742136] 9p: Installing v9fs 9p2000 file system support[0m
[2mserver # [   45.552871] systemd-sysroot-fstab-check[282]: /sysroot should be mounted in the initrd, will request daemon-reload.[0m
[2mclient # [   45.615982] systemd-sysroot-fstab-check[286]: /sysroot should be mounted in the initrd, will request daemon-reload.[0m
[2mserver # [   45.614539] systemd[1]: Mounted /sysroot/nix/.ro-store.[0m
[2mserver # [   45.620581] systemd[1]: Mounted /sysroot/nix/.rw-store.[0m
[2mserver # [   45.625735] systemd[1]: Mounted /sysroot/run.[0m
[2mclient # [   45.675797] systemd[1]: Mounted /sysroot/nix/.ro-store.[0m
[2mserver # [   45.632621] systemd[1]: Mounted /sysroot/tmp/shared.[0m
[2mclient # [   45.681380] systemd[1]: Mounted /sysroot/nix/.rw-store.[0m
[2mserver # [   45.641399] systemd[1]: Mounted /sysroot/tmp/xchg.[0m
[2mclient # [   45.686756] systemd[1]: Mounted /sysroot/run.[0m
[2mclient # [   45.693518] systemd[1]: Mounted /sysroot/tmp/shared.[0m
[2mclient # [   45.700536] systemd[1]: Mounted /sysroot/tmp/xchg.[0m
[2mserver # [   45.728494] systemd[1]: [0;1;39mReload requested from client PID 282 ('systemd-sysroot') (unit initrd-parse-etc.service)...[0m[0m
[2mserver # [   45.733765] systemd[1]: Reloading...[0m
[2mclient # [   45.800686] systemd[1]: [0;1;39mReload requested from client PID 286 ('systemd-sysroot') (unit initrd-parse-etc.service)...[0m[0m
[2mclient # [   45.807722] systemd[1]: Reloading...[0m
[2mclient # [   50.228567] systemd[1]: Reloading finished in 4395 ms.[0m
[2mserver # [   50.261000] systemd[1]: Reloading finished in 4509 ms.[0m
[2mclient # [   50.651506] systemd-sysroot-fstab-check[286]: Requesting initrd-fs.target/start/replace...[0m
[2mserver # [   50.675454] systemd-sysroot-fstab-check[282]: Requesting initrd-fs.target/start/replace...[0m
[2mclient # [   51.686569] systemd-sysroot-fstab-check[286]: Requesting swap.target/start/replace...[0m
[2mclient # [   51.737399] systemd[1]: initrd-parse-etc.service: Deactivated successfully.[0m
[2mclient # [   51.761438] systemd[1]: Finished Mountpoints Configured in the Real Root.[0m
[2mserver # [   51.718764] systemd-sysroot-fstab-check[282]: Requesting swap.target/start/replace...[0m
[2mclient # [   51.766868] systemd[1]: initrd-parse-etc.service: Triggering OnSuccess= dependencies.[0m
[2mserver # [   51.770316] systemd[1]: initrd-parse-etc.service: Deactivated successfully.[0m
[2mserver # [   51.792658] systemd[1]: Finished Mountpoints Configured in the Real Root.[0m
[2mserver # [   51.798420] systemd[1]: initrd-parse-etc.service: Triggering OnSuccess= dependencies.[0m
[2mclient # [   51.877538] systemd[1]: Starting rw-sysroot-nix-store.service...[0m
[2mserver # [   51.905327] systemd[1]: Starting rw-sysroot-nix-store.service...[0m
[2mclient # [   52.263673] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.[0m
[2mclient # [   52.321627] systemd[1]: Finished rw-sysroot-nix-store.service.[0m
[2mserver # [   52.308533] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.[0m
[2mserver # [   52.367674] systemd[1]: Finished rw-sysroot-nix-store.service.[0m
[2mclient # [   52.540800] systemd[1]: Mounting /sysroot/nix/store...[0m
[2mserver # [   52.587843] systemd[1]: Mounting /sysroot/nix/store...[0m
[2mclient # [   53.342299] systemd[1]: Mounted /sysroot/nix/store.[0m
[2mclient # [   53.360522] systemd[1]: Reached target Initrd File Systems.[0m
[2mserver # [   53.377648] systemd[1]: Mounted /sysroot/nix/store.[0m
[2mclient # [   53.443524] systemd[1]: Starting Find NixOS closure...[0m
[2mserver # [   53.396724] systemd[1]: Reached target Initrd File Systems.[0m
[2mserver # [   53.489805] systemd[1]: Starting Find NixOS closure...[0m
[2mclient # [   53.581696] systemd[1]: Starting Create Volatile Files and Directories in the Real Root...[0m
[2mserver # [   53.636714] systemd[1]: Starting Create Volatile Files and Directories in the Real Root...[0m
[2mclient # [   54.387790] systemd[1]: Finished Create Volatile Files and Directories in the Real Root.[0m
[2mclient # [   54.422854] systemd[1]: sysroot-run-credentials-systemd\x2dtmpfiles\x2dsetup\x2dsysroot.service.mount: Deactivated successfully.[0m
[2mserver # [   54.409510] systemd[1]: Finished Create Volatile Files and Directories in the Real Root.[0m
[2mserver # [   54.432648] systemd[1]: sysroot-run-credentials-systemd\x2dtmpfiles\x2dsetup\x2dsysroot.service.mount: Deactivated successfully.[0m
[2mclient # [   54.730485] systemd[1]: Finished Find NixOS closure.[0m
[2mclient # [   54.738595] systemd[1]: Reached target Initrd Default Target.[0m
[2mclient # [   54.778198] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...[0m
[2mserver # [   54.761553] systemd[1]: Finished Find NixOS closure.[0m
[2mserver # [   54.769512] systemd[1]: Reached target Initrd Default Target.[0m
[2mserver # [   54.807847] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...[0m
[2mclient # [   55.096801] systemd[1]: Stopped target Initrd Default Target.[0m
[2mclient # [   55.102774] systemd[1]: Stopped target Basic System.[0m
[2mclient # [   55.106724] systemd[1]: Stopped target Initrd Root Device.[0m
[2mclient # [   55.111878] systemd[1]: Stopped target Path Units.[0m
[2mclient # [   55.115947] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.[0m
[2mclient # [   55.120831] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.[0m
[2mclient # [   55.125013] systemd[1]: Stopped target Slice Units.[0m
[2mclient # [   55.127988] systemd[1]: Stopped target Socket Units.[0m
[2mclient # [   55.132935] systemd[1]: Stopped target System Initialization.[0m
[2mclient # [   55.135971] systemd[1]: Stopped target Swaps.[0m
[2mclient # [   55.139972] systemd[1]: Stopped target Timer Units.[0m
[2mclient # [   55.145018] systemd[1]: dbus.socket: Deactivated successfully.[0m
[2mclient # [   55.148993] systemd[1]: Closed D-Bus System Message Bus Socket.[0m
[2mserver # [   55.116427] systemd[1]: Stopped target Initrd Default Target.[0m
[2mserver # [   55.126288] systemd[1]: Stopped target Basic System.[0m
[2mserver # [   55.130793] systemd[1]: Stopped target Initrd Root Device.[0m
[2mserver # [   55.134312] systemd[1]: Stopped target Path Units.[0m
[2mserver # [   55.138340] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.[0m
[2mserver # [   55.143980] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.[0m
[2mclient # [   55.188685] systemd[1]: initrd-find-nixos-closure.service: Deactivated successfully.[0m
[2mserver # [   55.149506] systemd[1]: Stopped target Slice Units.[0m
[2mclient # [   55.196716] systemd[1]: Stopped Find NixOS closure.[0m
[2mserver # [   55.154563] systemd[1]: Stopped target Socket Units.[0m
[2mserver # [   55.158285] systemd[1]: Stopped target System Initialization.[0m
[2mserver # [   55.162367] systemd[1]: Stopped target Swaps.[0m
[2mserver # [   55.165691] systemd[1]: Stopped target Timer Units.[0m
[2mserver # [   55.170664] systemd[1]: dbus.socket: Deactivated successfully.[0m
[2mserver # [   55.175456] systemd[1]: Closed D-Bus System Message Bus Socket.[0m
[2mclient # [   55.238583] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio[0m
[2mserver # [   55.213696] systemd[1]: initrd-find-nixos-closure.service: Deactivated successfully.[0m
[2mserver # [   55.221510] systemd[1]: Stopped Find NixOS closure.[0m
[2mclient # [   55.277951] systemd[1]: Starting rw-sysroot-nix-store.service...[0m
[2mclient # [   55.283483] systemd[1]: systemd-sysctl.service: Deactivated successfully.[0m
[2mclient # [   55.287789] systemd[1]: Stopped Apply Kernel Variables.[0m
[2mserver # [   55.261591] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio[0m
[2mserver # [   55.302593] systemd[1]: Starting rw-sysroot-nix-store.service...[0m
[2mserver # [   55.308404] systemd[1]: systemd-sysctl.service: Deactivated successfully.[0m
[2mserver # [   55.312607] systemd[1]: Stopped Apply Kernel Variables.[0m
[2mclient # [   55.397776] systemd[1]: systemd-modules-load.service: Deactivated successfully.[0m
[2mclient # [   55.404537] systemd[1]: Stopped Load Kernel Modules.[0m
[2mserver # [   55.418766] systemd[1]: systemd-modules-load.service: Deactivated successfully.[0m
[2mserver # [   55.427646] systemd[1]: Stopped Load Kernel Modules.[0m
[2mclient # [   55.506768] systemd[1]: systemd-tmpfiles-setup-sysroot.service: Deactivated successfully.[0m
[2mclient # [   55.514722] systemd[1]: Stopped Create Volatile Files and Directories in the Real Root.[0m
[2mserver # [   55.525495] systemd[1]: systemd-tmpfiles-setup-sysroot.service: Deactivated successfully.[0m
[2mserver # [   55.532966] systemd[1]: Stopped Create Volatile Files and Directories in the Real Root.[0m
[2mclient # [   55.616415] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.[0m
[2mclient # [   55.621475] systemd[1]: Stopped Create System Files and Directories.[0m
[2mclient # [   55.664860] systemd[1]: Stopped target Local File Systems.[0m
[2mclient # [   55.670613] systemd[1]: Stopped target Preparation for Local File Systems.[0m
[2mserver # [   55.629769] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.[0m
[2mclient # [   55.675936] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.[0m
[2mclient # [   55.681434] systemd[1]: Stopped Coldplug All udev Devices.[0m
[2mclient # [   55.685419] systemd[1]: systemd-udev-trigger.service: Consumed 3.495s CPU time over 43.621s wall clock time, 3.5M memory peak.[0m
[2mserver # [   55.635901] systemd[1]: Stopped Create System Files and Directories.[0m
[2mserver # [   55.678719] systemd[1]: Stopped target Local File Systems.[0m
[2mclient # [   55.727764] systemd[1]: Stopping Rule-based Manager for Device Events and Files...[0m
[2mserver # [   55.685644] systemd[1]: Stopped target Preparation for Local File Systems.[0m
[2mserver # [   55.690751] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.[0m
[2mclient # [   55.735813] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.[0m
[2mserver # [   55.696945] systemd[1]: Stopped Coldplug All udev Devices.[0m
[2mclient # [   55.745930] systemd[1]: Stopped Virtual Console Setup.[0m
[2mserver # [   55.698990] systemd[1]: systemd-udev-trigger.service: Consumed 3.450s CPU time over 43.634s wall clock time, 3.5M memory peak.[0m
[2mserver # [   55.740691] systemd[1]: Stopping Rule-based Manager for Device Events and Files...[0m
[2mserver # [   55.751726] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.[0m
[2mserver # [   55.758914] systemd[1]: Stopped Virtual Console Setup.[0m
[2mclient # [   55.873569] systemd[1]: systemd-udevd.service: Deactivated successfully.[0m
[2mclient # [   55.900765] systemd[1]: Stopped Rule-based Manager for Device Events and Files.[0m
[2mclient # [   55.908466] systemd[1]: systemd-udevd.service: Consumed 17.976s CPU time over 39.703s wall clock time, 20.1M memory peak.[0m
[2mserver # [   55.894619] systemd[1]: initrd-cleanup.service: Deactivated successfully.[0m
[2mclient # [   55.953933] systemd[1]: initrd-cleanup.service: Deactivated successfully.[0m
[2mserver # [   55.921796] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.[0m
[2mclient # [   55.982350] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.[0m
[2mserver # [   55.971493] systemd[1]: systemd-udevd.service: Deactivated successfully.[0m
[2mclient # [   56.031649] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.[0m
[2mserver # [   56.000650] systemd[1]: Stopped Rule-based Manager for Device Events and Files.[0m
[2mserver # [   56.008477] systemd[1]: systemd-udevd.service: Consumed 17.760s CPU time over 39.833s wall clock time, 21.8M memory peak.[0m
[2mclient # [   56.060883] systemd[1]: Finished rw-sysroot-nix-store.service.[0m
[2mserver # [   56.056659] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.[0m
[2mserver # [   56.085454] systemd[1]: Finished rw-sysroot-nix-store.service.[0m
[2mclient # [   56.148793] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.[0m
[2mclient # [   56.154960] systemd[1]: Closed udev Control Socket.[0m
[2mserver # [   56.173697] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.[0m
[2mserver # [   56.179013] systemd[1]: Closed udev Control Socket.[0m
[2mclient # [   56.230592] systemd[1]: Starting Cleanup udev Database...[0m
[2mclient # [   56.236737] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.[0m
[2mclient # [   56.242549] systemd[1]: Stopped Create Static Device Nodes in /dev.[0m
[2mserver # [   56.256944] systemd[1]: Starting Cleanup udev Database...[0m
[2mserver # [   56.260791] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.[0m
[2mserver # [   56.264996] systemd[1]: Stopped Create Static Device Nodes in /dev.[0m
[2mclient # [   56.340605] systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.[0m
[2mclient # [   56.346663] systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.[0m
[2mserver # [   56.363630] systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.[0m
[2mserver # [   56.370907] systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.[0m
[2mclient # [   56.467930] systemd[1]: kmod-static-nodes.service: Deactivated successfully.[0m
[2mclient # [   56.477524] systemd[1]: Stopped Create List of Static Device Nodes.[0m
[2mserver # [   56.493435] systemd[1]: kmod-static-nodes.service: Deactivated successfully.[0m
[2mserver # [   56.500876] systemd[1]: Stopped Create List of Static Device Nodes.[0m
[2mclient # [   56.719239] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.[0m
[2mclient # [   56.746646] systemd[1]: Finished Cleanup udev Database.[0m
[2mserver # [   56.744455] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.[0m
[2mclient # [   56.801344] systemd[1]: Reached target Switch Root.[0m
[2mserver # [   56.773451] systemd[1]: Finished Cleanup udev Database.[0m
[2mclient # [   56.839924] systemd[1]: Starting NixOS Activation...[0m
[2mserver # [   56.820644] systemd[1]: Reached target Switch Root.[0m
[2mserver # [   56.861527] systemd[1]: Starting NixOS Activation...[0m
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run 'systemctl status backdoor.service'.
[2mclient # [   58.510797] initrd-nixos-activation-start[581]: booting system configuration /nix/store/b7pdn0mhvg78sqqv4pq9jwh5sf13fb74-nixos-system-client-test[0m
[2mserver # [   58.502432] initrd-nixos-activation-start[576]: booting system configuration /nix/store/3x7vhjry4cv51na09igqv68k99gzyzzm-nixos-system-server-test[0m
[2mclient # [   59.144700] initrd-nixos-activation-start[581]: running activation script...[0m
[2mserver # [   59.132006] initrd-nixos-activation-start[576]: running activation script...[0m
[2mclient # [   63.628427] initrd-nixos-activation-start[606]: setting up /etc...[0m
[2mserver # [   63.718850] initrd-nixos-activation-start[601]: setting up /etc...[0m
[2mclient # [   65.856867] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.[0m
[2mclient # [   65.882921] systemd[1]: Finished NixOS Activation.[0m
[2mclient # [   65.886858] systemd[1]: initrd-nixos-activation.service: Consumed 6.466s CPU time over 9.013s wall clock time, 19.9M memory peak.[0m
[2mserver # [   65.913891] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.[0m
[2mclient # [   65.968715] systemd[1]: Starting Switch Root...[0m
[2mserver # [   65.939812] systemd[1]: Finished NixOS Activation.[0m
[2mserver # [   65.947383] systemd[1]: initrd-nixos-activation.service: Consumed 6.556s CPU time over 9.047s wall clock time, 19.9M memory peak.[0m
[2mserver # [   66.023625] systemd[1]: Starting Switch Root...[0m
[2mclient # [   66.180520] systemd[1]: [0;1;39mSwitching root.[0m[0m
[2mserver # [   66.235490] systemd[1]: [0;1;39mSwitching root.[0m[0m
[2mclient # [   68.924476] systemd-journald[126]: Received SIGTERM from PID 1 (systemd).[0m
[2mserver # [   68.957442] systemd-journald[126]: Received SIGTERM from PID 1 (systemd).[0m
[2mclient # [   70.219783] NET: Registered PF_VSOCK protocol family[0m
[2mserver # [   70.233554] NET: Registered PF_VSOCK protocol family[0m
[2mclient # [   70.973400] systemd[1]: systemd 260.1 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)[0m
[2mclient # [   70.977874] systemd[1]: Detected virtualization qemu.[0m
[2mclient # [   70.980495] systemd[1]: Detected architecture x86-64.[0m
[2mclient # [   70.984206] systemd[1]: Detected first boot.[0m
[2mserver # [   70.951276] systemd[1]: systemd 260.1 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)[0m
[2mserver # [   70.955943] systemd[1]: Detected virtualization qemu.[0m
[2mserver # [   70.959113] systemd[1]: Detected architecture x86-64.[0m
[2mserver # [   70.962917] systemd[1]: Detected first boot.[0m
[2mclient # [   71.058464] systemd[1]: Initializing machine ID from random generator.[0m
[2mserver # [   71.044355] systemd[1]: Initializing machine ID from random generator.[0m
[2mclient # [   73.501693] systemd[1]: bpf-restrict-fs: LSM BPF program attached[0m
[2mserver # [   73.735418] systemd[1]: bpf-restrict-fs: LSM BPF program attached[0m
[2mclient # [   75.460350] systemd[1]: Applying preset policy.[0m
[2mserver # [   75.908059] systemd[1]: Applying preset policy.[0m
[2mclient # [   78.705502] systemd[1]: Populated /etc with preset unit settings.[0m
[2mserver # [   79.068694] systemd[1]: Populated /etc with preset unit settings.[0m
[2mclient # [   82.724171] systemd[1]: initrd-switch-root.service: Deactivated successfully.[0m
[2mclient # [   82.731264] systemd[1]: Stopped initrd-switch-root.service.[0m
[2mclient # [   82.764022] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.[0m
[2mclient # [   82.784046] systemd[1]: Created slice Slice /system/getty.[0m
[2mclient # [   82.795253] systemd[1]: Created slice User and Session Slice.[0m
[2mclient # [   82.799749] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mclient # [   82.801483] systemd[1]: Started Forward Password Requests to Wall Directory Watch.[0m
[2mclient # [   82.804464] systemd[1]: Expecting device /dev/hvc0...[0m
[2mclient # [   82.805303] systemd[1]: Expecting device /dev/ttyS0...[0m
[2mclient # [   82.806314] systemd[1]: Reached target Local Encrypted Volumes.[0m
[2mclient # [   82.807472] systemd[1]: Stopped target initrd-fs.target.[0m
[2mclient # [   82.808318] systemd[1]: Stopped target initrd-root-fs.target.[0m
[2mclient # [   82.808994] systemd[1]: Stopped target initrd-switch-root.target.[0m
[2mclient # [   82.809769] systemd[1]: Reached target Virtual Machines and Containers.[0m
[2mclient # [   82.810757] systemd[1]: Reached target Path Units.[0m
[2mclient # [   82.811448] systemd[1]: Reached target Remote File Systems.[0m
[2mclient # [   82.812154] systemd[1]: Reached target Slice Units.[0m
[2mclient # [   82.812962] systemd[1]: Reached target Swaps.[0m
[2mclient # [   82.853229] systemd[1]: Listening on Process Core Dump Socket.[0m
[2mclient # [   82.879100] systemd[1]: Listening on Credential Encryption/Decryption.[0m
[2mclient # [   82.928240] systemd[1]: Starting Journal Log Access Socket...[0m
[2mclient # [   82.958483] systemd[1]: Listening on Journal Audit Socket.[0m
[2mclient # [   82.975070] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.[0m
[2mclient # [   82.978400] systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mclient # [   82.981332] systemd[1]: Listening on udev Control Socket.[0m
[2mclient # [   83.030195] systemd[1]: Mounting Huge Pages File System...[0m
[2mclient # [   83.093231] systemd[1]: Mounting POSIX Message Queue File System...[0m
[2mclient # [   83.186169] systemd[1]: Mounting Kernel Debug File System...[0m
[2mserver # [   83.160495] systemd[1]: initrd-switch-root.service: Deactivated successfully.[0m
[2mserver # [   83.167971] systemd[1]: Stopped initrd-switch-root.service.[0m
[2mserver # [   83.203783] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.[0m
[2mserver # [   83.225090] systemd[1]: Created slice Slice /system/getty.[0m
[2mserver # [   83.237392] systemd[1]: Created slice User and Session Slice.[0m
[2mserver # [   83.242254] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mserver # [   83.244206] systemd[1]: Started Forward Password Requests to Wall Directory Watch.[0m
[2mserver # [   83.247320] systemd[1]: Expecting device /dev/hvc0...[0m
[2mserver # [   83.248184] systemd[1]: Expecting device /dev/ttyS0...[0m
[2mserver # [   83.249084] systemd[1]: Reached target Local Encrypted Volumes.[0m
[2mserver # [   83.250367] systemd[1]: Stopped target initrd-fs.target.[0m
[2mserver # [   83.251258] systemd[1]: Stopped target initrd-root-fs.target.[0m
[2mserver # [   83.251990] systemd[1]: Stopped target initrd-switch-root.target.[0m
[2mserver # [   83.252842] systemd[1]: Reached target Virtual Machines and Containers.[0m
[2mserver # [   83.253824] systemd[1]: Reached target Path Units.[0m
[2mserver # [   83.254678] systemd[1]: Reached target Remote File Systems.[0m
[2mserver # [   83.255370] systemd[1]: Reached target Slice Units.[0m
[2mserver # [   83.256220] systemd[1]: Reached target Swaps.[0m
[2mclient # [   83.314054] systemd[1]: Mounting Kernel Trace File System...[0m
[2mserver # [   83.297286] systemd[1]: Listening on Process Core Dump Socket.[0m
[2mserver # [   83.324828] systemd[1]: Listening on Credential Encryption/Decryption.[0m
[2mserver # [   83.372279] systemd[1]: Starting Journal Log Access Socket...[0m
[2mserver # [   83.401846] systemd[1]: Listening on Journal Audit Socket.[0m
[2mserver # [   83.419114] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.[0m
[2mserver # [   83.425175] systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mserver # [   83.428812] systemd[1]: Listening on udev Control Socket.[0m
[2mserver # [   83.479178] systemd[1]: Mounting Huge Pages File System...[0m
[2mserver # [   83.547849] systemd[1]: Mounting POSIX Message Queue File System...[0m
[2mserver # [   83.639985] systemd[1]: Mounting Kernel Debug File System...[0m
[2mclient # [   83.711658] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mclient # [   83.726495] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio[0m
[2mserver # [   83.772949] systemd[1]: Mounting Kernel Trace File System...[0m
[2mclient # [   83.936086] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mclient # [   83.946222] systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm[0m
[2mclient # [   83.956202] systemd[1]: Load Kernel Module efi_pstore skipped, unmet condition check ConditionKernelModuleLoaded=!efi_pstore[0m
[2mclient # [   83.975711] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse[0m
[2mserver # [   83.956369] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mserver # [   83.971364] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio[0m
[2mserver # [   84.220606] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mserver # [   84.235898] systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm[0m
[2mserver # [   84.247890] systemd[1]: Load Kernel Module efi_pstore skipped, unmet condition check ConditionKernelModuleLoaded=!efi_pstore[0m
[2mserver # [   84.268758] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse[0m
[2mclient # [   84.382180] systemd[1]: Mounting FUSE Control File System...[0m
[2mclient # [   84.410297] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67[0m
[2mserver # [   84.960252] systemd[1]: Mounting FUSE Control File System...[0m
[2mserver # [   84.999699] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67[0m
[2mclient # [   85.084396] systemd[1]: Starting Journal Service...[0m
[2mclient # [   85.199075] systemd[1]: Starting Load Kernel Modules...[0m
[2mserver # [   85.565556] systemd[1]: Starting Journal Service...[0m
[2mclient # [   85.647129] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...[0m
[2mserver # [   85.693923] systemd[1]: Starting Load Kernel Modules...[0m
[2mclient # [   85.861219] systemd[1]: Starting Remount Root and Kernel File Systems...[0m
[2mclient # [   85.880081] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mserver # [   85.933144] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...[0m
[2mserver # [   86.106046] systemd[1]: Starting Remount Root and Kernel File Systems...[0m
[2mserver # [   86.117437] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mclient # [   86.161948] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mserver # [   86.451998] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mclient # [   86.513182] loop: module loaded[0m
[2mserver # [   86.740468] loop: module loaded[0m
[2mclient # [   86.849254] systemd[1]: Listening on Journal Log Access Socket.[0m
[2mclient # [   86.929215] systemd[1]: Mounted Huge Pages File System.[0m
[2mclient # [   86.987533] systemd[1]: Mounted POSIX Message Queue File System.[0m
[2mclient # [   87.068119] systemd[1]: Mounted Kernel Debug File System.[0m
[2mclient # [   87.121463] systemd[1]: Mounted Kernel Trace File System.[0m
[2mclient # [   87.189378] systemd-journald[814]: Collecting audit messages is enabled.[0m
[2mclient # [   87.198136] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mclient # [   87.251513] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
[2mclient # [   87.295926] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mclient # [   87.337434] systemd[1]: Mounted FUSE Control File System.[0m
[2mclient # [   87.390415] systemd[1]: Finished Load Kernel Modules.[0m
[2mserver # [   87.370952] systemd[1]: Listening on Journal Log Access Socket.[0m
[2mserver # [   87.460874] systemd[1]: Mounted Huge Pages File System.[0m
[2mserver # [   87.513809] systemd[1]: Mounted POSIX Message Queue File System.[0m
[2mserver # [   87.565885] systemd[1]: Mounted Kernel Debug File System.[0m
[2mclient # [   87.627471] systemd[1]: Mounting Kernel Configuration File System...[0m
[2mserver # [   87.613223] systemd[1]: Mounted Kernel Trace File System.[0m
[2mclient # [   87.683989] EXT4-fs (vda): re-mounted 9db1eb27-dc16-4e30-9cc5-e5bd230324d8.[0m
[2mserver # [   87.750315] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mserver # [   87.839389] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run 'systemctl status backdoor.service'.
[2mserver # [   87.892799] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mclient # [   87.945216] systemd[1]: Starting Firewall...[0m
[2mserver # [   87.947075] systemd[1]: Mounted FUSE Control File System.[0m
[2mserver # [   88.001184] EXT4-fs (vda): re-mounted 8cfd28ce-4c50-4972-bb19-ad9836a1cb0f.[0m
[2mserver # [   88.011974] systemd[1]: Finished Load Kernel Modules.[0m
[2mclient # [   88.048551] systemd[1]: Queued start job for default target Multi-User System.[0m
[2mclient # [   88.095768] systemd[1]: systemd-journald.service: Deactivated successfully.[0m
[2mclient # [   88.127738] systemd[1]: systemd-journald.service: Consumed 1.902s CPU time over 1min 10.963s wall clock time, 4.1M memory peak.[0m
[2mclient # [   88.168001] systemd-modules-load[815]: Inserted module 'loop'[0m
[2mserver # [   88.256044] systemd[1]: Finished Remount Root and Kernel File Systems.[0m
[2mclient # [   88.315086] systemd[1]: Starting Apply Kernel Variables...[0m
[2mserver # [   88.282265] systemd-journald[809]: Collecting audit messages is enabled.[0m
[2mserver # [   88.435863] systemd[1]: Mounting Kernel Configuration File System...[0m
[2mserver # [   88.452846] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore[0m
[2mclient # [   88.658893] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...[0m
[2mserver # [   88.694780] systemd[1]: Starting Load/Save OS Random Seed...[0m
[2mclient # [   89.006066] systemd[1]: Started Journal Service.[0m
[2mserver # [   89.056868] systemd[1]: Starting Apply Kernel Variables...[0m
[2mserver # [   89.002654] systemd[1]: Queued start job for default target Multi-User System.[0m
[2mserver # [   89.057722] systemd[1]: systemd-journald.service: Deactivated successfully.[0m
[2mserver # [   89.087717] systemd[1]: systemd-journald.service: Consumed 1.895s CPU time over 1min 11.378s wall clock time, 4.1M memory peak.[0m
[2mserver # [   89.132414] systemd-modules-load[810]: Inserted module 'loop'[0m
[2mserver # [   89.155970] systemd-modules-load[810]: Inserted module 'tls'[0m
[2mserver # [   89.479818] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...[0m
[2mserver # [   89.499246] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mserver # [   89.594219] systemd[1]: Started Journal Service.[0m
[2mclient # [   89.639287] systemd[1]: Finished Remount Root and Kernel File Systems.[0m
[2mclient # [   90.366753] systemd[1]: Mounted Kernel Configuration File System.[0m
[2mclient # [   91.320692] systemd-oomd[816]: [0;1;33m[0;1;38:5:185mNo swap; memory pressure usage will be degraded[0m[0m
[2mserver # [   91.405774] systemd[1]: Mounted Kernel Configuration File System.[0m
[2mclient # [   91.492381] systemd[1]: Starting Flush Journal to Persistent Storage...[0m
[2mserver # [   91.448678] systemd[1]: Finished Load/Save OS Random Seed.[0m
[2mclient # [   91.512515] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore[0m
[2mserver # [   91.681918] systemd-oomd[811]: [0;1;33m[0;1;38:5:185mNo swap; memory pressure usage will be degraded[0m[0m
[2mclient # [   91.860577] systemd[1]: Starting Load/Save OS Random Seed...[0m
[2mclient # [   91.880638] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki[0m
[2mclient # [   92.051570] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.[0m
[2mclient # [   92.121885] systemd[1]: Finished Apply Kernel Variables.[0m
[2mserver # [   92.127752] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.[0m
[2mserver # [   92.206725] systemd[1]: Reached target First Boot Complete.[0m
[2mserver # [   92.330931] systemd[1]: Starting Flush Journal to Persistent Storage...[0m
[2mserver # [   92.433754] systemd[1]: Finished Apply Kernel Variables.[0m
[2mserver # [   93.040745] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.[0m
[2mserver # [   93.220649] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mclient # [   93.275776] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.[0m
[2mserver # [   93.389813] systemd-journald[809]: Received client request to flush runtime journal.[0m
[2mclient # [   93.580757] systemd-journald[814]: Received client request to flush runtime journal.[0m
[2mserver # [   94.774999] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mserver # [   94.815461] systemd[1]: Finished Flush Journal to Persistent Storage.[0m
[2mserver # [   94.881384] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mserver # [   94.952546] systemd[1]: Mounting /run/wrappers...[0m
[2mserver # [   95.079673] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mclient # [   95.630396] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mclient # [   95.657686] systemd[1]: Finished Load/Save OS Random Seed.[0m
[2mclient # [   95.687943] systemd[1]: Reached target First Boot Complete.[0m
[2mclient # [   95.708720] systemd[1]: Finished Flush Journal to Persistent Storage.[0m
[2mclient # [   95.760833] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mclient # [   95.876903] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mserver # [   95.901702] systemd[1]: Mounted /run/wrappers.[0m
[2mserver # [   95.936616] systemd[1]: Reached target Local File Systems.[0m
[2mclient # [   95.984705] systemd[1]: Mounting /run/wrappers...[0m
[2mserver # [   96.051572] systemd[1]: Listening on Boot Loader Control Service Socket.[0m
[2mclient # [   96.183640] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mserver # [   96.149411] systemd[1]: Starting register-nix-paths.service...[0m
[2mserver # [   96.399050] systemd[1]: Starting Create SUID/SGID Wrappers...[0m
[2mserver # [   96.430747] systemd[1]: Update Boot Loader Random Seed skipped, no trigger condition checks were met.[0m
[2mserver # [   96.790357] systemd[1]: Starting Save Transient machine-id to Disk...[0m
[2mserver # [   97.242678] systemd[1]: Starting Create System Files and Directories...[0m
[2mclient # [   97.453506] systemd[1]: Mounted /run/wrappers.[0m
[2mclient # [   97.491728] systemd[1]: Reached target Local File Systems.[0m
[2mclient # [   97.641765] systemd[1]: Listening on Boot Loader Control Service Socket.[0m
[2mserver # [   97.702840] systemd-udevd[842]: Using default interface naming scheme 'v260'.[0m
[2mclient # [   97.787365] systemd[1]: Starting register-nix-paths.service...[0m
[2mclient # [   98.036985] systemd[1]: Starting Create SUID/SGID Wrappers...[0m
[2mclient # [   98.064629] systemd[1]: Update Boot Loader Random Seed skipped, no trigger condition checks were met.[0m
[2mclient # [   98.523425] systemd[1]: Starting Save Transient machine-id to Disk...[0m
[2mclient # [   99.024338] systemd[1]: Starting Create System Files and Directories...[0m
[2mserver # [   99.324980] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.[0m
[2mserver # [   99.413944] systemd[1]: Finished Save Transient machine-id to Disk.[0m
[2mclient # [   99.706637] systemd-udevd[860]: Using default interface naming scheme 'v260'.[0m
[2mclient # [  101.701502] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.[0m
[2mclient # [  101.796736] systemd[1]: Finished Save Transient machine-id to Disk.[0m
[2mserver # [  102.341913] systemd[1]: Finished Create System Files and Directories.[0m
[2mserver # [  102.645523] systemd[1]: Starting Rebuild Journal Catalog...[0m
[2mserver # [  103.140813] systemd[1]: Starting Record System Boot/Shutdown in UTMP...[0m
[2mserver # [  103.220749] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mclient # [  105.171991] systemd[1]: Finished Create System Files and Directories.[0m
[2mclient # [  105.528937] systemd[1]: Starting Rebuild Journal Catalog...[0m
[2mserver # [  105.851872] systemd[1]: Finished Record System Boot/Shutdown in UTMP.[0m
[2mclient # [  106.202734] systemd[1]: Starting Record System Boot/Shutdown in UTMP...[0m
[2mclient # [  106.297614] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mserver # [  107.539323] systemd[1]: Finished Rebuild Journal Catalog.[0m
[2mserver # [  107.734627] systemd[1]: Starting Update is Completed...[0m
[2mserver # [  109.337008] systemd[1]: Finished Update is Completed.[0m
[2mclient # [  109.498781] systemd[1]: Finished Record System Boot/Shutdown in UTMP.[0m
[2mclient # [  111.445793] systemd[1]: Finished Rebuild Journal Catalog.[0m
[2mclient # [  111.698824] systemd[1]: Starting Update is Completed...[0m
[2mclient # [  113.577621] systemd[1]: Finished Update is Completed.[0m
[2mserver # [  113.606555] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mserver # [  114.364548] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.[0m
[2mserver # [  114.393866] systemd[1]: Finished Create SUID/SGID Wrappers.[0m
[2mserver # [  114.405901] systemd[1]: suid-sgid-wrappers.service: Consumed 2.916s CPU time over 17.977s wall clock time, 3.2M memory peak.[0m
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run 'systemctl status backdoor.service'.
[2mserver # [  118.788953] systemd[1]: Finished register-nix-paths.service.[0m
[2mserver # [  118.804325] systemd[1]: Reached target System Initialization.[0m
[2mserver # [  118.837646] systemd[1]: Started Discard unused filesystem blocks once a week.[0m
[2mclient # [  118.890855] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mserver # [  118.850706] systemd[1]: Started Daily Cleanup of Temporary Directories.[0m
[2mserver # [  118.864865] systemd[1]: Reached target Timer Units.[0m
[2mserver # [  118.875701] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mserver # [  118.884907] systemd[1]: Listening on Nix Daemon Socket.[0m
[2mserver # [  118.893696] systemd[1]: Listening on Hostname Service Socket.[0m
[2mserver # [  118.901629] systemd[1]: Reached target Socket Units.[0m
[2mserver # [  118.911782] systemd[1]: Reached target Basic System.[0m
[2mserver # [  118.960342] systemd[1]: Starting Import lastlog data into lastlog2 database...[0m
[2mserver # [  119.106719] systemd[1]: Starting Name Service Cache Daemon (nsncd)...[0m
[2mclient # [  119.208607] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.[0m
[2mclient # [  119.250481] systemd[1]: Finished Create SUID/SGID Wrappers.[0m
[2mclient # [  119.268745] systemd[1]: suid-sgid-wrappers.service: Consumed 2.770s CPU time over 21.185s wall clock time, 3.2M memory peak.[0m
[2mserver # [  119.277550] systemd[1]: Starting Post-Boot Actions...[0m
[2mserver # [  119.453720] systemd[1]: Started Reset console on configuration changes.[0m
[2mserver # [  119.731676] systemd[1]: Starting resolvconf update...[0m
[2mserver # [  120.963764] systemd[1]: Starting D-Bus System Message Bus...[0m
[2mserver # [  121.112942] nsncd[946]: Jun 19 09:26:29.578 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"[0m
[2mserver # [  121.142805] systemd[1]: Finished Post-Boot Actions.[0m
[2mserver # [  121.184699] systemd[1]: Started Name Service Cache Daemon (nsncd).[0m
[2mserver # [  121.497512] systemd[1]: Finished Import lastlog data into lastlog2 database.[0m
[2mserver # [  121.621619] systemd[1]: Reached target Host and Network Name Lookups.[0m
[2mserver # [  121.640412] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mserver # [  121.875948] systemd[1]: Starting User Login Management...[0m
[2mclient # [  122.923530] systemd[1]: Finished Firewall.[0m
[2mserver # [  123.796413] dbus-broker-launch[954]: Looking up NSS user entry for 'systemd-timesync'...[0m
[2mserver # [  124.247859] dbus-broker-launch[954]: NSS returned no entry for 'systemd-timesync'[0m
[2mserver # [  124.263497] dbus-broker-launch[954]: Invalid user-name in /nix/store/kif8x88ip8227h28s302ky2zz085yjcd-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"[0m
[2mserver # [  124.701937] systemd[1]: Started D-Bus System Message Bus.[0m
[2mclient # [  125.665436] systemd[1]: Finished register-nix-paths.service.[0m
[2mclient # [  125.678451] systemd[1]: Reached target System Initialization.[0m
[2mclient # [  125.718833] systemd[1]: Started Discard unused filesystem blocks once a week.[0m
[2mclient # [  125.727937] systemd[1]: Started Daily Cleanup of Temporary Directories.[0m
[2mclient # [  125.737939] systemd[1]: Reached target Timer Units.[0m
[2mclient # [  125.749779] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mclient # [  125.761547] systemd[1]: Listening on Nix Daemon Socket.[0m
[2mclient # [  125.771538] systemd[1]: Listening on Hostname Service Socket.[0m
[2mclient # [  125.778918] systemd[1]: Reached target Socket Units.[0m
[2mclient # [  125.789252] systemd[1]: Reached target Basic System.[0m
[2mclient # [  125.843198] systemd[1]: Starting Import lastlog data into lastlog2 database...[0m
[2mserver # [  125.831392] dbus-broker-launch[954]: Ready[0m
[2mclient # [  125.980364] systemd[1]: Starting Name Service Cache Daemon (nsncd)...[0m
[2mserver # [  125.945741] systemd-logind[968]: New seat seat0.[0m
[2mserver # [  126.017457] systemd[1]: Started User Login Management.[0m
[2mclient # [  126.071242] systemd[1]: Starting Post-Boot Actions...[0m
[2mclient # [  126.232016] systemd[1]: Started Reset console on configuration changes.[0m
[2mserver # [  126.240592] systemd[1]: Stopped target Host and Network Name Lookups.[0m
[2mserver # [  126.252455] systemd[1]: Stopping Host and Network Name Lookups...[0m
[2mserver # [  126.260724] systemd[1]: Stopped target User and Group Name Lookups.[0m
[2mserver # [  126.269440] systemd[1]: Stopping User and Group Name Lookups...[0m
[2mserver # [  126.343633] systemd[1]: Starting linger-users.service...[0m
[2mserver # [  126.408374] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...[0m
[2mclient # [  126.517377] systemd[1]: Starting resolvconf update...[0m
[2mserver # [  126.519939] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mserver # [  126.555797] systemd[1]: Stopped Name Service Cache Daemon (nsncd).[0m
[2mserver # [  127.067626] systemd[1]: Starting Name Service Cache Daemon (nsncd)...[0m
[2mserver # [  127.603722] systemd[1]: Finished resolvconf update.[0m
[2mserver # [  127.681414] systemd[1]: linger-users.service: Deactivated successfully.[0m
[2mserver # [  127.702801] systemd[1]: Finished linger-users.service.[0m
[2mclient # [  127.774511] systemd[1]: Starting D-Bus System Message Bus...[0m
[2mserver # [  127.798708] systemd[1]: Reached target Preparation for Network.[0m
[2mclient # [  127.903631] nsncd[1047]: Jun 19 09:26:36.371 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"[0m
[2mclient # [  127.941769] systemd[1]: Finished Post-Boot Actions.[0m
[2mserver # [  127.933449] systemd[1]: Starting DHCP Client...[0m
[2mclient # [  128.030720] systemd[1]: Started Name Service Cache Daemon (nsncd).[0m
[2mserver # [  128.117887] systemd[1]: Starting Extra networking commands....[0m
[2mserver # [  128.241902] nsncd[1020]: Jun 19 09:26:36.818 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"[0m
[2mserver # [  128.252558] systemd[1]: Started Name Service Cache Daemon (nsncd).[0m
[2mclient # [  128.370815] systemd[1]: Finished Import lastlog data into lastlog2 database.[0m
[2mserver # [  128.325675] systemd[1]: Reached target Host and Network Name Lookups.[0m
[2mserver # [  128.370560] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mclient # [  128.469925] systemd[1]: Reached target Host and Network Name Lookups.[0m
[2mclient # [  128.488668] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mclient # [  128.742399] systemd[1]: Starting User Login Management...[0m
[2mclient # [  130.849649] dbus-broker-launch[1055]: Looking up NSS user entry for 'systemd-timesync'...[0m
[2mclient # [  131.293767] dbus-broker-launch[1055]: NSS returned no entry for 'systemd-timesync'[0m
[2mclient # [  131.309844] dbus-broker-launch[1055]: Invalid user-name in /nix/store/1dhvq9hfpxgx70b72djwc0phwmc0357h-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"[0m
[2mclient # [  131.752621] systemd[1]: Started D-Bus System Message Bus.[0m
[2mclient # [  133.004007] dbus-broker-launch[1055]: Ready[0m
[2mclient # [  133.158873] systemd-logind[1069]: New seat seat0.[0m
[2mclient # [  133.259884] systemd[1]: Started User Login Management.[0m
[2mserver # [  133.338639] systemd[1]: Finished Extra networking commands..[0m
[2mclient # [  133.429369] systemd[1]: Stopped target Host and Network Name Lookups.[0m
[2mserver # [  133.384731] systemd[1]: Reached target Network.[0m
[2mclient # [  133.442873] systemd[1]: Stopping Host and Network Name Lookups...[0m
[2mclient # [  133.458383] systemd[1]: Stopped target User and Group Name Lookups.[0m
[2mclient # [  133.465014] systemd[1]: Stopping User and Group Name Lookups...[0m
[2mclient # [  133.537042] systemd[1]: Starting linger-users.service...[0m
[2mclient # [  133.593576] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...[0m
[2mserver # [  133.563248] systemd[1]: Starting Nginx Web Server...[0m
[2mclient # [  133.709748] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mclient # [  133.752806] systemd[1]: Stopped Name Service Cache Daemon (nsncd).[0m
[2mserver # [  133.781647] systemd[1]: Starting Permit User Sessions...[0m
[2mclient # [  134.269986] systemd[1]: Starting Name Service Cache Daemon (nsncd)...[0m
[2mserver # [  134.432130] dhcpcd[1051]: dhcpcd-10.3.2 starting[0m
[2mserver # [  134.730283] dhcpcd[1106]: dev: loaded udev[0m
[2mclient # [  134.817754] systemd[1]: Finished resolvconf update.[0m
[2mclient # [  134.892571] systemd[1]: linger-users.service: Deactivated successfully.[0m
[2mclient # [  134.913806] systemd[1]: Finished linger-users.service.[0m
[2mclient # [  135.013814] systemd[1]: Reached target Preparation for Network.[0m
[2mclient # [  135.153571] systemd[1]: Starting DHCP Client...[0m
[2mserver # [  135.129601] dhcpcd[1106]: no valid interfaces found[0m
[2mserver # [  135.144714] dhcpcd[1106]: [0;1;31mno valid interfaces found[0m[0m
[2mserver # [  135.243829] systemd[1]: Finished Permit User Sessions.[0m
[2mclient # [  135.329849] systemd[1]: Starting Extra networking commands....[0m
[2mserver # [  135.413623] systemd[1]: Started Getty on tty1.[0m
[2mclient # [  135.479544] nsncd[1121]: Jun 19 09:26:44.055 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"[0m
[2mclient # [  135.492575] systemd[1]: Started Name Service Cache Daemon (nsncd).[0m
[2mserver # [  135.473639] systemd[1]: Reached target Login Prompts.[0m
[2mclient # [  135.573698] systemd[1]: Reached target Host and Network Name Lookups.[0m
[2mclient # [  135.596003] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mserver # [  139.200724] nginx-pre-start[1117]: nginx: the configuration file /nix/store/pn3wsx6h7hcc29lxs79ks0wmgxfi4n6d-nginx.conf syntax is ok[0m
[2mserver # [  139.240319] nginx-pre-start[1117]: nginx: configuration file /nix/store/pn3wsx6h7hcc29lxs79ks0wmgxfi4n6d-nginx.conf test is successful[0m
[2mserver # [  139.372457] systemd[1]: Started Nginx Web Server.[0m
[2mclient # [  140.400685] systemd[1]: Finished Extra networking commands..[0m
[2mclient # [  140.442590] systemd[1]: Reached target Network.[0m
[2mclient # [  140.562434] systemd[1]: Starting Permit User Sessions...[0m
[2mclient # [  141.400780] dhcpcd[1153]: dhcpcd-10.3.2 starting[0m
[2mclient # [  141.492495] systemd[1]: Finished Permit User Sessions.[0m
[2mclient # [  141.631930] dhcpcd[1206]: dev: loaded udev[0m
[2mclient # [  141.697697] systemd[1]: Started Getty on tty1.[0m
[2mclient # [  141.760480] systemd[1]: Reached target Login Prompts.[0m
[2mclient # [  141.923864] dhcpcd[1206]: no valid interfaces found[0m
[2mclient # [  141.935886] dhcpcd[1206]: [0;1;31mno valid interfaces found[0m[0m
[2mserver # [  143.210319] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse[0m
[2mclient # [  143.301922] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse[0m
[2mclient # [  146.255532] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.[0m
[2mserver # [  146.523713] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.[0m
[2mclient # [  147.422901] systemd[1]: Condition check resulted in /dev/ttyS0 being skipped.[0m
[2mclient # [  147.607307] systemd[1]: Started backdoor.service.[0m
[2mserver # [  147.618470] (udev-worker)[1155]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mserver # [  147.748555] 8021q: 802.1Q VLAN Support v1.8[0m
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run 'systemctl status backdoor.service'.
[2mclient # [  148.036392] 8021q: 802.1Q VLAN Support v1.8[0m
[2mclient # [  148.963784] (udev-worker)[1219]: [0;1;33m[0;1;38:5:185meth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.[0m[0m
[2mclient # [  149.002601] (udev-worker)[1219]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mclient # [  149.038040] (udev-worker)[1223]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mclient # connecting to host...[0m
[2mclient # [  151.089042] systemd[1]: Condition check resulted in Virtio network device being skipped.[0m
[2mclient # [  151.340369] systemd[1]: Starting Address configuration of eth1...[0m
[2mclient # [  151.776210] cfg80211: Loading compiled-in X.509 certificates for regulatory database[0m
[2mserver # [  151.873254] cfg80211: Loading compiled-in X.509 certificates for regulatory database[0m
[2mclient # [  152.203011] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'[0m
[2mclient # [  152.211030] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'[0m
[2mserver # [  152.196885] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'[0m
[2mserver # [  152.206990] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'[0m
[2mclient # [  152.257368] faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2[0m
[2mclient # [  152.266896] cfg80211: failed to load regulatory.db[0m
[2mserver # [  152.234894] faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2[0m
[2mserver # [  152.239135] cfg80211: failed to load regulatory.db[0m
[2mclient # [  153.116937] 8021q: adding VLAN 0 to HW filter on device eth1[0m
[2mserver # [  153.431205] 8021q: adding VLAN 0 to HW filter on device eth0[0m
[2mserver # [  153.387966] dhcpcd[1106]: eth0: waiting for carrier[0m
[2mserver # [  153.402848] dhcpcd[1106]: eth0: carrier acquired[0m
[2mclient # [  153.458857] network-addresses-eth1-start[1242]: adding address 192.168.1.1/24... done[0m
[2mserver # [  153.605972] dhcpcd[1106]: DUID 00:01:00:01:31:c7:c7:e6:52:54:00:12:34:56[0m
[2mserver # [  153.616546] dhcpcd[1106]: eth0: IAID 00:12:34:56[0m
[2mserver # [  153.627494] dhcpcd[1106]: eth0: adding address fe80::5054:ff:fe12:3456[0m
[2mclient # [  153.729218] network-addresses-eth1-start[1242]: adding address 2001:db8:1::1/64... done[0m
[2mserver # [  154.043876] systemd[1]: Condition check resulted in /dev/ttyS0 being skipped.[0m
[2mclient # [  154.116988] systemd[1]: Finished Address configuration of eth1.[0m
[2mserver # [  154.127686] (udev-worker)[1170]: [0;1;33m[0;1;38:5:185meth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.[0m[0m
[2mserver # [  154.136952] (udev-worker)[1170]: Network interface NamePolicy= disabled on kernel command line.[0m
[2mserver # [  154.204522] systemd[1]: Started backdoor.service.[0m
[2mclient # [  154.371059] 8021q: adding VLAN 0 to HW filter on device eth0[0m
[2mclient # [  154.337862] dhcpcd[1206]: eth0: waiting for carrier[0m
[2mclient # [  154.362959] dhcpcd[1206]: eth0: carrier acquired[0m
[2mserver # [  154.417541] dhcpcd[1106]: eth0: soliciting a DHCP lease[0m
[2mclient # [  154.698260] dhcpcd[1206]: DUID 00:01:00:01:31:c7:c7:e7:52:54:00:12:34:56[0m
[2mclient # [  154.709291] dhcpcd[1206]: eth0: IAID 00:12:34:56[0m
[2mclient # [  154.727276] dhcpcd[1206]: eth0: adding address fe80::5054:ff:fe12:3456[0m
[2mserver # [  154.794756] NET: Registered PF_PACKET protocol family[0m
[2mserver # [  154.795578] dhcpcd[1106]: eth0: offered 10.0.2.15 from 10.0.2.2[0m
[2mserver # [  154.825661] dhcpcd[1106]: eth0: probing address 10.0.2.15/24[0m
[2mserver # [  155.072325] dhcpcd[1106]: eth0: soliciting an IPv6 router[0m
[2mserver # [  155.142538] dhcpcd[1106]: eth0: Router Advertisement from fe80::2[0m
[2mserver # [  155.165649] dhcpcd[1106]: eth0: adding address fec0::5054:ff:fe12:3456/64[0m
[2mserver # [  155.199532] dhcpcd[1106]: eth0: adding route to fec0::/64[0m
[2mserver # [  155.212653] dhcpcd[1106]: eth0: adding default route via fe80::2[0m
[2mserver # [  155.406594] systemd[1]: Condition check resulted in Virtio network device being skipped.[0m
[2mserver # [  155.549493] systemd[1]: Starting Address configuration of eth1...[0m
[2mserver # connecting to host...[0m
server: Guest shell says: b'Spawning backdoor root shell...\n'
server: connected to guest root shell
server: (connecting took 158.57 seconds)
server: (finished: waiting for the VM to finish booting, in 158.57 seconds)
[2mclient # [  156.393905] dhcpcd[1206]: eth0: soliciting an IPv6 router[0m
[2mclient # [  156.428527] dhcpcd[1206]: eth0: Router Advertisement from fe80::2[0m
[2mclient # [  156.443558] dhcpcd[1206]: eth0: adding address fec0::5054:ff:fe12:3456/64[0m
[2mclient # [  156.472565] dhcpcd[1206]: eth0: adding route to fec0::/64[0m
[2mclient # [  156.482623] dhcpcd[1206]: eth0: adding default route via fe80::2[0m
[2mclient # [  156.583612] dhcpcd[1206]: eth0: soliciting a DHCP lease[0m
[2mclient # [  156.867257] NET: Registered PF_PACKET protocol family[0m
[2mclient # [  156.847514] dhcpcd[1206]: eth0: offered 10.0.2.15 from 10.0.2.2[0m
[2mclient # [  156.865901] dhcpcd[1206]: eth0: probing address 10.0.2.15/24[0m
[2mserver # [  157.640410] 8021q: adding VLAN 0 to HW filter on device eth1[0m
[2mserver # [  157.995891] network-addresses-eth1-start[1191]: adding address 192.168.1.2/24... done[0m
[2mserver # [  158.299907] network-addresses-eth1-start[1191]: adding address 2001:db8:1::2/64... done[0m
[2mserver # [  158.966746] systemd[1]: Finished Address configuration of eth1.[0m
server: (finished: waiting for unit nginx.service, in 161.49 seconds)
client: [1m[32mwaiting for unit multi-user.target[0m
client: [1m[32mwaiting for the VM to finish booting[0m
client: Guest shell says: b'Spawning backdoor root shell...\n'
client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
[2mserver # [  160.636683] dhcpcd[1106]: eth0: leased 10.0.2.15 for 86400 seconds[0m
[2mserver # [  160.650554] dhcpcd[1106]: eth0: adding route to 10.0.2.0/24[0m
[2mserver # [  160.657356] dhcpcd[1106]: eth0: adding default route via 10.0.2.2[0m
[2mclient # [  161.999370] dhcpcd[1206]: eth0: leased 10.0.2.15 for 86400 seconds[0m
[2mclient # [  162.014523] dhcpcd[1206]: eth0: adding route to 10.0.2.0/24[0m
[2mclient # [  162.019373] dhcpcd[1206]: eth0: adding default route via 10.0.2.2[0m
[2mserver # [  163.807624] systemd[1]: Started DHCP Client.[0m
[2mserver # [  163.845675] systemd[1]: Reached target Multi-User System.[0m
[2mserver # [  163.858476] systemd[1]: Startup finished in 6.771s (kernel) + 1min 3.001s (initrd) + 1min 34.084s (userspace) = 2min 43.856s.[0m
[2mclient # [  166.090543] systemd[1]: Started DHCP Client.[0m
[2mclient # [  166.130503] systemd[1]: Reached target Multi-User System.[0m
[2mclient # [  166.149663] systemd[1]: Startup finished in 6.850s (kernel) + 1min 2.903s (initrd) + 1min 36.391s (userspace) = 2min 46.145s.[0m
client: (finished: waiting for unit multi-user.target, in 8.18 seconds)
client: [1m[32mwaiting for file '/tmp/passed_stage1'[0m
[2mserver # [  169.674761] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3[0m
[2mserver # [  169.714818] ACPI: button: Power Button [PWRF][0m
[2mserver # [  170.372223] mousedev: PS/2 mouse device common for all mice[0m
[2mserver # [  170.699784] rtc_cmos 00:05: RTC can wake from S4[0m
[2mserver # [  170.750088] rtc_cmos 00:05: registered as rtc0[0m
[2mserver # [  170.758909] rtc_cmos 00:05: setting system clock to 2026-06-19T09:27:20 UTC (1781861240)[0m
[2mserver # [  170.802904] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs[0m
[2mserver # [  170.859648] parport_pc 00:03: reported by Plug and Play ACPI[0m
[2mserver # [  170.870413] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)][0m
[2mserver # [  170.906340] Floppy drive(s): fd0 is 2.88M AMI BIOS[0m
[2mserver # [  170.928205] FDC 0 is a S82078B[0m
[2mserver # [  173.444292] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console[0m
[2mserver # [  173.497073] Console: switching to colour dummy device 80x25[0m
[2mserver # [  173.539803] [drm] Found bochs VGA, ID 0xb0c5.[0m
[2mserver # [  173.540142] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.[0m
[2mserver # [  173.677116] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0[0m
[2mserver # [  173.704895] bochs-drm 0000:00:02.0: [drm] Registered 1 planes with drm panic[0m
[2mserver # [  173.705298] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0[0m
[2mserver # [  173.737979] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD[0m
[2mserver # [  173.850415] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4[0m
[2mclient # [  174.369180] mousedev: PS/2 mouse device common for all mice[0m
[2mserver # [  174.391339] fbcon: bochs-drmdrmfb (fb0) is primary device[0m
[2mserver # [  174.554070] Console: switching to colour frame buffer device 160x50[0m
[2mserver # [  174.594042] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device[0m
[2mserver # [  174.860294] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input5[0m
[2mserver # [  177.524776] systemd[1]: Starting Virtual Console Setup...[0m
[2mserver # [  181.900660] systemd-vconsole-setup[1325]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mserver # [  181.964911] systemd[1]: Finished Virtual Console Setup.[0m
[2mserver # [  183.754612] kvm_amd: Nested Virtualization enabled[0m
[2mserver # [  183.758887] kvm_amd: Nested Paging enabled[0m
[2mserver # [  183.763762] kvm_amd: Virtual GIF supported[0m
[2mserver # [  183.764158] kvm_amd: PMU virtualization is disabled[0m
[2mserver # [  187.490977] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.[0m
[2mserver # [  188.477961] systemd-logind[968]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)[0m
[2mclient # [  189.704768] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3[0m
[2mclient # [  189.752999] ACPI: button: Power Button [PWRF][0m
[2mserver # [  190.973766] systemd-logind[968]: Watching system buttons on /dev/input/event2 (Power Button)[0m
[2mserver # [  191.398201] ppdev: user-space parallel port driver[0m
[2mserver # [  192.022977] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.[0m
[2mserver # [  192.041598] systemd[1]: Stopped Virtual Console Setup.[0m
[2mserver # [  192.061496] systemd[1]: systemd-vconsole-setup.service: Consumed 1.318s CPU time over 14.518s wall clock time, 2.7M memory peak.[0m
[2mserver # [  192.080588] systemd[1]: Stopping Virtual Console Setup...[0m
[2mserver # [  192.230524] systemd[1]: Starting Virtual Console Setup...[0m
[2mserver # [  196.075907] systemd-vconsole-setup[1359]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mserver # [  196.219975] systemd[1]: Finished Virtual Console Setup.[0m
[2mserver # [  197.392696] systemd-logind[968]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)[0m
[2mclient # [  201.224517] rtc_cmos 00:05: RTC can wake from S4[0m
[2mclient # [  201.308924] rtc_cmos 00:05: registered as rtc0[0m
[2mclient # [  201.332362] rtc_cmos 00:05: setting system clock to 2026-06-19T09:27:50 UTC (1781861270)[0m
[2mclient # [  201.380132] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs[0m
[2mclient # [  201.457535] parport_pc 00:03: reported by Plug and Play ACPI[0m
[2mclient # [  201.480820] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)][0m
[2mclient # [  201.495297] Floppy drive(s): fd0 is 2.88M AMI BIOS[0m
[2mclient # [  201.525317] FDC 0 is a S82078B[0m
[2mclient # [  220.211286] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console[0m
[2mclient # [  220.248567] Console: switching to colour dummy device 80x25[0m
[2mclient # [  220.309425] [drm] Found bochs VGA, ID 0xb0c5.[0m
[2mclient # [  220.309897] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.[0m
[2mclient # [  220.415238] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0[0m
[2mclient # [  220.453280] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD[0m
[2mclient # [  220.463358] bochs-drm 0000:00:02.0: [drm] Registered 1 planes with drm panic[0m
[2mclient # [  220.481712] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0[0m
[2mclient # [  221.090497] fbcon: bochs-drmdrmfb (fb0) is primary device[0m
[2mclient # [  221.534348] Console: switching to colour frame buffer device 160x50[0m
[2mclient # [  221.634297] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device[0m
[2mclient # [  226.553744] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4[0m
[2mclient # [  227.542135] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input5[0m
[2mclient # [  244.848250] kvm_amd: Nested Virtualization enabled[0m
[2mclient # [  244.858058] kvm_amd: Nested Paging enabled[0m
[2mclient # [  244.864683] kvm_amd: Virtual GIF supported[0m
[2mclient # [  244.865056] kvm_amd: PMU virtualization is disabled[0m
[2mclient # [  253.939603] systemd[1]: Starting Time & Date Service...[0m
[2mclient # [  258.128797] systemd[1]: Started Time & Date Service.[0m
[2mclient # [  262.193765] systemd[1]: Starting Virtual Console Setup...[0m
[2mclient # [  268.098749] systemd-vconsole-setup[1843]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mclient # [  268.238666] systemd[1]: Finished Virtual Console Setup.[0m
[2mclient # [  272.167012] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.[0m
[2mclient # [  275.802781] systemd-logind[1069]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)[0m
[2mclient # [  282.807693] systemd-logind[1069]: Watching system buttons on /dev/input/event2 (Power Button)[0m
[2mclient # [  289.030642] systemd[1]: systemd-timedated.service: Deactivated successfully.[0m
[2mclient # [  289.074396] systemd[1]: systemd-timedated.service: Consumed 1.153s CPU time over 35.199s wall clock time, 2.4M memory peak.[0m
[2mclient # [  289.454364] ppdev: user-space parallel port driver[0m
[2mclient # [  295.494020] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.[0m
[2mclient # [  295.512433] systemd[1]: Stopped Virtual Console Setup.[0m
[2mclient # [  295.523695] systemd[1]: systemd-vconsole-setup.service: Consumed 1.278s CPU time over 33.329s wall clock time, 2.5M memory peak.[0m
[2mclient # [  295.531716] systemd[1]: Stopping Virtual Console Setup...[0m
[2mclient # [  295.642966] systemd[1]: Starting Virtual Console Setup...[0m
[2mclient # [  300.093784] systemd-vconsole-setup[2020]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mclient # [  300.155944] systemd[1]: Finished Virtual Console Setup.[0m
[2mclient # [  302.283850] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.[0m
[2mclient # [  302.296665] systemd[1]: Stopped Virtual Console Setup.[0m
[2mclient # [  302.309306] systemd[1]: Stopping Virtual Console Setup...[0m
[2mclient # [  302.435412] systemd[1]: Starting Virtual Console Setup...[0m
[2mclient # [  306.980018] systemd-vconsole-setup[2051]: [0;1;39mConfiguration of first virtual console was skipped, ignoring remaining ones.[0m[0m
[2mclient # [  307.044943] systemd[1]: Finished Virtual Console Setup.[0m
[2mclient # [  309.313440] systemd-logind[1069]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)[0m
[2mclient # Traceback (most recent call last):[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/connectionpool.py", line 534, in _make_request[0m
[2mclient #     response = conn.getresponse()[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/connection.py", line 571, in getresponse[0m
[2mclient #     httplib_response = super().getresponse()[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/http/client.py", line 1450, in getresponse[0m
[2mclient #     response.begin()[0m
[2mclient #     ~~~~~~~~~~~~~~^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/http/client.py", line 336, in begin[0m
[2mclient #     version, status, reason = self._read_status()[0m
[2mclient #                               ~~~~~~~~~~~~~~~~~^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/http/client.py", line 297, in _read_status[0m
[2mclient #     line = str(self.fp.readline(_MAXLINE + 1), "iso-8859-1")[0m
[2mclient #                ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/socket.py", line 719, in readinto[0m
[2mclient #     return self._sock.recv_into(b)[0m
[2mclient #            ~~~~~~~~~~~~~~~~~~~~^^^[0m
[2mclient # TimeoutError: timed out[0m
[2mclient # [0m
[2mclient # The above exception was the direct cause of the following exception:[0m
[2mclient # [0m
[2mclient # Traceback (most recent call last):[0m
[2mclient #   File "/run/current-system/sw/bin/test-runner", line 14, in <module>[0m
[2mclient #     driver = Firefox(options=options, service=service)[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/firefox/webdriver.py", line 69, in __init__[0m
[2mclient #     super().__init__(command_executor=executor, options=self.options)[0m
[2mclient #     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/common/webdriver.py", line 25, in __init__[0m
[2mclient #     super().__init__(*args, **kwargs)[0m
[2mclient #     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/remote/webdriver.py", line 257, in __init__[0m
[2mclient #     self.start_session(capabilities)[0m
[2mclient #     ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/remote/webdriver.py", line 352, in start_session[0m
[2mclient #     response = self.execute(Command.NEW_SESSION, caps)["value"][0m
[2mclient #                ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/remote/webdriver.py", line 429, in execute[0m
[2mclient #     response = cast(RemoteConnection, self.command_executor).execute(driver_command, params)[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/remote/remote_connection.py", line 406, in execute[0m
[2mclient #     return self._request(command_info[0], url, body=data)[0m
[2mclient #            ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/remote/remote_connection.py", line 430, in _request[0m
[2mclient #     response = self._conn.request(method, url, body=body, headers=headers, timeout=self._client_config.timeout)[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/_request_methods.py", line 143, in request[0m
[2mclient #     return self.request_encode_body([0m
[2mclient #            ~~~~~~~~~~~~~~~~~~~~~~~~^[0m
[2mclient #         method, url, fields=fields, headers=headers, **urlopen_kw[0m
[2mclient #         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #     )[0m
[2mclient #     ^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/_request_methods.py", line 278, in request_encode_body[0m
[2mclient #     return self.urlopen(method, url, **extra_kw)[0m
[2mclient #            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/poolmanager.py", line 457, in urlopen[0m
[2mclient #     response = conn.urlopen(method, u.request_uri, **kw)[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/connectionpool.py", line 841, in urlopen[0m
[2mclient #     retries = retries.increment([0m
[2mclient #         method, url, error=new_e, _pool=self, _stacktrace=sys.exc_info()[2][0m
[2mclient #     )[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/util/retry.py", line 490, in increment[0m
[2mclient #     raise reraise(type(error), error, _stacktrace)[0m
[2mclient #           ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/util/util.py", line 39, in reraise[0m
[2mclient #     raise value[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/connectionpool.py", line 787, in urlopen[0m
[2mclient #     response = self._make_request([0m
[2mclient #         conn,[0m
[2mclient #     ...<10 lines>...[0m
[2mclient #         **response_kw,[0m
[2mclient #     )[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/connectionpool.py", line 536, in _make_request[0m
[2mclient #     self._raise_timeout(err=e, url=url, timeout_value=read_timeout)[0m
[2mclient #     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[2mclient #   File "/nix/store/qklhi4iyh60akscdwlcpyqi4yzdwjvmr-python3-3.13.13-env/lib/python3.13/site-packages/urllib3/connectionpool.py", line 367, in _raise_timeout[0m
[2mclient #     raise ReadTimeoutError([0m
[2mclient #         self, url, f"Read timed out. (read timeout={timeout_value})"[0m
[2mclient #     ) from err[0m
[2mclient # urllib3.exceptions.ReadTimeoutError: HTTPConnectionPool(host='localhost', port=40649): Read timed out. (read timeout=120)[0m
[2mserver # [  906.554691] systemd[1]: Starting Cleanup of Temporary Directories...[0m
[2mserver # [  907.781766] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.[0m
[2mserver # [  907.792974] systemd[1]: Finished Cleanup of Temporary Directories.[0m
[2mclient # [  911.292726] systemd[1]: Starting Cleanup of Temporary Directories...[0m
[2mclient # [  912.697843] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.[0m
[2mclient # [  912.708522] systemd[1]: Finished Cleanup of Temporary Directories.[0m
[31m!!! [0mTraceback (most recent call last):
[31m!!! [0m  File "<string>", line 6, in <module>
[31m!!! [0m    client.wait_for_file("/tmp/passed_stage1")
[31m!!! [0m
[31m!!! [0mRequestedAssertionFailed: action timed out after 900.21 seconds (timeout=900)
[1m[32mcleanup[0m
kill QemuMachine (pid 14)
[2mclient # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)[0m
kill QemuMachine (pid 15)
[2mserver # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)[0m
(finished: cleanup, in 0.32 seconds)
`</pre>

---

I also get similar build failures on my aarch64-linux machine for `python3.13-devpi-server-6.19.2`, all in the check phase. This prevents the other dependents to be built.

[l4c7ywyapwk427j5nfr99vy8mr7ynci4-python3.13-devpi-server-6.19.2.drv.log](https://github.com/user-attachments/files/29132270/l4c7ywyapwk427j5nfr99vy8mr7ynci4-python3.13-devpi-server-6.19.2.drv.log)
