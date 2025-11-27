From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixpkgs-manual:_`passthru.shell`=E2=80=99s_`redirects`_command_?= =?utf-8?q?fails_if_path_to_`doc/shell.nix`_contains_spaces?=
Date: Thu, 27 Nov 2025 13:44:01 +0000
Message-ID: <465609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465609
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

[`doc/README.md` says:](https://github.com/NixOS/nixpkgs/blob/a676e1a423bbe9154e0fcf8831ad01521b78b143/doc/README.md#development-environment)

> In order to reduce repetition, consider using tools from the provided development environment:
>
> Load it from the Nixpkgs documentation directory with
>
> ```ShellSession
> $ cd /path/to/nixpkgs/doc
> $ nix-shell
> ```
One of the commands provided by that shell is `redirects`. If the path to your local copy of Nixpkgs contains spaces, then that `redirects` command will always fail to run.

### Steps to reproduce

1. Create a file named `running-redirects-command-from-doc-shell-with-spaces-in-nixpkgs-path.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "a676e1a423bbe9154e0fcf8831ad01521b78b143";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1v2cs4qy9qgadx1iji0c68fvwhf72d17cwmcqc74n6qrnw5f6rh8";
      };
      pkgs = import nixpkgsDirectory { };

      nixosModule =
        {
          config,
          lib,
          modulesPath,
          pkgs,
          ...
        }:
        {
          imports = [
            "${modulesPath}/installer/cd-dvd/channel.nix"
          ];
          environment.etc =
            let
              nixpkgsDirectory = config.environment.etc.nixpkgsDirectory.source;
              docShell = import "${nixpkgsDirectory}/doc/shell.nix";
              ciPinned = lib.strings.fromJSON (lib.strings.readFile "${nixpkgsDirectory}/ci/pinned.json");
              ciNixpkgs = builtins.fetchTarball {
                inherit (ciPinned.pins.nixpkgs) url;
                sha256 = ciPinned.pins.nixpkgs.hash;
              };
            in
            {
              nixpkgsDirectory.source = pkgs.path;
              # Normally, Nix will download any needed dependencies when you run
              # “nix-shell”. NixOS test VMs don’t (normally) have access to the
              # Internet so we need to make sure that any dependencies for starting the
              # shell are downloaded before the shell starts.
              shellDependencies.source = pkgs.writeClosure [
                docShell.drvPath
                ciNixpkgs
              ];
            };
          # Without this, we’ll run out of space when we try to make a copy of the
          # Nixpkgs directory.
          virtualisation.diskSize = 2 * 1024;
          # This prevents Nix from potentially wasting time trying to connect to
          # the Internet.
          nix.settings.substitute = false;
        };
    in
    pkgs.testers.runNixOSTest {
      name = "running-redirects-command-from-doc-shell-with-spaces-in-nixpkgs-path";
      nodes.main = nixosModule;
      testScript = ''
        import shlex


        def run_redirects_from(path: str) -> None:
          main.succeed(f"cd {shlex.quote(path)} && nix-shell --run 'redirects --help'")


        main.succeed("cp --recursive /etc/nixpkgsDirectory/ 'nixpkgs directory'")
        run_redirects_from("/etc/nixpkgsDirectory/doc")
        run_redirects_from("nixpkgs directory/doc")
      '';
    }
    ```
1. Try to build that Nix expression by running this command:

    ```nix
    nix-build <path to running-redirects-command-from-doc-shell-with-spaces-in-nixpkgs-path.nix>
    ```
### Expected behaviour

`redirects --help` does the same thing regardless of where my local copy of Nixpkgs is located

### Screenshots

_No response_

### Relevant log output
```console
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 9; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    main,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t, debug
main: must succeed: cp --recursive /etc/nixpkgsDirectory/ 'nixpkgs directory'
main: waiting for the VM to finish booting
main: starting vm
mke2fs 1.47.3 (8-Jul-2025)
main # Disk image does not exist, creating the virtualisation disk image...
main # Formatting '/build/vm-state-main/tmp.TsHjcqhY8t', fmt=raw size=2147483648
main # Discarding device blocks: done         
main # Creating filesystem with 524288 4k blocks and 131072 inodes
main # Filesystem UUID: 121020fb-f817-46ef-a408-a7651d990f20
main # Superblock backups stored on blocks:
main #  32768, 98304, 163840, 229376, 294912
main # 
main # Allocating group tables: done 
main # Writing inode tables: done 
main # Creating journal (16384 blocks): done
main # Writing superblocks and filesystem accounting information: done 
main # 
main # Virtualisation disk image created.
main: QEMU running (pid 11)
main # SeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
main # 
main # 
main # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1920+3EF31920 CA00
main # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
main # 
main # 
main # 
main # 
main # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1920 3EF31920 CB00
main # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
main # 
main # 
main # Booting from ROM...
main # Probing EDD (edd=off to disable)... ok
main # [    0.000000] Linux version 6.12.59 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Mon Nov 24 09:36:08 UTC 2025
main # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/gzsx5rfapwgkj912nd0qc0xis4p5cnkv-nixos-system-main-test/init regInfo=/nix/store/z7g0qr2yxr2kk6kzp5rc3l743774zgh0-closure-info/registration console=ttyS0,115200n8 console=tty0
main # [    0.000000] BIOS-provided physical RAM map:
main # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
main # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
main # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
main # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
main # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
main # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
main # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
main # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
main # [    0.000000] NX (Execute Disable) protection: active
main # [    0.000000] APIC: Static calls initialized
main # [    0.000000] SMBIOS 2.8 present.
main # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
main # [    0.000000] DMI: Memory slots populated: 1/1
main # [    0.000000] Hypervisor detected: KVM
main # [    0.000000] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
main # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
main # [    0.000000] kvm-clock: using sched offset of 1111659656 cycles
main # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
main # [    0.000005] tsc: Detected 3599.998 MHz processor
main # [    0.000875] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
main # [    0.000903] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
main # [    0.000906] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
main # [    0.003051] found SMP MP-table at [mem 0x000f5470-0x000f547f]
main # [    0.003065] Using GB pages for direct mapping
main # [    0.003202] RAMDISK: [mem 0x3f3cd000-0x3ffcffff]
main # [    0.003209] ACPI: Early table checksum verification disabled
main # [    0.003212] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
main # [    0.003215] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
main # [    0.003219] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
main # [    0.003226] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
main # [    0.003228] ACPI: FACS 0x000000003FFE0000 000040
main # [    0.003230] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
main # [    0.003232] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
main # [    0.003235] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
main # [    0.003236] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
main # [    0.003237] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
main # [    0.003238] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
main # [    0.003239] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
main # [    0.003239] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
main # [    0.003240] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
main # [    0.003648] No NUMA configuration found
main # [    0.003649] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
main # [    0.003652] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
main # [    0.003725] Zone ranges:
main # [    0.003726]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
main # [    0.003727]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
main # [    0.003729]   Normal   empty
main # [    0.003729]   Device   empty
main # [    0.003730] Movable zone start for each node
main # [    0.003731] Early memory node ranges
main # [    0.003731]   node   0: [mem 0x0000000000001000-0x000000000009efff]
main # [    0.003732]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
main # [    0.003733] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
main # [    0.005782] On node 0, zone DMA: 1 pages in unavailable ranges
main # [    0.005996] On node 0, zone DMA: 97 pages in unavailable ranges
main # [    0.079372] On node 0, zone DMA32: 37 pages in unavailable ranges
main # [    0.080266] ACPI: PM-Timer IO Port: 0x608
main # [    0.080281] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
main # [    0.080307] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
main # [    0.080310] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
main # [    0.080311] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
main # [    0.080312] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
main # [    0.080313] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
main # [    0.080314] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
main # [    0.080316] ACPI: Using ACPI (MADT) for SMP configuration information
main # [    0.080318] ACPI: HPET id: 0x8086a201 base: 0xfed00000
main # [    0.080322] TSC deadline timer available
main # [    0.080327] CPU topo: Max. logical packages:   1
main # [    0.080328] CPU topo: Max. logical dies:       1
main # [    0.080328] CPU topo: Max. dies per package:   1
main # [    0.080332] CPU topo: Max. threads per core:   1
main # [    0.080333] CPU topo: Num. cores per package:     1
main # [    0.080334] CPU topo: Num. threads per package:   1
main # [    0.080334] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
main # [    0.080353] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
main # [    0.080385] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
main # [    0.080386] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
main # [    0.080388] [mem 0x40000000-0xfeffbfff] available for PCI devices
main # [    0.080389] Booting paravirtualized kernel on KVM
main # [    0.080392] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
main # [    0.084750] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
main # [    0.116175] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
main # [    0.116227] kvm-guest: PV spinlocks disabled, single CPU
main # [    0.116229] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/gzsx5rfapwgkj912nd0qc0xis4p5cnkv-nixos-system-main-test/init regInfo=/nix/store/z7g0qr2yxr2kk6kzp5rc3l743774zgh0-closure-info/registration console=ttyS0,115200n8 console=tty0
main # [    0.116330] Unknown kernel command line parameters "regInfo=/nix/store/z7g0qr2yxr2kk6kzp5rc3l743774zgh0-closure-info/registration", will be passed to user space.
main # [    0.116349] random: crng init done
main # [    0.117233] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
main # [    0.117682] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
main # [    0.117707] Fallback order for Node 0: 0
main # [    0.117710] Built 1 zonelists, mobility grouping on.  Total pages: 262009
main # [    0.117711] Policy zone: DMA32
main # [    0.158769] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
main # [    0.188352] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
main # [    0.255795] allocated 2097152 bytes of page_ext
main # [    0.255874] ftrace: allocating 46206 entries in 181 pages
main # [    0.262824] ftrace: allocated 181 pages with 5 groups
main # [    0.263686] Dynamic Preempt: voluntary
main # [    0.265034] rcu: Preemptible hierarchical RCU implementation.
main # [    0.265034] rcu:      RCU event tracing is enabled.
main # [    0.265035] rcu:      RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
main # [    0.265036]   Trampoline variant of Tasks RCU enabled.
main # [    0.265036]   Rude variant of Tasks RCU enabled.
main # [    0.265036]   Tracing variant of Tasks RCU enabled.
main # [    0.265037] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
main # [    0.265038] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
main # [    0.265076] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
main # [    0.265078] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
main # [    0.265079] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
main # [    0.270465] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
main # [    0.270731] rcu: srcu_init: Setting srcu_struct sizes based on contention.
main # [    0.270829] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
main # [    0.277003] Console: colour VGA+ 80x25
main # [    0.277006] printk: legacy console [tty0] enabled
main # [    0.314567] printk: legacy console [ttyS0] enabled
main # [    0.463536] ACPI: Core revision 20240827
main # [    0.464800] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
main # [    0.467078] APIC: Switch to symmetric I/O mode setup
main # [    0.468483] x2apic enabled
main # [    0.469507] APIC: Switched APIC routing to: physical x2apic
main # [    0.471842] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
main # [    0.473303] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33e451ab1a6, max_idle_ns: 440795278720 ns
main # [    0.475736] Calibrating delay loop (skipped) preset value.. 7199.99 BogoMIPS (lpj=3599998)
main # [    0.477814] x86/cpu: User Mode Instruction Prevention (UMIP) activated
main # [    0.479829] mce: [Firmware Bug]: Your BIOS is not setting up LVT offset 0x2 for deferred error IRQs correctly.
main # [    0.481740] unchecked MSR access error: RDMSR from 0x852 at rIP: 0xffffffffa3096107 (native_read_msr+0x7/0x40)
main # [    0.482732] Call Trace:
main # [    0.483734]  <TASK>
main # [    0.484373]  native_apic_msr_read+0x20/0x30
main # [    0.485536]  setup_APIC_eilvt+0x47/0x110
main # [    0.486487]  mce_amd_feature_init+0x471/0x4c0
main # [    0.487735]  mcheck_cpu_init+0x1ab/0x460
main # [    0.488734]  identify_cpu+0x386/0x5d0
main # [    0.489733]  ? mutex_lock+0x12/0x30
main # [    0.490659]  arch_cpu_finalize_init+0x20/0x170
main # [    0.491741]  start_kernel+0x6d0/0x760
main # [    0.492738]  x86_64_start_reservations+0x24/0x30
main # [    0.493733]  x86_64_start_kernel+0x96/0xa0
main # [    0.494733]  common_startup_64+0x13e/0x141
main # [    0.495735]  </TASK>
main # [    0.496733] LVT offset 2 assigned for vector 0xf4
main # [    0.497733] [Firmware Bug]: cpu 0, try to use APIC520 (LVT offset 2) for vector 0xf4, but the register is already in use for vector 0x0 on this cpu
main # [    0.499778] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
main # [    0.500733] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
main # [    0.501739] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
main # [    0.503735] Spectre V2 : Mitigation: Retpolines
main # [    0.504733] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
main # [    0.506732] Spectre V2 : Enabling Speculation Barrier for firmware calls
main # [    0.508733] active return thunk: retbleed_return_thunk
main # [    0.509733] RETBleed: Mitigation: untrained return thunk
main # [    0.510735] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
main # [    0.511734] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
main # [    0.512747] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
main # [    0.513733] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
main # [    0.515733] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
main # [    0.516733] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
main # [    0.517732] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.
main # [    0.540688] Freeing SMP alternatives memory: 40K
main # [    0.541734] pid_max: default: 32768 minimum: 301
main # [    0.542798] LSM: initializing lsm=capability,landlock,yama,bpf
main # [    0.543809] landlock: Up and running.
main # [    0.545424] Yama: becoming mindful.
main # [    0.546518] LSM support for eBPF active
main # [    0.547520] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
main # [    0.548753] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
main # [    0.552150] smpboot: CPU0: AMD Ryzen 5 3600 6-Core Processor (family: 0x17, model: 0x71, stepping: 0x0)
main # [    0.553330] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
main # [    0.553737] ... version:                0
main # [    0.554735] ... bit width:              48
main # [    0.555735] ... generic registers:      6
main # [    0.556735] ... value mask:             0000ffffffffffff
main # [    0.557735] ... max period:             00007fffffffffff
main # [    0.558734] ... fixed-purpose events:   0
main # [    0.559734] ... event mask:             000000000000003f
main # [    0.560814] signal: max sigframe size: 1776
main # [    0.561808] rcu: Hierarchical SRCU implementation.
main # [    0.562735] rcu:      Max phase no-delay instances is 400.
main # [    0.567804] smp: Bringing up secondary CPUs ...
main # [    0.568745] smp: Brought up 1 node, 1 CPU
main # [    0.569736] smpboot: Total of 1 processors activated (7199.99 BogoMIPS)
main # [    0.570882] Memory: 962120K/1048036K available (16384K kernel code, 2645K rwdata, 12580K rodata, 3408K init, 3360K bss, 78836K reserved, 0K cma-reserved)
main # [    0.571972] devtmpfs: initialized
main # [    0.572842] x86/mm: Memory block size: 128MB
main # [    0.574277] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
main # [    0.574755] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
main # [    0.575790] pinctrl core: initialized pinctrl subsystem
main # [    0.577041] PM: RTC time: 13:36:25, date: 2025-11-27
main # [    0.580717] NET: Registered PF_NETLINK/PF_ROUTE protocol family
main # [    0.582013] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
main # [    0.582752] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
main # [    0.583862] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
main # [    0.584752] audit: initializing netlink subsys (disabled)
main # [    0.585997] thermal_sys: Registered thermal governor 'bang_bang'
main # [    0.585999] thermal_sys: Registered thermal governor 'step_wise'
main # [    0.586739] audit: type=2000 audit(1764250586.339:1): state=initialized audit_enabled=0 res=1
main # [    0.588740] thermal_sys: Registered thermal governor 'user_space'
main # [    0.588775] cpuidle: using governor menu
main # [    0.591680] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
main # [    0.592965] PCI: Using configuration type 1 for base access
main # [    0.593735] PCI: Using configuration type 1 for extended access
main # [    0.594881] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
main # [    0.617779] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
main # [    0.618735] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
main # [    0.619735] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
main # [    0.620735] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
main # [    0.628299] ACPI: Added _OSI(Module Device)
main # [    0.628740] ACPI: Added _OSI(Processor Device)
main # [    0.630740] ACPI: Added _OSI(Processor Aggregator Device)
main # [    0.634748] ACPI: 1 ACPI AML tables successfully acquired and loaded
main # [    0.636886] ACPI: Interpreter enabled
main # [    0.637752] ACPI: PM: (supports S0 S3 S4 S5)
main # [    0.638738] ACPI: Using IOAPIC for interrupt routing
main # [    0.639771] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
main # [    0.640736] PCI: Using E820 reservations for host bridge windows
main # [    0.641870] ACPI: Enabled 2 GPEs in block 00 to 0F
main # [    0.645385] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
main # [    0.645741] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
main # [    0.646954] acpiphp: Slot [3] registered
main # [    0.647763] acpiphp: Slot [4] registered
main # [    0.648772] acpiphp: Slot [5] registered
main # [    0.649763] acpiphp: Slot [6] registered
main # [    0.650763] acpiphp: Slot [7] registered
main # [    0.651763] acpiphp: Slot [8] registered
main # [    0.652775] acpiphp: Slot [9] registered
main # [    0.653765] acpiphp: Slot [10] registered
main # [    0.654769] acpiphp: Slot [11] registered
main # [    0.655896] acpiphp: Slot [12] registered
main # [    0.656831] acpiphp: Slot [13] registered
main # [    0.657760] acpiphp: Slot [14] registered
main # [    0.658759] acpiphp: Slot [15] registered
main # [    0.659775] acpiphp: Slot [16] registered
main # [    0.660758] acpiphp: Slot [17] registered
main # [    0.661758] acpiphp: Slot [18] registered
main # [    0.662758] acpiphp: Slot [19] registered
main # [    0.663774] acpiphp: Slot [20] registered
main # [    0.664761] acpiphp: Slot [21] registered
main # [    0.665759] acpiphp: Slot [22] registered
main # [    0.666760] acpiphp: Slot [23] registered
main # [    0.667773] acpiphp: Slot [24] registered
main # [    0.668771] acpiphp: Slot [25] registered
main # [    0.669772] acpiphp: Slot [26] registered
main # [    0.670758] acpiphp: Slot [27] registered
main # [    0.671767] acpiphp: Slot [28] registered
main # [    0.672759] acpiphp: Slot [29] registered
main # [    0.673775] acpiphp: Slot [30] registered
main # [    0.674774] acpiphp: Slot [31] registered
main # [    0.675771] PCI host bridge to bus 0000:00
main # [    0.676741] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
main # [    0.677736] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
main # [    0.678736] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
main # [    0.679736] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
main # [    0.680735] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
main # [    0.681736] pci_bus 0000:00: root bus resource [bus 00-ff]
main # [    0.682986] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
main # [    0.684397] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
main # [    0.686583] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
main # [    0.691225] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
main # [    0.693244] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
main # [    0.693735] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
main # [    0.694735] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
main # [    0.695735] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
main # [    0.696991] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
main # [    0.700727] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
main # [    0.704530] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
main # [    0.706413] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
main # [    0.707747] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
main # [    0.709044] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
main # [    0.711325] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
main # [    0.714383] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
main # [    0.720475] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
main # [    0.721968] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
main # [    0.723824] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
main # [    0.725735] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
main # [    0.727735] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
main # [    0.732738] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
main # [    0.734736] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
main # [    0.737542] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
main # [    0.740399] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
main # [    0.741738] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
main # [    0.747264] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
main # [    0.750317] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
main # [    0.752736] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
main # [    0.754735] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
main # [    0.758800] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
main # [    0.763417] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
main # [    0.765735] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
main # [    0.767735] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
main # [    0.772237] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
main # [    0.775255] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
main # [    0.777735] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
main # [    0.779743] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
main # [    0.784282] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
main # [    0.787290] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
main # [    0.788734] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
main # [    0.790734] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
main # [    0.794735] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
main # [    0.798265] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
main # [    0.799735] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
main # [    0.801726] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
main # [    0.805735] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
main # [    0.808715] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
main # [    0.811277] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
main # [    0.813175] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
main # [    0.815735] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
main # [    0.818909] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
main # [    0.820735] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
main # [    0.823738] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
main # [    0.827735] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
main # [    0.832801] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
main # [    0.834734] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
main # [    0.836737] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
main # [    0.841293] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
main # [    0.844681] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
main # [    0.845896] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
main # [    0.846926] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
main # [    0.847894] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
main # [    0.848819] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
main # [    0.850503] iommu: Default domain type: Translated
main # [    0.851650] iommu: DMA domain TLB invalidation policy: lazy mode
main # [    0.852902] ACPI: bus type USB registered
main # [    0.853817] usbcore: registered new interface driver usbfs
main # [    0.854752] usbcore: registered new interface driver hub
main # [    0.855752] usbcore: registered new device driver usb
main # [    0.857556] NetLabel: Initializing
main # [    0.858490] NetLabel:  domain hash size = 128
main # [    0.859703] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
main # [    0.860775] NetLabel:  unlabeled traffic allowed by default
main # [    0.861742] PCI: Using ACPI for IRQ routing
main # [    0.863308] pci 0000:00:02.0: vgaarb: setting as boot VGA device
main # [    0.863730] pci 0000:00:02.0: vgaarb: bridge control possible
main # [    0.863730] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
main # [    0.863749] vgaarb: loaded
main # [    0.864735] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
main # [    0.865734] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
main # [    0.872849] clocksource: Switched to clocksource kvm-clock
main # [    0.875911] VFS: Disk quotas dquot_6.6.0
main # [    0.876977] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
main # [    0.878809] pnp: PnP ACPI init
main # [    0.880095] pnp: PnP ACPI: found 6 devices
main # [    0.887315] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
main # [    0.889550] clocksource: Switched to clocksource acpi_pm
main # [    0.890967] NET: Registered PF_INET protocol family
main # [    0.892481] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
main # [    0.912775] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
main # [    0.914886] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
main # [    0.916961] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
main # [    0.918973] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
main # [    0.920846] TCP: Hash tables configured (established 8192 bind 8192)
main # [    0.922548] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
main # [    0.924507] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
main # [    0.926263] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
main # [    0.928089] NET: Registered PF_UNIX/PF_LOCAL protocol family
main # [    0.929533] NET: Registered PF_XDP protocol family
main # [    0.930804] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
main # [    0.933165] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
main # [    0.935407] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
main # [    0.937769] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
main # [    0.940171] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
main # [    0.941974] pci 0000:00:01.0: PIIX3: Enabling Passive Release
main # [    0.943501] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
main # [    0.945893] ACPI: \_SB_.LNKD: Enabled at IRQ 11
main # [    0.948426] PCI: CLS 0 bytes, default 64
main # [    0.949738] Trying to unpack rootfs image as initramfs...
main # [    0.952144] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33e451ab1a6, max_idle_ns: 440795278720 ns
main # [    0.977382] Initialise system trusted keyrings
main # [    0.981285] workingset: timestamp_bits=40 max_order=18 bucket_order=0
main # [    1.007233] Key type asymmetric registered
main # [    1.010306] Asymmetric key parser 'x509' registered
main # [    1.013975] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
main # [    1.018200] io scheduler mq-deadline registered
main # [    1.019420] io scheduler kyber registered
main # [    1.023803] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
main # [    1.028235] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
main # [    1.034877] Linux agpgart interface v0.103
main # [    1.037195] ACPI: bus type drm_connector registered
main # [    1.041575] usbcore: registered new interface driver usbserial_generic
main # [    1.047487] usbserial: USB Serial support registered for generic
main # [    1.049018] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
main # [    1.053139] drop_monitor: Initializing network drop monitor service
main # [    1.057676] NET: Registered PF_INET6 protocol family
main # [    1.112226] Freeing initrd memory: 12300K
main # [    1.113802] Segment Routing with IPv6
main # [    1.114836] In-situ OAM (IOAM) with IPv6
main # [    1.116260] IPI shorthand broadcast: enabled
main # [    1.118693] sched_clock: Marking stable (918026327, 199989694)->(1265169912, -147153891)
main # [    1.120869] registered taskstats version 1
main # [    1.122279] Loading compiled-in X.509 certificates
main # [    1.125921] Demotion targets for Node 0: null
main # [    1.127180] Key type .fscrypt registered
main # [    1.128212] Key type fscrypt-provisioning registered
main # [    1.129603] PM:   Magic number: 1:22:636
main # [    1.131451] RAS: Correctable Errors collector initialized.
main # [    1.135870] clk: Disabling unused clocks
main # [    1.136958] PM: genpd: Disabling unused power domains
main # [    1.140201] Freeing unused decrypted memory: 2028K
main # [    1.142820] Freeing unused kernel image (initmem) memory: 3408K
main # [    1.144360] Write protecting the kernel read-only data: 30720k
main # [    1.146758] Freeing unused kernel image (rodata/data gap) memory: 1756K
main # [    1.190443] x86/mm: Checked W+X mappings: passed, no W+X pages found.
main # [    1.192057] Run /init as init process
main # [    1.225475] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
main # [    1.360799] ACPI: \_SB_.LNKC: Enabled at IRQ 10
main # [    1.368768] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
main # [    1.370972] uhci_hcd 0000:00:01.2: UHCI Host Controller
main # [    1.376849] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
main # [    1.380849] serio: i8042 KBD port at 0x60,0x64 irq 1
main # [    1.383689] ACPI: \_SB_.LNKA: Enabled at IRQ 10
main # [    1.386046] uhci_hcd 0000:00:01.2: detected 2 ports
main # [    1.388233] SCSI subsystem initialized
main # [    1.389239] serio: i8042 AUX port at 0x60,0x64 irq 12
main # [    1.390795] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
main # [    1.397117] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
main # [    1.399144] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
main # [    1.400957] usb usb1: Product: UHCI Host Controller
main # [    1.402348] usb usb1: Manufacturer: Linux 6.12.59 uhci_hcd
main # [    1.403975] usb usb1: SerialNumber: 0000:00:01.2
main # [    1.406549] ACPI: \_SB_.LNKB: Enabled at IRQ 11
main # [    1.439739] hub 1-0:1.0: USB hub found
main # [    1.440962] hub 1-0:1.0: 2 ports detected
main # [    1.464104] scsi host0: ata_piix
main # [    1.467318] scsi host1: ata_piix
main # [    1.470133] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
main # [    1.472064] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
main # [    1.631472] ata2: found unknown device (class 0)
main # [    1.633528] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
main # [    1.636627] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
main # [    1.663106] usb 1-1: new full-speed USB device number 2 using uhci_hcd
main # [    1.707337] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
main # [    1.714913] virtio_blk virtio5: 1/0/0 default/read/poll queues
main # [    1.738384] virtio_blk virtio5: [vda] 4194304 512-byte logical blocks (2.15 GB/2.00 GiB)
main # [    1.868266] netfs: FS-Cache loaded
main # [    1.871653] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
main # [    1.873324] cdrom: Uniform CD-ROM driver Revision: 3.20
main # [    1.883361] 9pnet: Installing 9P2000 support
main # [    1.885066] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
main # [    1.887312] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
main # [    1.889363] usb 1-1: Product: QEMU USB Tablet
main # [    1.890634] usb 1-1: Manufacturer: QEMU
main # [    1.891782] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
main # [    1.912770] hid: raw HID events driver (C) Jiri Kosina
main # [    1.926137] usbcore: registered new interface driver usbhid
main # [    1.927626] usbhid: USB HID core driver
main # [    1.931198] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
main # [    1.934036] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
main # [    2.261282] EXT4-fs (vda): mounted filesystem 121020fb-f817-46ef-a408-a7651d990f20 r/w with ordered data mode. Quota mode: none.
main # [    2.280187] 9p: Installing v9fs 9p2000 file system support
main # [    2.451016] EXT4-fs (vda): re-mounted 121020fb-f817-46ef-a408-a7651d990f20.
main # [    2.454189] booting system configuration /nix/store/gzsx5rfapwgkj912nd0qc0xis4p5cnkv-nixos-system-main-test
main # [    6.323830] systemd[1]: Inserted module 'autofs4'
main # [    6.355833] systemd[1]: systemd 258.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
main # [    6.363720] systemd[1]: Detected virtualization kvm.
main # [    6.365085] systemd[1]: Detected architecture x86-64.
main # [    6.366430] systemd[1]: Detected first boot.
main # [    6.369767] systemd[1]: Initializing machine ID from random generator.
main # [    6.413615] systemd[1]: Hostname set to <main>.
main # [    6.500475] systemd[1]: bpf-restrict-fs: LSM BPF program attached
main # [    6.638438] systemd[1]: Applying preset policy.
main # [    6.982308] systemd[1]: Populated /etc with preset unit settings.
main # [    7.307085] systemd[1]: Queued start job for default target Multi-User System.
main # [    7.328039] systemd[1]: Created slice Slice /system/getty.
main # [    7.329986] systemd[1]: Created slice Slice /system/modprobe.
main # [    7.331804] systemd[1]: Created slice User and Session Slice.
main # [    7.333612] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
main # [    7.335430] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
main # [    7.337318] systemd[1]: Expecting device /dev/hvc0...
main # [    7.338506] systemd[1]: Expecting device /dev/ttyS0...
main # [    7.339719] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
main # [    7.341225] systemd[1]: Reached target Local Encrypted Volumes.
main # [    7.342500] systemd[1]: Reached target Virtual Machines and Containers.
main # [    7.344090] systemd[1]: Reached target Path Units.
main # [    7.345225] systemd[1]: Reached target Remote File Systems.
main # [    7.346410] systemd[1]: Reached target Slice Units.
main # [    7.347497] systemd[1]: Reached target Swaps.
main # [    7.351349] systemd[1]: Listening on Process Core Dump Socket.
main # [    7.354285] systemd[1]: Listening on Credential Encryption/Decryption.
main # [    7.356059] systemd[1]: Listening on Journal Audit Socket.
main # [    7.357502] systemd[1]: Listening on Journal Socket (/dev/log).
main # [    7.359040] systemd[1]: Listening on Journal Sockets.
main # [    7.360437] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
main # [    7.362081] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
main # [    7.364522] systemd[1]: Listening on udev Control Socket.
main # [    7.365867] systemd[1]: Listening on udev Kernel Socket.
main # [    7.371061] systemd[1]: Mounting Huge Pages File System...
main # [    7.375011] systemd[1]: Mounting POSIX Message Queue File System...
main # [    7.379223] systemd[1]: Mounting Kernel Debug File System...
main # [    7.387974] systemd[1]: Mounting Kernel Trace File System...
main # [    7.400742] systemd[1]: Starting Create List of Static Device Nodes...
main # [    7.405772] systemd[1]: Load Kernel Module 9pnet_virtio was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!9pnet_virtio).
main # [    7.417867] systemd[1]: Starting Load Kernel Module configfs...
main # [    7.420707] systemd[1]: Load Kernel Module drm was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!drm).
main # [    7.428808] systemd[1]: Starting Load Kernel Module efi_pstore...
main # [    7.434154] systemd[1]: Starting Load Kernel Module fuse...
main # [    7.436679] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
main # [    7.441823] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
main # [    7.452107] systemd[1]: Starting Journal Service...
main # [    7.457409] systemd[1]: Starting Load Kernel Modules...
main # [    7.464761] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
main # [    7.473975] systemd[1]: Starting Remount Root and Kernel File Systems...
main # [    7.476918] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
main # [    7.486251] systemd[1]: Starting Coldplug All udev Devices...
main # [    7.493250] systemd[1]: Mounted Huge Pages File System.
main # [    7.496140] systemd[1]: Mounted POSIX Message Queue File System.
main # [    7.499121] systemd[1]: Mounted Kernel Debug File System.
main # [    7.501645] systemd[1]: Mounted Kernel Trace File System.
main # [    7.504814] systemd[1]: Finished Create List of Static Device Nodes.
main # [    7.514074] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
main # [    7.534285] systemd[1]: modprobe@configfs.service: Deactivated successfully.
main # [    7.538167] systemd[1]: Finished Load Kernel Module configfs.
main # [    7.541428] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
main # [    7.545973] systemd[1]: Finished Load Kernel Module efi_pstore.
main # [    7.551745] systemd[1]: Mounting Kernel Configuration File System...
main # [    7.572655] systemd[1]: Mounted Kernel Configuration File System.
main # [    7.600166] loop: module loaded
main # [    7.601045] EXT4-fs (vda): re-mounted 121020fb-f817-46ef-a408-a7651d990f20.
main # [    7.604493] fuse: init (API version 7.41)
main # [    7.614333] systemd[1]: Finished Load Kernel Modules.
main # [    7.615531] systemd-journald[396]: Collecting audit messages is enabled.
main # [    7.621297] systemd[1]: Starting Firewall...
main # [    7.626731] systemd[1]: Starting Apply Kernel Variables...
main # [    7.630244] systemd[1]: modprobe@fuse.service: Deactivated successfully.
main # [    7.635218] systemd[1]: Finished Load Kernel Module fuse.
main # [    7.640078] systemd[1]: Finished Remount Root and Kernel File Systems.
main # [    7.646220] systemd[1]: Mounting FUSE Control File System...
main # [    7.648992] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
main # [    7.662747] systemd[1]: Starting Load/Save OS Random Seed...
main # [    7.667657] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
main # [    7.679801] systemd[1]: Mounted FUSE Control File System.
main # [    7.732203] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
main # [    7.739580] systemd[1]: Starting Create Static Device Nodes in /dev...
main # [    7.769341] systemd[1]: Finished Apply Kernel Variables.
main # [    7.778023] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
main # [    7.789549] systemd[1]: Finished Load/Save OS Random Seed.
main # [    7.793626] systemd[1]: Reached target First Boot Complete.
main # [    7.861439] systemd[1]: Finished Create Static Device Nodes in /dev.
main # [    7.863422] systemd[1]: Reached target Preparation for Local File Systems.
main # [    7.868858] systemd[1]: Starting Rule-based Manager for Device Events and Files...
main # [    7.982053] systemd[1]: Started Journal Service.
main # [    7.786340] systemd-modules-load[397]: Inserted module 'loop'
main # [    7.790848] systemd-oomd[398]: 5:185mNo swap; memory pressure usage will be degraded
main # [    7.798587] systemd-udevd[424]: Using default interface naming scheme 'v258'.
main # [    7.803648] systemd[1]: Starting Flush Journal to Persistent Storage...
main # [    8.056964] systemd-journald[396]: Received client request to flush runtime journal.
main # [    8.018336] systemd[1]: Finished Coldplug All udev Devices.
main # [    8.024265] systemd[1]: Started Rule-based Manager for Device Events and Files.
main # [    8.027144] systemd[1]: Finished Flush Journal to Persistent Storage.
main # [    8.200278] systemd[1]: Found device /dev/hvc0.
main # [    8.262771] systemd[1]: Found device /dev/ttyS0.
main # [    8.276967] (udev-worker)[493]: 5:185meth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
main # [    8.282686] (udev-worker)[493]: Network interface NamePolicy= disabled on kernel command line.
main # [    8.291581] (udev-worker)[494]: Network interface NamePolicy= disabled on kernel command line.
main # [    8.299100] systemd[1]: Mounting /run/wrappers...
main # [    8.332932] systemd[1]: Mounted /run/wrappers.
main # [    8.336385] systemd[1]: Reached target Local File Systems.
main # [    8.339402] systemd[1]: Listening on Boot Entries Service Socket.
main # [    8.343828] systemd[1]: Starting Create SUID/SGID Wrappers...
main # [    8.348393] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
main # [    8.351954] systemd[1]: Starting Save Transient machine-id to Disk...
main # [    9.012834] rtc_cmos 00:05: RTC can wake from S4
main # [    9.020430] rtc_cmos 00:05: registered as rtc0
main # [    8.826645] systemd[1]: Starting Create System Files and Directories...
main # [    9.055416] rtc_cmos 00:05: setting system clock to 2025-11-27T13:36:34 UTC (1764250594)
main # [    9.059127] systemd-journald[396]: Time jumped backwards, rotating.
main # [    9.061775] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
main # [    9.076036] Floppy drive(s): fd0 is 2.88M AMI BIOS
main # [    9.088131] mousedev: PS/2 mouse device common for all mice
main # [    9.103538] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
main # [    9.117409] ACPI: button: Power Button [PWRF]
main # [    9.136552] FDC 0 is a S82078B
main # [    9.140430] parport_pc 00:03: reported by Plug and Play ACPI
main # [    9.183715] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
main # [    9.020549] systemd[1]: Finished Create System Files and Directories.
main # [    9.027601] systemd[1]: Starting Rebuild Journal Catalog...
main # [    9.035466] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
main # [    9.038884] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
main # [    9.042498] systemd[1]: Found device Virtio network device.
main # [    9.052262] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
main # [    9.057255] systemd[1]: Finished Save Transient machine-id to Disk.
main # [    9.097361] systemd[1]: Finished Rebuild Journal Catalog.
main # [    9.100885] systemd[1]: Starting Update is Completed...
main # [    9.124093] systemd[1]: Finished Firewall.
main # [    9.148545] systemd[1]: Finished Update is Completed.
main # [    9.411729] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
main # [    9.436202] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
main # [    9.441021] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
main # [    9.470181] cryptd: max_cpu_qlen set to 1000
main # [    9.476997] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
main # [    9.512566] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
main # [    9.512933] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
main # [    9.516484] Console: switching to colour dummy device 80x25
main # [    9.542260] [drm] Found bochs VGA, ID 0xb0c5.
main # [    9.542967] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
main # [    9.557490] AES CTR mode by8 optimization enabled
main # [    9.369616] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
main # [    9.372567] systemd[1]: Finished Create SUID/SGID Wrappers.
main # [    9.375325] systemd[1]: Reached target System Initialization.
main # [    9.378642] systemd[1]: Started Discard unused filesystem blocks once a week.
main # [    9.380788] systemd[1]: Started Daily Cleanup of Temporary Directories.
main # [    9.383352] systemd[1]: Reached target Timer Units.
main # [    9.384902] systemd[1]: Listening on D-Bus System Message Bus Socket.
main # [    9.388221] systemd[1]: Listening on Nix Daemon Socket.
main # [    9.391519] systemd[1]: Listening on Hostname Service Socket.
main # [    9.393721] systemd[1]: Reached target Socket Units.
main # [    9.397195] systemd[1]: Reached target Basic System.
main # [    9.400487] systemd[1]: Started backdoor.service.
main # [    9.404533] systemd[1]: Starting Import lastlog data into lastlog2 database...
main # [    9.409530] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
main # [    9.414190] systemd[1]: Started Reset console on configuration changes.
main # [    9.420981] systemd[1]: Starting resolvconf update...
main # [    9.422489] systemd[1]: Starting D-Bus System Message Bus...
main # [    9.635233] [drm] Found EDID data blob.
main # [    9.678515] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
main # connecting to host...
main # [    9.516649] systemd[1]: Finished Import lastlog data into lastlog2 database.
main # [    9.525731] systemd[1]: Started Name Service Cache Daemon (nsncd).
main # [    9.528724] systemd[1]: Reached target Host and Network Name Lookups.
main # [    9.530472] systemd[1]: Reached target User and Group Name Lookups.
main # [    9.535276] systemd[1]: Starting User Login Management...
main # [    9.537686] nsncd[641]: Nov 27 13:36:35.180 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
main: Guest shell says: b'Spawning backdoor root shell...\n'
main: connected to guest root shell
main: (connecting took 11.02 seconds)
main: (finished: waiting for the VM to finish booting, in 11.25 seconds)
main # [    9.588915] dbus-daemon[644]: dbus[644]: Unknown username "systemd-timesync" in message bus configuration file
main # [    9.593970] systemd[1]: Starting Virtual Console Setup...
main # [    9.639280] systemd[1]: Started D-Bus System Message Bus.
main # [    9.775887] systemd[1]: Stopped target Host and Network Name Lookups.
main # [    9.777487] systemd[1]: Stopping Host and Network Name Lookups...
main # [    9.778813] systemd[1]: Stopped target User and Group Name Lookups.
main # [    9.780246] systemd[1]: Stopping User and Group Name Lookups...
main # [    9.781518] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
main # [    9.787556] systemd[1]: nscd.service: Deactivated successfully.
main # [    9.788917] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
main # [    9.795607] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
main # [    9.914628] fbcon: bochs-drmdrmfb (fb0) is primary device
main # [   10.112954] ppdev: user-space parallel port driver
main # [   10.254237] Console: switching to colour frame buffer device 160x50
main # [   10.268962] 8021q: 802.1Q VLAN Support v1.8
main # [   10.378099] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
main # [    9.858230] systemd[1]: Finished resolvconf update.
main # [   10.191411] dhcpcd[728]: dhcpcd-10.2.4 starting
main # [   10.195340] systemd[1]: Reached target Preparation for Network.
main # [   10.204695] dhcpcd[733]: dev: loaded udev
main # [   10.220210] systemd[1]: Starting DHCP Client...
main # [   10.221601] systemd[1]: Starting Address configuration of eth1...
main # [   10.243478] systemd-logind[666]: New seat seat0.
main # [   10.273536] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
main # [   10.277684] systemd[1]: Stopped Virtual Console Setup.
main # [   10.378939] systemd-logind[666]: Watching system buttons on /dev/input/event2 (Power Button)
main # [   10.383943] systemd[1]: Starting Virtual Console Setup...
main # [   10.388450] systemd[1]: Started User Login Management.
main # [   10.389637] systemd-logind[666]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
main # [   10.395918] systemd-logind[666]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
main # [   10.401179] systemd[1]: Starting linger-users.service...
main # [   10.417843] nsncd[709]: Nov 27 13:36:36.058 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
main # [   10.632564] 8021q: adding VLAN 0 to HW filter on device eth1
main # [   10.442167] systemd[1]: Started Name Service Cache Daemon (nsncd).
main # [   10.446540] systemd[1]: Reached target Host and Network Name Lookups.
main # [   10.448575] systemd[1]: Reached target User and Group Name Lookups.
main # [   10.465605] network-addresses-eth1-start[725]: adding address 192.168.1.1/24... done
main # [   10.488779] network-addresses-eth1-start[725]: adding address 2001:db8:1::1/64... done
main # [   10.492248] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
main # [   10.493748] systemd[1]: Stopped Virtual Console Setup.
main # [   10.515293] systemd[1]: linger-users.service: Deactivated successfully.
main # [   10.522118] systemd[1]: Finished linger-users.service.
main # [   10.531388] systemd[1]: Finished Address configuration of eth1.
main # [   10.540775] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
main # [   10.546964] systemd[1]: Starting Networking Setup...
main # [   10.554588] systemd[1]: Starting Virtual Console Setup...
main # [   10.834877] cfg80211: Loading compiled-in X.509 certificates for regulatory database
main # [   10.858783] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
main # [   10.859786] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
main # [   10.867916] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
main # [   10.870207] cfg80211: failed to load regulatory.db
main # [   10.793238] systemd[1]: Finished Networking Setup.
main # [   10.795362] systemd[1]: Reached target Network.
main # [   10.801139] systemd[1]: Starting Permit User Sessions...
main # [   10.851135] systemd[1]: Finished Permit User Sessions.
main # [   10.856790] systemd[1]: Started Getty on tty1.
main # [   10.858954] systemd[1]: Reached target Login Prompts.
main # [   11.061942] 8021q: adding VLAN 0 to HW filter on device eth0
main # [   10.866253] dhcpcd[733]: eth0: waiting for carrier
main # [   10.869145] dhcpcd[733]: libudev: received NULL device
main # [   10.871118] dhcpcd[733]: libudev: received NULL device
main # [   11.096329] kvm_amd: TSC scaling supported
main # [   11.097087] kvm_amd: Nested Virtualization enabled
main # [   11.097779] kvm_amd: Nested Paging enabled
main # [   11.098402] kvm_amd: LBR virtualization supported
main # [   11.103207] kvm_amd: Virtual VMLOAD VMSAVE supported
main # [   11.104022] kvm_amd: Virtual GIF supported
main # [   11.159429] EDAC MC: Ver: 3.0.0
main # [   11.004241] systemd[1]: Finished Virtual Console Setup.
main # [   11.503654] dhcpcd[733]: eth0: carrier acquired
main # [   11.513385] dhcpcd[733]: DUID 00:01:00:01:30:bb:10:65:52:54:00:12:34:56
main # [   11.515133] dhcpcd[733]: eth0: IAID 00:12:34:56
main # [   11.516733] dhcpcd[733]: eth0: adding address fe80::5054:ff:fe12:3456
main # [   11.734342] dhcpcd[733]: eth0: soliciting a DHCP lease
main # [   11.949306] NET: Registered PF_PACKET protocol family
main # [   11.756629] dhcpcd[733]: eth0: offered 10.0.2.15 from 10.0.2.2
main # [   11.761278] dhcpcd[733]: eth0: probing address 10.0.2.15/24
main # [   13.622312] dhcpcd[733]: eth0: soliciting an IPv6 router
main # [   13.623870] dhcpcd[733]: eth0: Router Advertisement from fe80::2
main # [   13.625374] dhcpcd[733]: eth0: adding address fec0::5054:ff:fe12:3456/64
main # [   13.626962] dhcpcd[733]: eth0: adding route to fec0::/64
main # [   13.628359] dhcpcd[733]: eth0: adding default route via fe80::2
main # [   17.275241] dhcpcd[733]: eth0: leased 10.0.2.15 for 86400 seconds
main # [   17.276830] dhcpcd[733]: eth0: adding route to 10.0.2.0/24
main # [   17.278379] dhcpcd[733]: eth0: adding default route via 10.0.2.2
main # [   17.397390] systemd[1]: Started DHCP Client.
main # [   17.401506] systemd[1]: Reached target Multi-User System.
main # [   17.403238] systemd[1]: Startup finished in 6.090s (kernel) + 11.310s (userspace) = 17.401s.
main: (finished: must succeed: cp --recursive /etc/nixpkgsDirectory/ 'nixpkgs directory', in 116.80 seconds)
main: must succeed: cd /etc/nixpkgsDirectory/doc && nix-shell --run 'redirects --help'
main: (finished: must succeed: cd /etc/nixpkgsDirectory/doc && nix-shell --run 'redirects --help', in 5.91 seconds)
main: must succeed: cd 'nixpkgs directory/doc' && nix-shell --run 'redirects --help'
main # these 4 derivations will be built:
main #   /nix/store/c8gy34ildj8m67b91v55b85v7jl5bn1a-build-and-link.drv
main #   /nix/store/lnz29ws0bqbs3ch7z5jvg69j2qckg03i-redirects.drv
main #   /nix/store/lwa4ljl5izsyn51lgphaccws9w8bpb6w-watcher.drv
main #   /nix/store/pshny281k1achhcxc3y57di0mr169766-devmode.drv
main # building '/nix/store/lnz29ws0bqbs3ch7z5jvg69j2qckg03i-redirects.drv'...
main # building '/nix/store/c8gy34ildj8m67b91v55b85v7jl5bn1a-build-and-link.drv'...
main # building '/nix/store/lwa4ljl5izsyn51lgphaccws9w8bpb6w-watcher.drv'...
main # building '/nix/store/pshny281k1achhcxc3y57di0mr169766-devmode.drv'...
main # usage: redirects [-h] -f FILE
main #                  {add-content,move-content,rename-identifier,remove-and-redirect} ...
main # redirects: error: argument command: invalid choice: 'directory/doc/redirects.json' (choose from add-content, move-content, rename-identifier, remove-and-redirect)
main: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 10, in <module>
!!!     run_redirects_from("nixpkgs directory/doc")
!!!   File "<string>", line 5, in run_redirects_from
!!!     main.succeed(f"cd {shlex.quote(path)} && nix-shell --run 'redirects --help'")
!!! 
!!! RequestedAssertionFailed: command `cd 'nixpkgs directory/doc' && nix-shell --run 'redirects --help'` failed (exit code 2)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.13 seconds)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.812554.6faeb062ee4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/d6891wvkwmzjg2paph543qnz7ly6bi98-nixos-25.05/nixos`

### Notify maintainers

I checked the package that provides the `redirects` command, the shell where that package is defined and the package where that shell is defined. Unfortunately, none of them have a `meta.maintainers` value.

Click here to show or hide details.
I checked those three packages by doing the following:

1. Create a file named `relevant-maintainers.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "a676e1a423bbe9154e0fcf8831ad01521b78b143";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1v2cs4qy9qgadx1iji0c68fvwhf72d17cwmcqc74n6qrnw5f6rh8";
      };

      lib = import "${nixpkgsDirectory}/lib";
      doc = import "${nixpkgsDirectory}/doc" { };
      docShell = import "${nixpkgsDirectory}/doc/shell.nix";
      packageForRedirectsCommand = lib.lists.elemAt docShell.nativeBuildInputs 1;

      errorMessage = "If those two aren’t the same, then this code is based on an incorrect assumption.";
    in
    assert lib.asserts.assertMsg (docShell == doc.shell) errorMessage;
    assert lib.asserts.assertMsg (packageForRedirectsCommand.name == "redirects") errorMessage;
    packageForRedirectsCommand.meta.maintainers ++ docShell.meta.maintainers ++ doc.meta.maintainers
    ```
2. Evaluate that file by running the following command:

    ```bash
    nix-instantiate --eval <path to relevant-maintainers.nix>
    ```
When I run that last command, it shows me an empty list:

<pre><samp>[ ]
</samp></pre>

That being said, the package that provides the `redirects` command is defined on [this line](https://github.com/NixOS/nixpkgs/blob/a676e1a423bbe9154e0fcf8831ad01521b78b143/doc/doc-support/package.nix#L160). It looks like the commit that introduced that line was authored by @GetPsyched and @fricklerhandwerk.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465609
