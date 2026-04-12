From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.{openssh,nfs4,samba} failing: "Network is unreachable"
Date: Sun, 12 Apr 2026 13:02:07 +0000
Message-ID: <509254.c4231556557@nixpkgs.nixlore.dev>
In-Reply-To: <509254@nixpkgs.nixlore.dev>
References: <509254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509254#issuecomment-4231556557
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal test:
```nix
{ pkgs, ... }:
{
  name = "simple";
  nodes = {

    server =
      { ... }:
      {
      };

    client =
      { ... }:
      {
      };

  };

  testScript = ''
    start_all()

    server.wait_for_unit("network.target", timeout=60)
    server.succeed("systemctl start network-online.target")
    server.wait_for_unit("network-online.target")
    client.succeed("systemctl start network-online.target")
    client.wait_for_unit("network-online.target")

    print(client.succeed("ip a"))
    print(client.succeed("ip route"))
    print(client.succeed("ip -6 route"))
    print(client.succeed("cat /etc/hosts"))
    print(client.succeed("getent ahosts server"))
    print(client.succeed("ping -c 1 server"))
  '';
}
```
Truncated output:
```
client: (finished: must succeed: ip a, in 0.02 seconds)
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
    altname enp0s3
    altname ens3
    altname enx525400123456
    inet 10.0.2.15/24 brd 10.0.2.255 scope global dynamic noprefixroute eth0
       valid_lft 86400sec preferred_lft 75600sec
    inet6 fec0::2566:9b5a:7696:53bb/64 scope site temporary dynamic
       valid_lft 86396sec preferred_lft 14396sec
    inet6 fec0::5054:ff:fe12:3456/64 scope site dynamic mngtmpaddr noprefixroute
       valid_lft 86396sec preferred_lft 14396sec
    inet6 fe80::5054:ff:fe12:3456/64 scope link
       valid_lft forever preferred_lft forever
3: eth1: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff

client: must succeed: ip route
client: (finished: must succeed: ip route, in 0.02 seconds)
default via 10.0.2.2 dev eth0 proto dhcp src 10.0.2.15 metric 1002
10.0.2.0/24 dev eth0 proto dhcp scope link src 10.0.2.15 metric 1002

client: must succeed: ip -6 route
client: (finished: must succeed: ip -6 route, in 0.01 seconds)
fe80::/64 dev eth0 proto kernel metric 256 pref medium
fec0::/64 dev eth0 proto ra metric 1002 expires 86395sec pref medium
default via fe80::2 dev eth0 proto ra metric 1002 expires 1795sec pref medium

client: must succeed: cat /etc/hosts
client: (finished: must succeed: cat /etc/hosts, in 0.02 seconds)
127.0.0.1 localhost
::1 localhost
127.0.0.2 client
192.168.1.1 client
2001:db8:1::1 client
192.168.1.2 server
2001:db8:1::2 server

client: must succeed: getent ahosts server
client: (finished: must succeed: getent ahosts server, in 0.02 seconds)
192.168.1.2     STREAM server
192.168.1.2     DGRAM
192.168.1.2     RAW
2001:db8:1::2   STREAM
2001:db8:1::2   DGRAM
2001:db8:1::2   RAW

client: must succeed: ping -c 1 server
client: output: PING server (192.168.1.2) 56(84) bytes of data.
From _gateway (10.0.2.2) icmp_seq=1 Destination Net Unreachable
```
Full output
$ nix-build -A nixosTests.openssh
these 2 derivations will be built:
  /nix/store/2s97clw3hnkcswlfrnibcvcx6nv149ql-nixos-test-driver-simple.drv
  /nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv
building '/nix/store/2s97clw3hnkcswlfrnibcvcx6nv149ql-nixos-test-driver-simple.drv'...
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
Success: no issues found in 1 source file
additionally exposed symbols:
    ,
    ,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug
Linting test script (enable/disable: config.skipLint)
See https://nixos.org/manual/nixos/stable/#test-opt-skipLint
building '/nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv' on 'ssh://tomfitzhenry@build-box.nix-community.org'...
copying 1 paths...
copying path '/nix/store/bnl1kjfn83ixxqdwb34x2k9l1zvbldwk-nixos-test-driver-simple' to 'ssh://tomfitzhenry@build-box.nix-community.org'...
Machine state will be reset. To keep it, pass --keep-machine-state
start all VLans
start vlan
creating tap interface vde-tap1
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
vde_plug2tap: Failed to open /dev/net/tun No such file or directory
run the VM test script
additionally exposed symbols:
    client, server,
    vlan1,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug
start all VMs
client: starting vm
server: starting vm
mke2fs 1.47.3 (8-Jul-2025)
mke2fs 1.47.3 (8-Jul-2025)
server # Disk image does not exist, creating the virtualisation disk image...
server # Formatting '/build/vm-state-server/tmp.lO0GZNL1ST', fmt=raw size=1073741824
server # Discarding device blocks: done
server # Creating filesystem with 262144 4k blocks and 65536 inodes
server # Filesystem UUID: d5d77a68-8e04-41fc-a1a1-ee78283bfc9e
server # Superblock backups stored on blocks:
server #        32768, 98304, 163840, 229376
server #
server # Allocating group tables: done
server # Writing inode tables: done
server # Creating journal (8192 blocks): done
server # Writing superblocks and filesystem accounting information: done
server: QEMU running (pid 13)
server #
server # Virtualisation disk image created.
client # Disk image does not exist, creating the virtualisation disk image...
client # Formatting '/build/vm-state-client/tmp.b2kvFvdfdr', fmt=raw size=1073741824
client # Discarding device blocks: done
client # Creating filesystem with 262144 4k blocks and 65536 inodes
client # Filesystem UUID: 6970d4e1-e789-4b1c-b557-08fa0308bd49
client # Superblock backups stored on blocks:
client #        32768, 98304, 163840, 229376
client #
client # Allocating group tables: done
client # Writing inode tables: done
client # Creating journal (8192 blocks): done
client: QEMU running (pid 12)
client # Writing superblocks and filesystem accounting information: done
client #
client # Virtualisation disk image created.
(finished: start all VMs, in 0.12 seconds)
server: waiting for unit network.target
server: waiting for the VM to finish booting
client # cSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
server # cSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
client #
client #
server #
server #
client # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1920+3EF31920 CA00
server # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1920+3EF31920 CA00
client # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
client #
client #
client #
client #
server # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
server #
server #
server #
server #
client # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1920 3EF31920 CB00
server # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1920 3EF31920 CB00
client # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
client #
client #
server # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
server #
server #
client # Booting from ROM...
server # Booting from ROM...
client # Probing EDD (edd=off to disable)... ok
client # c[    0.000000] Linux version 6.18.22 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Sat Apr 11 12:26:52 UTC 2026
server # Probing EDD (edd=off to disable)... oc[    0.000000] Linux version 6.18.22 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Sat Apr 11 12:26:52 UTC 2026
client # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/p1diw9cjif7854svvjg7syi6fsb18za6-nixos-system-client-test/init regInfo=/nix/store/xlhbcr2gc1mg5w2pc8kvwg7zramg8c60-closure-info/registration console=ttyS0,115200n8 console=tty0
client # [    0.000000] x86 CPU feature dependency check failure: CPU0 has '18*32+31' enabled but '18*32+26' disabled. Kernel might be fine, but no guarantees.
client # [    0.000000] BIOS-provided physical RAM map:
client # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
server # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/75ihfiiy0cf32qyk1a5b1ix637a29j9w-nixos-system-server-test/init regInfo=/nix/store/5l34yjfvaj76hw5lzwiq5zfgwrvpg86r-closure-info/registration console=ttyS0,115200n8 console=tty0
client # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
server # [    0.000000] x86 CPU feature dependency check failure: CPU0 has '18*32+31' enabled but '18*32+26' disabled. Kernel might be fine, but no guarantees.
client # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
server # [    0.000000] BIOS-provided physical RAM map:
client # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client # [    0.000000] NX (Execute Disable) protection: active
server # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
client # [    0.000000] APIC: Static calls initialized
client # [    0.000000] SMBIOS 2.8 present.
server # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
client # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
server # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
client # [    0.000000] DMI: Memory slots populated: 1/1
client # [    0.000000] Hypervisor detected: KVM
server # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
client # [    0.000000] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
server # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
client # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
server # [    0.000000] NX (Execute Disable) protection: active
server # [    0.000000] APIC: Static calls initialized
client # [    0.000000] kvm-clock: using sched offset of 354281597 cycles
server # [    0.000000] SMBIOS 2.8 present.
client # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
server # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
client # [    0.000005] tsc: Detected 3099.998 MHz processor
server # [    0.000000] DMI: Memory slots populated: 1/1
client # [    0.000805] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
server # [    0.000000] Hypervisor detected: KVM
server # [    0.000000] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client # [    0.000832] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
server # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
client # [    0.000835] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
server # [    0.000000] kvm-clock: using sched offset of 361049992 cycles
client # [    0.002898] found SMP MP-table at [mem 0x000f5470-0x000f547f]
client # [    0.002911] Using GB pages for direct mapping
client # [    0.003036] RAMDISK: [mem 0x3e5f2000-0x3ffcffff]
server # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
server # [    0.000006] tsc: Detected 3099.998 MHz processor
client # [    0.003041] ACPI: Early table checksum verification disabled
server # [    0.000811] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client # [    0.003044] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
server # [    0.000839] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
client # [    0.003047] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003051] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.000841] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
server # [    0.002911] found SMP MP-table at [mem 0x000f5470-0x000f547f]
server # [    0.002926] Using GB pages for direct mapping
client # [    0.003055] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003025] RAMDISK: [mem 0x3e5ed000-0x3ffcffff]
client # [    0.003057] ACPI: FACS 0x000000003FFE0000 000040
server # [    0.003030] ACPI: Early table checksum verification disabled
client # [    0.003059] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003034] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
server # [    0.003042] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003061] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003047] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003062] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003050] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003064] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
server # [    0.003053] ACPI: FACS 0x000000003FFE0000 000040
client # [    0.003065] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
server # [    0.003054] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003066] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client # [    0.003066] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
server # [    0.003056] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003067] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
server # [    0.003058] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.003067] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
server # [    0.003060] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
client # [    0.003441] No NUMA configuration found
server # [    0.003061] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
client # [    0.003442] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
server # [    0.003061] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client # [    0.003445] NODE_DATA(0) allocated [mem 0x3ffd5780-0x3ffdacff]
client # [    0.003465] Zone ranges:
server # [    0.003062] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
client # [    0.003466]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client # [    0.003467]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
server # [    0.003062] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
server # [    0.003063] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
server # [    0.003461] No NUMA configuration found
client # [    0.003468]   Normal   empty
client # [    0.003469]   Device   empty
client # [    0.003469] Movable zone start for each node
client # [    0.003470] Early memory node ranges
server # [    0.003463] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
client # [    0.003470]   node   0: [mem 0x0000000000001000-0x000000000009efff]
server # [    0.003465] NODE_DATA(0) allocated [mem 0x3ffd5780-0x3ffdacff]
client # [    0.003471]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
server # [    0.003485] Zone ranges:
server # [    0.003486]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client # [    0.003472] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
server # [    0.003487]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
client # [    0.003626] On node 0, zone DMA: 1 pages in unavailable ranges
server # [    0.003488]   Normal   empty
server # [    0.003489]   Device   empty
client # [    0.003640] On node 0, zone DMA: 97 pages in unavailable ranges
server # [    0.003489] Movable zone start for each node
client # [    0.005355] On node 0, zone DMA32: 37 pages in unavailable ranges
server # [    0.003490] Early memory node ranges
client # [    0.006162] ACPI: PM-Timer IO Port: 0x608
server # [    0.003490]   node   0: [mem 0x0000000000001000-0x000000000009efff]
client # [    0.006174] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
server # [    0.003491]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
client # [    0.006199] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
server # [    0.003492] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
client # [    0.006201] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
server # [    0.003648] On node 0, zone DMA: 1 pages in unavailable ranges
client # [    0.006203] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
server # [    0.003662] On node 0, zone DMA: 97 pages in unavailable ranges
client # [    0.006204] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
server # [    0.005452] On node 0, zone DMA32: 37 pages in unavailable ranges
server # [    0.006297] ACPI: PM-Timer IO Port: 0x608
client # [    0.006204] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
server # [    0.006309] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
client # [    0.006205] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client # [    0.006208] ACPI: Using ACPI (MADT) for SMP configuration information
server # [    0.006337] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
client # [    0.006209] ACPI: HPET id: 0x8086a201 base: 0xfed00000
server # [    0.006339] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
client # [    0.006213] TSC deadline timer available
client # [    0.006217] CPU topo: Max. logical packages:   1
server # [    0.006340] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
client # [    0.006217] CPU topo: Max. logical dies:       1
server # [    0.006341] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
client # [    0.006218] CPU topo: Max. dies per package:   1
client # [    0.006222] CPU topo: Max. threads per core:   1
server # [    0.006342] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
client # [    0.006223] CPU topo: Num. cores per package:     1
server # [    0.006343] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client # [    0.006223] CPU topo: Num. threads per package:   1
server # [    0.006345] ACPI: Using ACPI (MADT) for SMP configuration information
client # [    0.006223] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
server # [    0.006346] ACPI: HPET id: 0x8086a201 base: 0xfed00000
server # [    0.006350] TSC deadline timer available
client # [    0.006239] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
server # [    0.006354] CPU topo: Max. logical packages:   1
client # [    0.006260] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
server # [    0.006354] CPU topo: Max. logical dies:       1
server # [    0.006355] CPU topo: Max. dies per package:   1
client # [    0.006261] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
server # [    0.006358] CPU topo: Max. threads per core:   1
client # [    0.006263] [mem 0x40000000-0xfeffbfff] available for PCI devices
server # [    0.006359] CPU topo: Num. cores per package:     1
client # [    0.006264] Booting paravirtualized kernel on KVM
server # [    0.006359] CPU topo: Num. threads per package:   1
server # [    0.006360] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
client # [    0.006267] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
server # [    0.006376] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
client # [    0.010872] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
server # [    0.006397] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
client # [    0.011175] percpu: Embedded 98 pages/cpu s278528 r8192 d114688 u2097152
client # [    0.011210] kvm-guest: PV spinlocks disabled, single CPU
server # [    0.006398] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
server # [    0.006400] [mem 0x40000000-0xfeffbfff] available for PCI devices
server # [    0.006401] Booting paravirtualized kernel on KVM
server # [    0.006403] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
server # [    0.010961] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
client # [    0.011212] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/p1diw9cjif7854svvjg7syi6fsb18za6-nixos-system-client-test/init regInfo=/nix/store/xlhbcr2gc1mg5w2pc8kvwg7zramg8c60-closure-info/registration console=ttyS0,115200n8 console=tty0
server # [    0.011266] percpu: Embedded 98 pages/cpu s278528 r8192 d114688 u2097152
server # [    0.011302] kvm-guest: PV spinlocks disabled, single CPU
client # [    0.011311] Unknown kernel command line parameters "regInfo=/nix/store/xlhbcr2gc1mg5w2pc8kvwg7zramg8c60-closure-info/registration", will be passed to user space.
client # [    0.011328] random: crng init done
client # [    0.011329] printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes
client # [    0.011406] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client # [    0.011448] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
client # [    0.011474] Fallback order for Node 0: 0
server # [    0.011304] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm root=fstab loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/75ihfiiy0cf32qyk1a5b1ix637a29j9w-nixos-system-server-test/init regInfo=/nix/store/5l34yjfvaj76hw5lzwiq5zfgwrvpg86r-closure-info/registration console=ttyS0,115200n8 console=tty0
client # [    0.011476] Built 1 zonelists, mobility grouping on.  Total pages: 262009
client # [    0.011476] Policy zone: DMA32
server # [    0.011404] Unknown kernel command line parameters "regInfo=/nix/store/5l34yjfvaj76hw5lzwiq5zfgwrvpg86r-closure-info/registration", will be passed to user space.
client # [    0.011723] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
server # [    0.011423] random: crng init done
client # [    0.014410] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
server # [    0.011424] printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes
client # [    0.014651] allocated 2097152 bytes of page_ext
client # [    0.022361] ftrace: allocating 48437 entries in 192 pages
server # [    0.011503] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client # [    0.022365] ftrace: allocated 192 pages with 2 groups
client # [    0.022821] Dynamic Preempt: lazy
server # [    0.011548] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
server # [    0.011575] Fallback order for Node 0: 0
client # [    0.023021] rcu: Preemptible hierarchical RCU implementation.
client # [    0.023022] rcu:    RCU event tracing is enabled.
server # [    0.011577] Built 1 zonelists, mobility grouping on.  Total pages: 262009
server # [    0.011578] Policy zone: DMA32
client # [    0.023022] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
client # [    0.023024]         Trampoline variant of Tasks RCU enabled.
server # [    0.011827] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
client # [    0.023024]         Rude variant of Tasks RCU enabled.
server # [    0.014565] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
client # [    0.023024]         Tracing variant of Tasks RCU enabled.
server # [    0.014810] allocated 2097152 bytes of page_ext
client # [    0.023025] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
server # [    0.021693] ftrace: allocating 48437 entries in 192 pages
client # [    0.023026] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
server # [    0.021695] ftrace: allocated 192 pages with 2 groups
server # [    0.022133] Dynamic Preempt: lazy
client # [    0.023036] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.022308] rcu: Preemptible hierarchical RCU implementation.
server # [    0.022308] rcu:    RCU event tracing is enabled.
client # [    0.023038] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.022309] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
client # [    0.023039] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.022310]         Trampoline variant of Tasks RCU enabled.
client # [    0.027374] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
server # [    0.022310]         Rude variant of Tasks RCU enabled.
client # [    0.027571] rcu: srcu_init: Setting srcu_struct sizes based on contention.
server # [    0.022310]         Tracing variant of Tasks RCU enabled.
server # [    0.022311] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
client # [    0.027659] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
client # [    0.033620] Console: colour VGA+ 80x25
server # [    0.022312] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
client # [    0.033624] printk: legacy console [tty0] enabled
client # [    0.070804] printk: legacy console [ttyS0] enabled
server # [    0.022320] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
client # [    0.222554] ACPI: Core revision 20250807
server # [    0.022321] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
client # [    0.223713] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
server # [    0.022322] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.026543] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
client # [    0.225924] APIC: Switch to symmetric I/O mode setup
client # [    0.227375] x2apic enabled
server # [    0.026737] rcu: srcu_init: Setting srcu_struct sizes based on contention.
client # [    0.228383] APIC: Switched APIC routing to: physical x2apic
server # [    0.026821] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
server # [    0.032974] Console: colour VGA+ 80x25
client # [    0.230638] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
server # [    0.032977] printk: legacy console [tty0] enabled
server # [    0.071214] printk: legacy console [ttyS0] enabled
client # [    0.232094] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2caf45e6a57, max_idle_ns: 440795365367 ns
server # [    0.229733] ACPI: Core revision 20250807
client # [    0.234497] Calibrating delay loop (skipped) preset value.. 6199.99 BogoMIPS (lpj=3099998)
server # [    0.231019] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
client # [    0.235580] x86/cpu: User Mode Instruction Prevention (UMIP) activated
server # [    0.233514] APIC: Switch to symmetric I/O mode setup
client # [    0.236577] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
server # [    0.235085] x2apic enabled
client # [    0.237497] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
server # [    0.236167] APIC: Switched APIC routing to: physical x2apic
client # [    0.238500] mitigations: Enabled attack vectors: user_kernel, user_user, guest_host, guest_guest, SMT mitigations: auto
server # [    0.238688] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
client # [    0.239497] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
server # [    0.240140] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2caf45e6a57, max_idle_ns: 440795365367 ns
client # [    0.240497] Spectre V2 : Mitigation: Retpolines
client # [    0.241497] RETBleed: Mitigation: untrained return thunk
server # [    0.242574] Calibrating delay loop (skipped) preset value.. 6199.99 BogoMIPS (lpj=3099998)
client # [    0.242497] Speculative Return Stack Overflow: Mitigation: SMT disabled
server # [    0.243651] x86/cpu: User Mode Instruction Prevention (UMIP) activated
client # [    0.244497] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
server # [    0.244656] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
server # [    0.246573] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
client # [    0.245497] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
client # [    0.246497] Spectre V2 : Enabling Speculation Barrier for firmware calls
server # [    0.247576] mitigations: Enabled attack vectors: user_kernel, user_user, guest_host, guest_guest, SMT mitigations: auto
client # [    0.247497] active return thunk: retbleed_return_thunk
server # [    0.249573] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
server # [    0.250573] Spectre V2 : Mitigation: Retpolines
server # [    0.251573] RETBleed: Mitigation: untrained return thunk
server # [    0.252578] Speculative Return Stack Overflow: Mitigation: SMT disabled
client # [    0.249498] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
server # [    0.253573] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
client # [    0.251508] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
client # [    0.252497] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
server # [    0.254573] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
client # [    0.254497] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
server # [    0.255573] Spectre V2 : Enabling Speculation Barrier for firmware calls
client # [    0.255497] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
server # [    0.256573] active return thunk: retbleed_return_thunk
client # [    0.257497] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.
server # [    0.258576] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
server # [    0.260586] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
server # [    0.261573] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
server # [    0.262573] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
server # [    0.264573] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
server # [    0.265573] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.
client # [    0.279524] Freeing SMP alternatives memory: 44K
client # [    0.280497] pid_max: default: 32768 minimum: 301
client # [    0.281548] LSM: initializing lsm=capability,landlock,yama,bpf,ima
client # [    0.282558] landlock: Up and running.
client # [    0.284184] Yama: becoming mindful.
client # [    0.285280] LSM support for eBPF active
client # [    0.286257] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client # [    0.287499] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client # [    0.289810] smpboot: CPU0: AMD Ryzen 9 3900 12-Core Processor (family: 0x17, model: 0x71, stepping: 0x0)
client # [    0.290785] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
client # [    0.291506] ... version:                   0
server # [    0.291146] Freeing SMP alternatives memory: 44K
client # [    0.292498] ... bit width:                 48
server # [    0.291574] pid_max: default: 32768 minimum: 301
client # [    0.293498] ... generic counters:          6
server # [    0.293586] LSM: initializing lsm=capability,landlock,yama,bpf,ima
client # [    0.294498] ... generic bitmap:            000000000000003f
server # [    0.294648] landlock: Up and running.
client # [    0.295498] ... fixed-purpose counters:    0
server # [    0.295572] Yama: becoming mindful.
client # [    0.296498] ... fixed-purpose bitmap:      0000000000000000
server # [    0.296707] LSM support for eBPF active
client # [    0.297499] ... value mask:                0000ffffffffffff
client # [    0.298498] ... max period:                00007fffffffffff
server # [    0.298614] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client # [    0.299498] ... global_ctrl mask:          000000000000003f
client # [    0.300569] signal: max sigframe size: 1776
server # [    0.300575] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client # [    0.301537] rcu: Hierarchical SRCU implementation.
client # [    0.302501] rcu:    Max phase no-delay instances is 400.
server # [    0.302883] smpboot: CPU0: AMD Ryzen 9 3900 12-Core Processor (family: 0x17, model: 0x71, stepping: 0x0)
server # [    0.303864] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
server # [    0.304581] ... version:                   0
client # [    0.306413] smp: Bringing up secondary CPUs ...
server # [    0.305574] ... bit width:                 48
client # [    0.307393] smp: Brought up 1 node, 1 CPU
server # [    0.306574] ... generic counters:          6
server # [    0.307574] ... generic bitmap:            000000000000003f
client # [    0.308297] smpboot: Total of 1 processors activated (6199.99 BogoMIPS)
server # [    0.308574] ... fixed-purpose counters:    0
server # [    0.309574] ... fixed-purpose bitmap:      0000000000000000
client # [    0.309582] Memory: 945864K/1048036K available (17066K kernel code, 2716K rwdata, 13484K rodata, 3640K init, 3028K bss, 94992K reserved, 0K cma-reserved)
server # [    0.310574] ... value mask:                0000ffffffffffff
client # [    0.310633] devtmpfs: initialized
client # [    0.311574] x86/mm: Memory block size: 128MB
server # [    0.311574] ... max period:                00007fffffffffff
server # [    0.312574] ... global_ctrl mask:          000000000000003f
client # [    0.312856] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
server # [    0.313641] signal: max sigframe size: 1776
server # [    0.314609] rcu: Hierarchical SRCU implementation.
client # [    0.313511] posixtimers hash table entries: 512 (order: 1, 8192 bytes, linear)
server # [    0.315578] rcu:    Max phase no-delay instances is 400.
client # [    0.314504] futex hash table entries: 256 (16384 bytes on 1 NUMA nodes, total 16 KiB, linear).
client # [    0.315555] pinctrl core: initialized pinctrl subsystem
client # [    0.316662] PM: RTC time: 12:58:02, date: 2026-04-12
server # [    0.319666] smp: Bringing up secondary CPUs ...
server # [    0.320585] smp: Brought up 1 node, 1 CPU
client # [    0.317975] NET: Registered PF_NETLINK/PF_ROUTE protocol family
server # [    0.321577] smpboot: Total of 1 processors activated (6199.99 BogoMIPS)
client # [    0.318726] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
client # [    0.319510] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
server # [    0.322681] Memory: 945836K/1048036K available (17066K kernel code, 2716K rwdata, 13484K rodata, 3640K init, 3028K bss, 95012K reserved, 0K cma-reserved)
client # [    0.320503] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
server # [    0.323723] devtmpfs: initialized
client # [    0.321505] audit: initializing netlink subsys (disabled)
server # [    0.324636] x86/mm: Memory block size: 128MB
client # [    0.322614] thermal_sys: Registered thermal governor 'fair_share'
server # [    0.325924] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
client # [    0.322616] thermal_sys: Registered thermal governor 'bang_bang'
server # [    0.326589] posixtimers hash table entries: 512 (order: 1, 8192 bytes, linear)
client # [    0.323501] audit: type=2000 audit(1775998682.519:1): state=initialized audit_enabled=0 res=1
client # [    0.325500] thermal_sys: Registered thermal governor 'step_wise'
server # [    0.327581] futex hash table entries: 256 (16384 bytes on 1 NUMA nodes, total 16 KiB, linear).
client # [    0.325502] thermal_sys: Registered thermal governor 'user_space'
server # [    0.328633] pinctrl core: initialized pinctrl subsystem
client # [    0.326499] thermal_sys: Registered thermal governor 'power_allocator'
server # [    0.329813] PM: RTC time: 12:58:02, date: 2026-04-12
client # [    0.327513] cpuidle: using governor menu
server # [    0.331065] NET: Registered PF_NETLINK/PF_ROUTE protocol family
client # [    0.330435] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
server # [    0.331792] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
client # [    0.331650] PCI: Using configuration type 1 for base access
server # [    0.332586] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
client # [    0.332498] PCI: Using configuration type 1 for extended access
server # [    0.333580] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
client # [    0.333604] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
server # [    0.334582] audit: initializing netlink subsys (disabled)
server # [    0.335701] thermal_sys: Registered thermal governor 'fair_share'
server # [    0.335703] thermal_sys: Registered thermal governor 'bang_bang'
client # [    0.338543] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
server # [    0.336577] audit: type=2000 audit(1775998682.528:1): state=initialized audit_enabled=0 res=1
client # [    0.339498] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
server # [    0.338576] thermal_sys: Registered thermal governor 'step_wise'
server # [    0.338578] thermal_sys: Registered thermal governor 'user_space'
server # [    0.339575] thermal_sys: Registered thermal governor 'power_allocator'
server # [    0.340590] cpuidle: using governor menu
client # [    0.344498] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
client # [    0.345499] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
server # [    0.343495] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
server # [    0.344772] PCI: Using configuration type 1 for base access
server # [    0.345574] PCI: Using configuration type 1 for extended access
client # [    0.350845] ACPI: Added _OSI(Module Device)
server # [    0.346677] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
client # [    0.351498] ACPI: Added _OSI(Processor Device)
server # [    0.351614] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
client # [    0.356499] ACPI: Added _OSI(Processor Aggregator Device)
server # [    0.352575] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
client # [    0.358408] ACPI: 1 ACPI AML tables successfully acquired and loaded
server # [    0.357577] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
server # [    0.358574] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
client # [    0.366638] ACPI: Interpreter enabled
client # [    0.367511] ACPI: PM: (supports S0 S3 S4 S5)
server # [    0.364014] ACPI: Added _OSI(Module Device)
server # [    0.364574] ACPI: Added _OSI(Processor Device)
client # [    0.370498] ACPI: Using IOAPIC for interrupt routing
client # [    0.371515] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
server # [    0.369574] ACPI: Added _OSI(Processor Aggregator Device)
client # [    0.374497] PCI: Using E820 reservations for host bridge windows
client # [    0.375588] ACPI: Enabled 2 GPEs in block 00 to 0F
server # [    0.371456] ACPI: 1 ACPI AML tables successfully acquired and loaded
client # [    0.382637] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
server # [    0.379708] ACPI: Interpreter enabled
server # [    0.380585] ACPI: PM: (supports S0 S3 S4 S5)
client # [    0.383504] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
client # [    0.385227] acpiphp: Slot [3] registered
client # [    0.385524] acpiphp: Slot [4] registered
server # [    0.383573] ACPI: Using IOAPIC for interrupt routing
client # [    0.386523] acpiphp: Slot [5] registered
client # [    0.387526] acpiphp: Slot [6] registered
server # [    0.384588] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
client # [    0.388523] acpiphp: Slot [7] registered
client # [    0.389525] acpiphp: Slot [8] registered
client # [    0.390523] acpiphp: Slot [9] registered
server # [    0.387573] PCI: Using E820 reservations for host bridge windows
client # [    0.391526] acpiphp: Slot [10] registered
server # [    0.388662] ACPI: Enabled 2 GPEs in block 00 to 0F
client # [    0.392524] acpiphp: Slot [11] registered
client # [    0.393525] acpiphp: Slot [12] registered
client # [    0.394523] acpiphp: Slot [13] registered
client # [    0.395522] acpiphp: Slot [14] registered
client # [    0.396522] acpiphp: Slot [15] registered
client # [    0.397538] acpiphp: Slot [16] registered
client # [    0.398543] acpiphp: Slot [17] registered
client # [    0.399522] acpiphp: Slot [18] registered
server # [    0.395727] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
client # [    0.400524] acpiphp: Slot [19] registered
client # [    0.401524] acpiphp: Slot [20] registered
server # [    0.396579] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
client # [    0.402523] acpiphp: Slot [21] registered
server # [    0.398244] acpiphp: Slot [3] registered
client # [    0.403523] acpiphp: Slot [22] registered
server # [    0.398599] acpiphp: Slot [4] registered
client # [    0.404528] acpiphp: Slot [23] registered
server # [    0.399598] acpiphp: Slot [5] registered
client # [    0.405524] acpiphp: Slot [24] registered
server # [    0.400597] acpiphp: Slot [6] registered
client # [    0.406524] acpiphp: Slot [25] registered
server # [    0.401598] acpiphp: Slot [7] registered
client # [    0.407524] acpiphp: Slot [26] registered
server # [    0.402599] acpiphp: Slot [8] registered
client # [    0.408525] acpiphp: Slot [27] registered
server # [    0.403598] acpiphp: Slot [9] registered
client # [    0.409524] acpiphp: Slot [28] registered
server # [    0.404601] acpiphp: Slot [10] registered
client # [    0.410524] acpiphp: Slot [29] registered
server # [    0.405619] acpiphp: Slot [11] registered
client # [    0.411532] acpiphp: Slot [30] registered
server # [    0.406600] acpiphp: Slot [12] registered
client # [    0.412524] acpiphp: Slot [31] registered
server # [    0.407598] acpiphp: Slot [13] registered
client # [    0.413518] PCI host bridge to bus 0000:00
server # [    0.408597] acpiphp: Slot [14] registered
client # [    0.414504] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
server # [    0.409597] acpiphp: Slot [15] registered
server # [    0.410610] acpiphp: Slot [16] registered
client # [    0.415500] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
server # [    0.411598] acpiphp: Slot [17] registered
server # [    0.412598] acpiphp: Slot [18] registered
client # [    0.416500] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
server # [    0.413599] acpiphp: Slot [19] registered
client # [    0.417500] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
server # [    0.414601] acpiphp: Slot [20] registered
server # [    0.415598] acpiphp: Slot [21] registered
client # [    0.418499] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
server # [    0.416597] acpiphp: Slot [22] registered
client # [    0.419500] pci_bus 0000:00: root bus resource [bus 00-ff]
server # [    0.417599] acpiphp: Slot [23] registered
server # [    0.418597] acpiphp: Slot [24] registered
client # [    0.420766] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
server # [    0.419598] acpiphp: Slot [25] registered
server # [    0.420597] acpiphp: Slot [26] registered
server # [    0.421599] acpiphp: Slot [27] registered
client # [    0.422232] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
server # [    0.422598] acpiphp: Slot [28] registered
server # [    0.423606] acpiphp: Slot [29] registered
server # [    0.424604] acpiphp: Slot [30] registered
client # [    0.424256] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
server # [    0.425600] acpiphp: Slot [31] registered
server # [    0.426593] PCI host bridge to bus 0000:00
client # [    0.426570] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
server # [    0.427578] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
client # [    0.427557] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
server # [    0.428575] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
client # [    0.428499] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
client # [    0.429499] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
server # [    0.429576] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
client # [    0.430499] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
server # [    0.430577] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
server # [    0.431575] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
client # [    0.431720] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
server # [    0.432575] pci_bus 0000:00: root bus resource [bus 00-ff]
client # [    0.433555] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
server # [    0.433854] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
client # [    0.435230] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
server # [    0.435297] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
client # [    0.437060] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
server # [    0.437305] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
client # [    0.437511] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
server # [    0.439631] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
client # [    0.438854] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
server # [    0.440635] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
server # [    0.441574] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
client # [    0.441514] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
server # [    0.442574] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
client # [    0.442527] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
server # [    0.443574] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
client # [    0.443545] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
server # [    0.444792] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
client # [    0.444568] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
server # [    0.446639] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
client # [    0.445873] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
server # [    0.448313] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
client # [    0.448385] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
server # [    0.450121] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
client # [    0.449498] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
server # [    0.450589] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
client # [    0.450544] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
client # [    0.451511] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
server # [    0.451901] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
client # [    0.453952] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
server # [    0.454581] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
server # [    0.455603] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
client # [    0.455510] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
server # [    0.456626] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
client # [    0.456511] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
client # [    0.457545] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
server # [    0.457647] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
server # [    0.458947] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
client # [    0.459928] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
client # [    0.461510] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
server # [    0.461586] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
client # [    0.462511] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
server # [    0.462590] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
client # [    0.463545] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
server # [    0.463627] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
server # [    0.464590] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
client # [    0.466124] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.467021] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
client # [    0.468511] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
client # [    0.469511] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
server # [    0.469380] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
client # [    0.470545] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
server # [    0.470574] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
server # [    0.471642] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
client # [    0.473091] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
client # [    0.474510] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
server # [    0.474042] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
client # [    0.475511] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
client # [    0.476544] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
server # [    0.475586] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
server # [    0.476590] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
client # [    0.478934] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
server # [    0.477634] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
server # [    0.480138] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.481587] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
client # [    0.481521] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
server # [    0.482589] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
client # [    0.483513] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
server # [    0.483630] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
client # [    0.484552] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
server # [    0.486575] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
client # [    0.487178] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
server # [    0.489138] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
client # [    0.489513] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
server # [    0.489590] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
client # [    0.490511] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
server # [    0.490628] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
client # [    0.491542] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
client # [    0.492510] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
server # [    0.493137] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
client # [    0.495090] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
client # [    0.497541] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
client # [    0.498563] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
server # [    0.495604] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
server # [    0.497590] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
client # [    0.501033] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
server # [    0.498623] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
client # [    0.502518] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
server # [    0.501067] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
client # [    0.503513] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
client # [    0.504561] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
server # [    0.502654] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
server # [    0.503589] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
server # [    0.504623] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
client # [    0.507067] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
server # [    0.505587] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
client # [    0.509511] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
client # [    0.510511] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
server # [    0.508040] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
client # [    0.511553] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
server # [    0.509629] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
server # [    0.510623] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
server # [    0.513053] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
client # [    0.518544] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
client # [    0.519633] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
server # [    0.514602] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
client # [    0.520699] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
server # [    0.515589] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
client # [    0.521628] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
server # [    0.516622] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
client # [    0.522569] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
client # [    0.523814] iommu: Default domain type: Translated
server # [    0.519051] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
client # [    0.524503] iommu: DMA domain TLB invalidation policy: lazy mode
client # [    0.525546] ACPI: bus type USB registered
server # [    0.520599] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
client # [    0.526514] usbcore: registered new interface driver usbfs
client # [    0.527507] usbcore: registered new interface driver hub
server # [    0.521588] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
client # [    0.528507] usbcore: registered new device driver usb
server # [    0.522620] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
client # [    0.529746] NetLabel: Initializing
client # [    0.530503] NetLabel:  domain hash size = 128
client # [    0.531498] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
client # [    0.532515] NetLabel:  unlabeled traffic allowed by default
client # [    0.533503] PCI: Using ACPI for IRQ routing
server # [    0.529147] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
client # [    0.534961] pci 0000:00:02.0: vgaarb: setting as boot VGA device
server # [    0.529729] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
client # [    0.535494] pci 0000:00:02.0: vgaarb: bridge control possible
server # [    0.530707] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
client # [    0.535494] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
server # [    0.531705] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
client # [    0.535499] vgaarb: loaded
client # [    0.536426] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
server # [    0.532647] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
client # [    0.537469] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
server # [    0.533883] iommu: Default domain type: Translated
server # [    0.534579] iommu: DMA domain TLB invalidation policy: lazy mode
server # [    0.535623] ACPI: bus type USB registered
server # [    0.536592] usbcore: registered new interface driver usbfs
client # [    0.541518] clocksource: Switched to clocksource kvm-clock
server # [    0.537585] usbcore: registered new interface driver hub
client # [    0.543438] VFS: Disk quotas dquot_6.6.0
server # [    0.538583] usbcore: registered new device driver usb
client # [    0.544469] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
server # [    0.539816] NetLabel: Initializing
client # [    0.546146] pnp: PnP ACPI init
server # [    0.540578] NetLabel:  domain hash size = 128
client # [    0.547327] pnp: PnP ACPI: found 6 devices
server # [    0.541574] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
server # [    0.542592] NetLabel:  unlabeled traffic allowed by default
server # [    0.543580] PCI: Using ACPI for IRQ routing
server # [    0.545005] pci 0000:00:02.0: vgaarb: setting as boot VGA device
server # [    0.545570] pci 0000:00:02.0: vgaarb: bridge control possible
client # [    0.553861] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
server # [    0.545570] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
client # [    0.555987] clocksource: Switched to clocksource acpi_pm
server # [    0.545576] vgaarb: loaded
client # [    0.557390] NET: Registered PF_INET protocol family
server # [    0.546474] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
client # [    0.558795] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
server # [    0.547575] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
server # [    0.551593] clocksource: Switched to clocksource kvm-clock
server # [    0.553201] VFS: Disk quotas dquot_6.6.0
server # [    0.554672] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
server # [    0.556341] pnp: PnP ACPI init
server # [    0.557496] pnp: PnP ACPI: found 6 devices
client # [    0.570080] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
client # [    0.572153] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
client # [    0.574042] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
client # [    0.575976] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
server # [    0.563995] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
client # [    0.577763] TCP: Hash tables configured (established 8192 bind 8192)
server # [    0.566100] clocksource: Switched to clocksource acpi_pm
client # [    0.579362] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
server # [    0.567453] NET: Registered PF_INET protocol family
client # [    0.581179] UDP hash table entries: 512 (order: 3, 32768 bytes, linear)
server # [    0.568872] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
client # [    0.582776] UDP-Lite hash table entries: 512 (order: 3, 32768 bytes, linear)
client # [    0.584540] NET: Registered PF_UNIX/PF_LOCAL protocol family
client # [    0.585972] NET: Registered PF_XDP protocol family
client # [    0.587234] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
client # [    0.588734] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
client # [    0.590305] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
client # [    0.591945] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
server # [    0.580164] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
client # [    0.593627] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
server # [    0.582269] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
client # [    0.595413] pci 0000:00:01.0: PIIX3: Enabling Passive Release
client # [    0.596849] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
server # [    0.584179] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
client # [    0.599130] ACPI: \_SB_.LNKD: Enabled at IRQ 11
server # [    0.586089] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
server # [    0.587880] TCP: Hash tables configured (established 8192 bind 8192)
client # [    0.601585] PCI: CLS 0 bytes, default 64
server # [    0.589443] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
client # [    0.602751] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2caf45e6a57, max_idle_ns: 440795365367 ns
server # [    0.591331] UDP hash table entries: 512 (order: 3, 32768 bytes, linear)
client # [    0.605186] Trying to unpack rootfs image as initramfs...
server # [    0.592973] UDP-Lite hash table entries: 512 (order: 3, 32768 bytes, linear)
server # [    0.594753] NET: Registered PF_UNIX/PF_LOCAL protocol family
server # [    0.596199] NET: Registered PF_XDP protocol family
server # [    0.597442] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
server # [    0.598969] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
server # [    0.600478] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
server # [    0.602162] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
server # [    0.603820] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
server # [    0.605615] pci 0000:00:01.0: PIIX3: Enabling Passive Release
server # [    0.607102] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
server # [    0.609336] ACPI: \_SB_.LNKD: Enabled at IRQ 11
server # [    0.611770] PCI: CLS 0 bytes, default 64
server # [    0.612967] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2caf45e6a57, max_idle_ns: 440795365367 ns
server # [    0.615423] Trying to unpack rootfs image as initramfs...
client # [    0.642181] Initialise system trusted keyrings
client # [    0.646980] workingset: timestamp_bits=40 max_order=18 bucket_order=0
server # [    0.652775] Initialise system trusted keyrings
client # [    0.666471] Key type asymmetric registered
server # [    0.655949] workingset: timestamp_bits=40 max_order=18 bucket_order=0
client # [    0.671964] Asymmetric key parser 'x509' registered
client # [    0.673245] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 248)
client # [    0.678017] io scheduler mq-deadline registered
client # [    0.679177] io scheduler kyber registered
client # [    0.683961] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
client # [    0.685719] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
server # [    0.677578] Key type asymmetric registered
client # [    0.691966] Linux agpgart interface v0.103
client # [    0.694990] ACPI: bus type drm_connector registered
server # [    0.682870] Asymmetric key parser 'x509' registered
client # [    0.696556] usbcore: registered new interface driver usbserial_generic
server # [    0.684137] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 248)
client # [    0.698193] usbserial: USB Serial support registered for generic
server # [    0.689933] io scheduler mq-deadline registered
server # [    0.691081] io scheduler kyber registered
client # [    0.703967] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
server # [    0.695296] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
client # [    0.709021] drop_monitor: Initializing network drop monitor service
client # [    0.710669] NET: Registered PF_INET6 protocol family
server # [    0.700100] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
client # [    0.714240] Segment Routing with IPv6
server # [    0.704606] Linux agpgart interface v0.103
client # [    0.717989] In-situ OAM (IOAM) with IPv6
server # [    0.705708] ACPI: bus type drm_connector registered
client # [    0.719386] IPI shorthand broadcast: enabled
server # [    0.711091] usbcore: registered new interface driver usbserial_generic
client # [    0.723911] sched_clock: Marking stable (521025091, 201917484)->(835673270, -112730695)
server # [    0.712677] usbserial: USB Serial support registered for generic
server # [    0.715872] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
client # [    0.730246] registered taskstats version 1
server # [    0.717757] drop_monitor: Initializing network drop monitor service
client # [    0.731598] Loading compiled-in X.509 certificates
server # [    0.721973] NET: Registered PF_INET6 protocol family
server # [    0.726035] Segment Routing with IPv6
server # [    0.728883] In-situ OAM (IOAM) with IPv6
client # [    0.741965] Demotion targets for Node 0: null
server # [    0.730132] IPI shorthand broadcast: enabled
client # [    0.746000] Key type .fscrypt registered
client # [    0.747047] Key type fscrypt-provisioning registered
server # [    0.734628] sched_clock: Marking stable (524025284, 209829719)->(855320652, -121465649)
client # [    0.750021] ima: No TPM chip found, activating TPM-bypass!
client # [    0.751385] ima: Allocated hash algorithm: sha1
server # [    0.740991] registered taskstats version 1
client # [    0.753979] ima: No architecture policies found
server # [    0.742219] Loading compiled-in X.509 certificates
client # [    0.756959] PM:   Magic number: 6:603:986
client # [    0.758778] RAS: Correctable Errors collector initialized.
server # [    0.750990] Demotion targets for Node 0: null
server # [    0.753904] Key type .fscrypt registered
server # [    0.754939] Key type fscrypt-provisioning registered
server # [    0.757938] ima: No TPM chip found, activating TPM-bypass!
server # [    0.759304] ima: Allocated hash algorithm: sha1
client # [    0.772193] clk: Disabling unused clocks
client # [    0.773355] PM: genpd: Disabling unused power domains
server # [    0.762885] ima: No architecture policies found
server # [    0.765876] PM:   Magic number: 6:603:986
server # [    0.767749] RAS: Correctable Errors collector initialized.
server # [    0.778680] clk: Disabling unused clocks
server # [    0.781872] PM: genpd: Disabling unused power domains
client # [    0.841609] Freeing initrd memory: 26488K
client # [    0.844719] Freeing unused decrypted memory: 2028K
client # [    0.846469] Freeing unused kernel image (initmem) memory: 3640K
client # [    0.847952] Write protecting the kernel read-only data: 32768k
client # [    0.849715] Freeing unused kernel image (text/rodata gap) memory: 1364K
client # [    0.851466] Freeing unused kernel image (rodata/data gap) memory: 852K
server # [    0.847791] Freeing initrd memory: 26508K
server # [    0.850873] Freeing unused decrypted memory: 2028K
server # [    0.852488] Freeing unused kernel image (initmem) memory: 3640K
server # [    0.853934] Write protecting the kernel read-only data: 32768k
server # [    0.855663] Freeing unused kernel image (text/rodata gap) memory: 1364K
server # [    0.857394] Freeing unused kernel image (rodata/data gap) memory: 852K
client # [    0.890173] x86/mm: Checked W+X mappings: passed, no W+X pages found.
client # [    0.891741] Run /init as init process
client # [    0.898059] systemd[1]: Inserted module 'autofs4'
server # [    0.892650] x86/mm: Checked W+X mappings: passed, no W+X pages found.
server # [    0.894176] Run /init as init process
client # [    0.906706] ACPI: \_SB_.LNKC: Enabled at IRQ 10
server # [    0.900374] systemd[1]: Inserted module 'autofs4'
client # [    0.913023] ACPI: \_SB_.LNKA: Enabled at IRQ 10
client # [    0.916365] ACPI: \_SB_.LNKB: Enabled at IRQ 11
server # [    0.908880] ACPI: \_SB_.LNKC: Enabled at IRQ 10
server # [    0.915000] ACPI: \_SB_.LNKA: Enabled at IRQ 10
server # [    0.918374] ACPI: \_SB_.LNKB: Enabled at IRQ 11
client # [    0.948009] systemd[1]: Successfully made /usr/ read-only.
client # [    0.950898] systemd[1]: systemd 259.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
client # [    0.958374] systemd[1]: Detected virtualization kvm.
client # [    0.959664] systemd[1]: Detected architecture x86-64.
client # [    0.960986] systemd[1]: Running in initrd.
server # [    0.948930] systemd[1]: Successfully made /usr/ read-only.
client # [    0.962283] systemd[1]: Initializing machine ID from random generator.
client # [    0.963986] systemd[1]: Hostname set to <client>.
server # [    0.951898] systemd[1]: systemd 259.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
server # [    0.959435] systemd[1]: Detected virtualization kvm.
server # [    0.960757] systemd[1]: Detected architecture x86-64.
server # [    0.962090] systemd[1]: Running in initrd.
server # [    0.963420] systemd[1]: Initializing machine ID from random generator.
server # [    0.965150] systemd[1]: Hostname set to <server>.
client # [    1.001006] systemd[1]: Queued start job for default target Initrd Default Target.
server # [    1.010144] systemd[1]: Queued start job for default target Initrd Default Target.
client # [    1.034039] systemd[1]: Created slice Slice /system/modprobe.
client # [    1.035680] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client # [    1.037705] systemd[1]: Expecting device /dev/disk/by-label/nixos...
client # [    1.039339] systemd[1]: Reached target Path Units.
client # [    1.040610] systemd[1]: Reached target Slice Units.
client # [    1.041850] systemd[1]: Reached target Swaps.
client # [    1.043016] systemd[1]: Reached target Timer Units.
client # [    1.044322] systemd[1]: Listening on D-Bus System Message Bus Socket.
client # [    1.045970] systemd[1]: Listening on Journal Socket (/dev/log).
client # [    1.047522] systemd[1]: Listening on Journal Sockets.
client # [    1.048873] systemd[1]: Listening on udev Control Socket.
client # [    1.050300] systemd[1]: Listening on udev Kernel Socket.
client # [    1.051618] systemd[1]: Reached target Socket Units.
client # [    1.054006] systemd[1]: Starting Create List of Static Device Nodes...
client # [    1.061117] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
server # [    1.050737] systemd[1]: Created slice Slice /system/modprobe.
server # [    1.052908] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
server # [    1.055403] systemd[1]: Expecting device /dev/disk/by-label/nixos...
server # [    1.057420] systemd[1]: Reached target Path Units.
client # [    1.068881] (modprobe)[121]: modprobe@9pnet_virtio.service: modprobe@9pnet_virtio.service: Unable to locate executable 'modprobe': No such file or directory
server # [    1.059022] systemd[1]: Reached target Slice Units.
client # [    1.072071] systemd[1]: Starting Load Kernel Module configfs...
server # [    1.060677] systemd[1]: Reached target Swaps.
server # [    1.062219] systemd[1]: Reached target Timer Units.
server # [    1.064001] systemd[1]: Listening on D-Bus System Message Bus Socket.
server # [    1.066152] systemd[1]: Listening on Journal Socket (/dev/log).
client # [    1.078852] (modprobe)[123]: modprobe@configfs.service: modprobe@configfs.service: Unable to locate executable 'modprobe': No such file or directory
server # [    1.068152] systemd[1]: Listening on Journal Sockets.
client # [    1.081881] systemd[1]: Starting Journal Service...
server # [    1.069947] systemd[1]: Listening on udev Control Socket.
server # [    1.071757] systemd[1]: Listening on udev Kernel Socket.
server # [    1.073541] systemd[1]: Reached target Socket Units.
client # [    1.088271] systemd[1]: Starting Load Kernel Modules...
server # [    1.076912] systemd[1]: Starting Create List of Static Device Nodes...
client # [    1.090472] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
server # [    1.085030] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
client # [    1.100008] systemd[1]: Starting Coldplug All udev Devices...
server # [    1.092768] (modprobe)[121]: modprobe@9pnet_virtio.service: modprobe@9pnet_virtio.service: Unable to locate executable 'modprobe': No such file or directory
server # [    1.096146] systemd[1]: Starting Load Kernel Module configfs...
client # [    1.110965] systemd-journald[125]: Collecting audit messages is disabled.
server # [    1.102768] (modprobe)[123]: modprobe@configfs.service: modprobe@configfs.service: Unable to locate executable 'modprobe': No such file or directory
server # [    1.106054] systemd[1]: Starting Journal Service...
server # [    1.111993] systemd[1]: Starting Load Kernel Modules...
client # [    1.125020] systemd[1]: Finished Create List of Static Device Nodes.
server # [    1.117938] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
client # [    1.130591] device-mapper: core: CONFIG_IMA_DISABLE_HTABLE is disabled. Duplicate IMA measurements will not be recorded in the IMA log.
client # [    1.133586] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
server # [    1.128135] systemd[1]: Starting Coldplug All udev Devices...
client # [    1.143369] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
client # [    1.144822] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev
server # [    1.132736] systemd-journald[125]: Collecting audit messages is disabled.
client # [    1.157242] systemd[1]: modprobe@configfs.service: Deactivated successfully.
server # [    1.153976] systemd[1]: Finished Create List of Static Device Nodes.
server # [    1.165414] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
client # [    1.180379] systemd[1]: Finished Load Kernel Module configfs.
server # [    1.171691] device-mapper: core: CONFIG_IMA_DISABLE_HTABLE is disabled. Duplicate IMA measurements will not be recorded in the IMA log.
client # [    1.190365] systemd[1]: Finished Load Kernel Modules.
server # [    1.181317] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
client # [    1.195558] systemd[1]: Kernel Configuration File System skipped, unmet condition check ConditionPathExists=/sys/kernel/config
server # [    1.187683] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev
client # [    1.206273] systemd[1]: Starting Apply Kernel Variables...
server # [    1.196186] systemd[1]: modprobe@configfs.service: Deactivated successfully.
client # [    1.219277] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
client # [    1.238044] systemd[1]: Finished Apply Kernel Variables.
server # [    1.226375] systemd[1]: Finished Load Kernel Module configfs.
client # [    1.244516] systemd[1]: Started Journal Service.
client # [    1.041834] systemd-modules-load[127]: Inserted module 'dm_mod'
client # [    1.045303] systemd-modules-load[127]: Inserted module 'virtio_balloon'
client # [    1.047326] systemd-modules-load[127]: Inserted module 'virtio_gpu'
server # [    1.240375] systemd[1]: Finished Load Kernel Modules.
client # [    1.052249] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
server # [    1.246606] systemd[1]: Kernel Configuration File System skipped, unmet condition check ConditionPathExists=/sys/kernel/config
client # [    1.061075] systemd[1]: Starting Create Static Device Nodes in /dev...
server # [    1.260448] systemd[1]: Starting Apply Kernel Variables...
client # [    1.076079] systemd[1]: Finished Create Static Device Nodes in /dev.
client # [    1.077331] systemd[1]: Reached target Preparation for Local File Systems.
client # [    1.079159] systemd[1]: Reached target Local File Systems.
client # [    1.083149] systemd[1]: Starting Create System Files and Directories...
client # [    1.087153] systemd[1]: Starting Rule-based Manager for Device Events and Files...
server # [    1.276594] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
client # [    1.090470] systemd[1]: Finished Coldplug All udev Devices.
client # [    1.100674] systemd[1]: Finished Create System Files and Directories.
server # [    1.300001] systemd[1]: Finished Apply Kernel Variables.
client # [    1.111454] systemd-udevd[161]: Using default interface naming scheme 'v259'.
server # [    1.094613] systemd-modules-load[127]: Inserted module 'dm_mod'
server # [    1.098541] systemd-modules-load[127]: Inserted module 'virtio_balloon'
server # [    1.310282] systemd[1]: Started Journal Service.
server # [    1.101866] systemd-modules-load[127]: Inserted module 'virtio_gpu'
client # [    1.127274] systemd[1]: Started Rule-based Manager for Device Events and Files.
client # [    1.128584] systemd[1]: Reached target System Initialization.
client # [    1.129657] systemd[1]: Reached target Basic System.
server # [    1.110184] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
server # [    1.120114] systemd[1]: Starting Create Static Device Nodes in /dev...
server # [    1.138243] systemd[1]: Finished Create Static Device Nodes in /dev.
server # [    1.140310] systemd[1]: Reached target Preparation for Local File Systems.
server # [    1.142142] systemd[1]: Reached target Local File Systems.
server # [    1.146632] systemd[1]: Starting Create System Files and Directories...
server # [    1.152106] systemd[1]: Starting Rule-based Manager for Device Events and Files...
server # [    1.159984] systemd[1]: Finished Coldplug All udev Devices.
server # [    1.171605] systemd[1]: Finished Create System Files and Directories.
server # [    1.185349] systemd-udevd[161]: Using default interface naming scheme 'v259'.
server # [    1.203347] systemd[1]: Started Rule-based Manager for Device Events and Files.
server # [    1.205338] systemd[1]: Reached target System Initialization.
server # [    1.206963] systemd[1]: Reached target Basic System.
client # [    1.511749] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client # [    1.517828] uhci_hcd 0000:00:01.2: UHCI Host Controller
client # [    1.533182] serio: i8042 KBD port at 0x60,0x64 irq 1
client # [    1.534056] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
client # [    1.535357] uhci_hcd 0000:00:01.2: detected 2 ports
client # [    1.537530] serio: i8042 AUX port at 0x60,0x64 irq 12
client # [    1.545873] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
client # [    1.553829] SCSI subsystem initialized
client # [    1.556269] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18
client # [    1.557672] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client # [    1.561339] virtio_blk virtio5: 1/0/0 default/read/poll queues
client # [    1.571725] usb usb1: Product: UHCI Host Controller
client # [    1.573876] usb usb1: Manufacturer: Linux 6.18.22 uhci_hcd
client # [    1.581045] usb usb1: SerialNumber: 0000:00:01.2
client # [    1.591543] hub 1-0:1.0: USB hub found
client # [    1.592367] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
client # [    1.599407] hub 1-0:1.0: 2 ports detected
client # [    1.440097] systemd[1]: Starting Virtual Console Setup...
server # [    1.635092] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client # [    1.448565] (udev-worker)[170]: Network interface NamePolicy= disabled on kernel command line.
client # [    1.454673] (udev-worker)[177]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
client # [    1.457606] (udev-worker)[177]: Network interface NamePolicy= disabled on kernel command line.
server # [    1.662250] serio: i8042 KBD port at 0x60,0x64 irq 1
server # [    1.663390] serio: i8042 AUX port at 0x60,0x64 irq 12
server # [    1.673132] uhci_hcd 0000:00:01.2: UHCI Host Controller
server # [    1.685900] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
server # [    1.693915] uhci_hcd 0000:00:01.2: detected 2 ports
server # [    1.697248] SCSI subsystem initialized
server # [    1.702465] virtio_blk virtio5: 1/0/0 default/read/poll queues
server # [    1.710033] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
server # [    1.719575] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
server # [    1.724102] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.18
server # [    1.725631] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client # [    1.540751] systemd[1]: Found device /dev/disk/by-label/nixos.
client # [    1.542123] systemd[1]: Reached target Initrd Root Device.
client # [    1.546123] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...
server # [    1.740359] usb usb1: Product: UHCI Host Controller
server # [    1.748692] usb usb1: Manufacturer: Linux 6.18.22 uhci_hcd
server # [    1.749848] usb usb1: SerialNumber: 0000:00:01.2
server # [    1.753845] hub 1-0:1.0: USB hub found
server # [    1.756967] hub 1-0:1.0: 2 ports detected
server # [    1.764693] netfs: FS-Cache loaded
client # [    1.685192] netfs: FS-Cache loaded
client # [    1.713215] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client # [    1.746054] 9pnet: Installing 9P2000 support
client # [    1.771114] scsi host0: ata_piix
client # [    1.771284] scsi host1: ata_piix
client # [    1.771342] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
client # [    1.771344] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
client # [    1.605762] systemd[1]: Finished Virtual Console Setup.
server # [    1.587944] (udev-worker)[171]: Network interface NamePolicy= disabled on kernel command line.
server # [    1.596079] systemd[1]: Starting Virtual Console Setup...
client # [    1.617725] systemd-fsck[197]: nixos: clean, 12/65536 files, 13019/262144 blocks
client # [    1.822354] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client # [    1.627120] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.
server # [    1.608694] (udev-worker)[174]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
server # [    1.611391] (udev-worker)[174]: Network interface NamePolicy= disabled on kernel command line.
server # [    1.666508] systemd[1]: Found device /dev/disk/by-label/nixos.
server # [    1.668117] systemd[1]: Reached target Initrd Root Device.
server # [    1.676104] systemd[1]: Starting File System Check on /dev/disk/by-label/nixos...
client # [    1.926542] ata2: found unknown device (class 0)
client # [    1.928567] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
client # [    1.932079] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
server # [    1.846039] 9pnet: Installing 9P2000 support
server # [    1.855219] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
server # [    1.897381] scsi host0: ata_piix
server # [    1.898167] scsi host1: ata_piix
server # [    1.898222] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
server # [    1.898224] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
client # [    1.958709] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
server # [    1.737887] systemd[1]: Finished Virtual Console Setup.
client # [    1.960150] cdrom: Uniform CD-ROM driver Revision: 3.20
server # [    1.746275] systemd-fsck[197]: nixos: clean, 12/65536 files, 13019/262144 blocks
server # [    1.752419] systemd[1]: Finished File System Check on /dev/disk/by-label/nixos.
client # [    1.990558] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
client # [    1.992417] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
client # [    1.994341] usb 1-1: Product: QEMU USB Tablet
server # [    1.981919] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client # [    1.995657] usb 1-1: Manufacturer: QEMU
client # [    1.996727] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
client # [    2.020333] hid: raw HID events driver (C) Jiri Kosina
client # [    2.034451] usbcore: registered new interface driver usbhid
client # [    2.037993] usbhid: USB HID core driver
client # [    2.044578] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
client # [    2.046937] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
server # [    2.053288] ata2: found unknown device (class 0)
server # [    2.054790] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
server # [    2.057819] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
server # [    2.083480] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
server # [    2.084627] cdrom: Uniform CD-ROM driver Revision: 3.20
client # [    1.919080] systemd[1]: Mounting /sysroot...
server # [    2.149623] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
server # [    2.151122] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
server # [    1.943426] systemd[1]: Mounting /sysroot...
server # [    2.154902] usb 1-1: Product: QEMU USB Tablet
server # [    2.155708] usb 1-1: Manufacturer: QEMU
server # [    2.158063] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
client # [    2.197822] EXT4-fs (vda): mounted filesystem 6970d4e1-e789-4b1c-b557-08fa0308bd49 r/w with ordered data mode. Quota mode: none.
client # [    2.000101] systemd[1]: Mounted /sysroot.
server # [    2.191152] hid: raw HID events driver (C) Jiri Kosina
client # [    2.001868] systemd[1]: Reached target Initrd Root File System.
client # [    2.004967] systemd[1]: Starting Mountpoints Configured in the Real Root...
client # [    2.016251] systemd-sysroot-fstab-check[214]: /sysroot should be mounted in the initrd, will request daemon-reload.
client # [    2.019471] systemd[1]: Reload requested from client PID 214 ('systemd-sysroot') (unit initrd-parse-etc.service)...
client # [    2.022193] systemd[1]: Reloading...
server # [    2.212119] usbcore: registered new interface driver usbhid
server # [    2.216276] usbhid: USB HID core driver
server # [    2.224101] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
server # [    2.228113] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
server # [    2.258982] EXT4-fs (vda): mounted filesystem d5d77a68-8e04-41fc-a1a1-ee78283bfc9e r/w with ordered data mode. Quota mode: none.
server # [    2.052436] systemd[1]: Mounted /sysroot.
server # [    2.053839] systemd[1]: Reached target Initrd Root File System.
server # [    2.056789] systemd[1]: Mounting /sysroot/nix/.ro-store...
server # [    2.060086] systemd[1]: Mounting /sysroot/nix/.rw-store...
server # [    2.064978] systemd[1]: Mounting /sysroot/run...
server # [    2.067389] systemd[1]: Mounting /sysroot/tmp/shared...
server # [    2.074309] systemd[1]: Mounting /sysroot/tmp/xchg...
server # [    2.081537] systemd[1]: Starting Mountpoints Configured in the Real Root...
server # [    2.298386] 9p: Installing v9fs 9p2000 file system support
server # [    2.092575] systemd[1]: Mounted /sysroot/nix/.rw-store.
server # [    2.101416] systemd[1]: Mounted /sysroot/nix/.ro-store.
server # [    2.108266] systemd-sysroot-fstab-check[224]: /sysroot should be mounted in the initrd, will request daemon-reload.
server # [    2.111235] systemd[1]: Mounted /sysroot/run.
server # [    2.113162] systemd[1]: Mounted /sysroot/tmp/shared.
server # [    2.114175] systemd[1]: Mounted /sysroot/tmp/xchg.
server # [    2.120115] systemd[1]: Starting rw-sysroot-nix-store.service...
server # [    2.121661] systemd[1]: Reload requested from client PID 224 ('systemd-sysroot') (unit initrd-parse-etc.service)...
server # [    2.124176] systemd[1]: Reloading...
client # [    2.173837] systemd[1]: Reloading finished in 151 ms.
client # [    2.186112] systemd-sysroot-fstab-check[214]: Requesting initrd-fs.target/start/replace...
client # [    2.219466] systemd-sysroot-fstab-check[214]: Requesting swap.target/start/replace...
client # [    2.222215] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio
client # [    2.225805] systemd[1]: initrd-parse-etc.service: Deactivated successfully.
client # [    2.228921] systemd[1]: Finished Mountpoints Configured in the Real Root.
client # [    2.231201] systemd[1]: initrd-parse-etc.service: Triggering OnSuccess= dependencies.
server # [    2.253927] systemd[1]: Reloading finished in 130 ms.
server # [    2.266384] systemd-sysroot-fstab-check[224]: Requesting initrd-fs.target/start/replace...
server # [    2.295120] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
server # [    2.297445] systemd[1]: Finished rw-sysroot-nix-store.service.
server # [    2.301121] systemd-sysroot-fstab-check[224]: Requesting swap.target/start/replace...
server # [    2.304431] systemd[1]: Starting rw-sysroot-nix-store.service...
server # [    2.306467] systemd[1]: initrd-parse-etc.service: Deactivated successfully.
server # [    2.310980] systemd[1]: Finished Mountpoints Configured in the Real Root.
server # [    2.312248] systemd[1]: initrd-parse-etc.service: Triggering OnSuccess= dependencies.
server # [    2.317927] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
server # [    2.320217] systemd[1]: Finished rw-sysroot-nix-store.service.
client # [    2.919996] systemd[1]: Mounting /sysroot/nix/.ro-store...
client # [    2.924250] systemd[1]: Mounting /sysroot/nix/.rw-store...
client # [    2.929262] systemd[1]: Mounting /sysroot/run...
client # [    2.935102] systemd[1]: Mounting /sysroot/tmp/shared...
client # [    3.144948] 9p: Installing v9fs 9p2000 file system support
client # [    2.946089] systemd[1]: Mounting /sysroot/tmp/xchg...
client # [    2.950258] systemd[1]: Mounted /sysroot/nix/.rw-store.
client # [    2.955719] systemd[1]: Mounted /sysroot/nix/.ro-store.
server # [    2.940255] systemd[1]: Mounting /sysroot/nix/store...
client # [    2.966894] systemd[1]: Mounted /sysroot/run.
client # [    2.968576] systemd[1]: Mounted /sysroot/tmp/shared.
client # [    2.970483] systemd[1]: Mounted /sysroot/tmp/xchg.
client # [    2.974348] systemd[1]: Starting rw-sysroot-nix-store.service...
server # [    2.957563] systemd[1]: Mounted /sysroot/nix/store.
server # [    2.959412] systemd[1]: Reached target Initrd File Systems.
server # [    2.962080] systemd[1]: Starting Find NixOS closure...
client # [    2.983276] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
client # [    2.986092] systemd[1]: Finished rw-sysroot-nix-store.service.
server # [    2.965989] systemd[1]: Starting Create Volatile Files and Directories in the Real Root...
server # [    2.982811] systemd[1]: Finished Create Volatile Files and Directories in the Real Root.
server # [    2.985488] systemd[1]: sysroot-run-credentials-systemd\x2dtmpfiles\x2dsetup\x2dsysroot.service.mount: Deactivated successfully.
server # [    2.992725] systemd[1]: Finished Find NixOS closure.
server # [    2.994875] systemd[1]: Reached target Initrd Default Target.
server # [    2.996937] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
server # [    3.010042] systemd[1]: Stopped target Initrd Default Target.
server # [    3.011541] systemd[1]: Stopped target Basic System.
server # [    3.014170] systemd[1]: Stopped target Initrd Root Device.
server # [    3.015310] systemd[1]: Stopped target Path Units.
server # [    3.016371] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
server # [    3.017880] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
server # [    3.019414] systemd[1]: Stopped target Slice Units.
server # [    3.020514] systemd[1]: Stopped target Socket Units.
server # [    3.021947] systemd[1]: Stopped target System Initialization.
server # [    3.023901] systemd[1]: Stopped target Swaps.
server # [    3.024880] systemd[1]: Stopped target Timer Units.
server # [    3.026189] systemd[1]: dbus.socket: Deactivated successfully.
server # [    3.027842] systemd[1]: Closed D-Bus System Message Bus Socket.
server # [    3.029519] systemd[1]: initrd-find-nixos-closure.service: Deactivated successfully.
server # [    3.031641] systemd[1]: Stopped Find NixOS closure.
server # [    3.033742] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio
server # [    3.037239] systemd[1]: Starting rw-sysroot-nix-store.service...
server # [    3.038612] systemd[1]: systemd-sysctl.service: Deactivated successfully.
server # [    3.040355] systemd[1]: Stopped Apply Kernel Variables.
server # [    3.044119] systemd[1]: systemd-modules-load.service: Deactivated successfully.
server # [    3.046127] systemd[1]: Stopped Load Kernel Modules.
server # [    3.051085] systemd[1]: systemd-tmpfiles-setup-sysroot.service: Deactivated successfully.
server # [    3.052926] systemd[1]: Stopped Create Volatile Files and Directories in the Real Root.
server # [    3.055232] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.
server # [    3.057044] systemd[1]: Stopped Create System Files and Directories.
server # [    3.059682] systemd[1]: Stopped target Local File Systems.
server # [    3.061199] systemd[1]: Stopped target Preparation for Local File Systems.
server # [    3.062891] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.
server # [    3.064870] systemd[1]: Stopped Coldplug All udev Devices.
server # [    3.067397] systemd[1]: Stopping Rule-based Manager for Device Events and Files...
server # [    3.069988] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
server # [    3.071467] systemd[1]: Stopped Virtual Console Setup.
server # [    3.077666] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
server # [    3.080597] systemd[1]: Finished rw-sysroot-nix-store.service.
server # [    3.083817] systemd[1]: systemd-udevd.service: Deactivated successfully.
server # [    3.086123] systemd[1]: Stopped Rule-based Manager for Device Events and Files.
server # [    3.091271] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.
server # [    3.092773] systemd[1]: Closed udev Control Socket.
server # [    3.096349] systemd[1]: Starting Cleanup udev Database...
server # [    3.098239] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.
server # [    3.099807] systemd[1]: Stopped Create Static Device Nodes in /dev.
server # [    3.104487] systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.
server # [    3.107357] systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.
server # [    3.110714] systemd[1]: kmod-static-nodes.service: Deactivated successfully.
server # [    3.112180] systemd[1]: Stopped Create List of Static Device Nodes.
server # [    3.116570] systemd[1]: initrd-cleanup.service: Deactivated successfully.
server # [    3.118536] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.
server # [    3.125146] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.
server # [    3.128486] systemd[1]: Finished Cleanup udev Database.
server # [    3.130890] systemd[1]: Reached target Switch Root.
server # [    3.133085] systemd[1]: Starting NixOS Activation...
server # [    3.212526] initrd-nixos-activation-start[543]: booting system configuration /nix/store/75ihfiiy0cf32qyk1a5b1ix637a29j9w-nixos-system-server-test
server # [    3.246927] initrd-nixos-activation-start[543]: running activation script...
server # [    3.489728] initrd-nixos-activation-start[566]: setting up /etc...
server # [    3.647722] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
server # [    3.651081] systemd[1]: Finished NixOS Activation.
server # [    3.654111] systemd[1]: Starting Switch Root...
server # [    3.664709] systemd[1]: Switching root.
server # [    3.951232] systemd-journald[125]: Received SIGTERM from PID 1 (systemd).
server # [    4.032889] NET: Registered PF_VSOCK protocol family
server # [    4.049410] fuse: init (API version 7.45)
server # [    4.076898] systemd[1]: systemd 259.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
server # [    4.082296] systemd[1]: Detected virtualization kvm.
server # [    4.083297] systemd[1]: Detected architecture x86-64.
server # [    4.084329] systemd[1]: Detected first boot.
server # [    4.086611] systemd[1]: Initializing machine ID from random generator.
client # [    3.919438] systemd[1]: Mounting /sysroot/nix/store...
client # [    3.935613] systemd[1]: Mounted /sysroot/nix/store.
client # [    3.936954] systemd[1]: Reached target Initrd File Systems.
client # [    3.939805] systemd[1]: Starting Find NixOS closure...
client # [    3.943651] systemd[1]: Starting Create Volatile Files and Directories in the Real Root...
client # [    3.959910] systemd[1]: Finished Create Volatile Files and Directories in the Real Root.
client # [    3.962326] systemd[1]: sysroot-run-credentials-systemd\x2dtmpfiles\x2dsetup\x2dsysroot.service.mount: Deactivated successfully.
client # [    3.969925] systemd[1]: Finished Find NixOS closure.
client # [    3.972123] systemd[1]: Reached target Initrd Default Target.
client # [    3.974815] systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
client # [    3.988178] systemd[1]: Stopped target Initrd Default Target.
client # [    3.989402] systemd[1]: Stopped target Basic System.
client # [    3.990498] systemd[1]: Stopped target Initrd Root Device.
client # [    3.991651] systemd[1]: Stopped target Path Units.
client # [    3.993283] systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
client # [    3.995175] systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
client # [    3.996765] systemd[1]: Stopped target Slice Units.
client # [    3.998253] systemd[1]: Stopped target Socket Units.
client # [    3.999670] systemd[1]: Stopped target System Initialization.
client # [    4.001559] systemd[1]: Stopped target Swaps.
client # [    4.004485] systemd[1]: Stopped target Timer Units.
client # [    4.006689] systemd[1]: dbus.socket: Deactivated successfully.
client # [    4.008151] systemd[1]: Closed D-Bus System Message Bus Socket.
client # [    4.010176] systemd[1]: initrd-find-nixos-closure.service: Deactivated successfully.
client # [    4.011675] systemd[1]: Stopped Find NixOS closure.
client # [    4.012725] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio
client # [    4.015253] systemd[1]: Starting rw-sysroot-nix-store.service...
client # [    4.017167] systemd[1]: systemd-sysctl.service: Deactivated successfully.
client # [    4.018514] systemd[1]: Stopped Apply Kernel Variables.
client # [    4.021790] systemd[1]: systemd-modules-load.service: Deactivated successfully.
client # [    4.023435] systemd[1]: Stopped Load Kernel Modules.
client # [    4.028672] systemd[1]: systemd-tmpfiles-setup-sysroot.service: Deactivated successfully.
client # [    4.030212] systemd[1]: Stopped Create Volatile Files and Directories in the Real Root.
client # [    4.032332] systemd[1]: systemd-tmpfiles-setup.service: Deactivated successfully.
client # [    4.034148] systemd[1]: Stopped Create System Files and Directories.
client # [    4.036662] systemd[1]: Stopped target Local File Systems.
client # [    4.038115] systemd[1]: Stopped target Preparation for Local File Systems.
client # [    4.039734] systemd[1]: systemd-udev-trigger.service: Deactivated successfully.
client # [    4.041355] systemd[1]: Stopped Coldplug All udev Devices.
client # [    4.043905] systemd[1]: Stopping Rule-based Manager for Device Events and Files...
client # [    4.045585] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client # [    4.047355] systemd[1]: Stopped Virtual Console Setup.
client # [    4.054329] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.
client # [    4.057278] systemd[1]: Finished rw-sysroot-nix-store.service.
client # [    4.060486] systemd[1]: systemd-udevd.service: Deactivated successfully.
client # [    4.062794] systemd[1]: Stopped Rule-based Manager for Device Events and Files.
client # [    4.067419] systemd[1]: initrd-cleanup.service: Deactivated successfully.
client # [    4.069867] systemd[1]: Finished Cleaning Up and Shutting Down Daemons.
client # [    4.075069] systemd[1]: systemd-udevd-control.socket: Deactivated successfully.
client # [    4.077206] systemd[1]: Closed udev Control Socket.
client # [    4.080069] systemd[1]: Starting Cleanup udev Database...
server # [    4.269752] systemd[1]: bpf-restrict-fs: LSM BPF program attached
client # [    4.081397] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.
client # [    4.084188] systemd[1]: Stopped Create Static Device Nodes in /dev.
client # [    4.090091] systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.
client # [    4.091894] systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.
client # [    4.094286] systemd[1]: kmod-static-nodes.service: Deactivated successfully.
client # [    4.096195] systemd[1]: Stopped Create List of Static Device Nodes.
client # [    4.105441] systemd[1]: initrd-udevadm-cleanup-db.service: Deactivated successfully.
client # [    4.108578] systemd[1]: Finished Cleanup udev Database.
client # [    4.111939] systemd[1]: Reached target Switch Root.
client # [    4.114298] systemd[1]: Starting NixOS Activation...
server # [    4.344765] systemd[1]: Applying preset policy.
client # [    4.200422] initrd-nixos-activation-start[521]: booting system configuration /nix/store/p1diw9cjif7854svvjg7syi6fsb18za6-nixos-system-client-test
client # [    4.236301] initrd-nixos-activation-start[521]: running activation script...
server # [    4.605287] systemd[1]: Populated /etc with preset unit settings.
client # [    4.518137] initrd-nixos-activation-start[544]: setting up /etc...
client # [    4.691270] systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
client # [    4.694804] systemd[1]: Finished NixOS Activation.
client # [    4.698119] systemd[1]: Starting Switch Root...
client # [    4.710620] systemd[1]: Switching root.
server # [    4.920229] systemd[1]: initrd-switch-root.service: Deactivated successfully.
server # [    4.922217] systemd[1]: Stopped initrd-switch-root.service.
server # [    4.924868] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
server # [    4.927261] systemd[1]: Created slice Slice /system/getty.
server # [    4.928775] systemd[1]: Created slice User and Session Slice.
server # [    4.930008] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
server # [    4.931548] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
server # [    4.933013] systemd[1]: Expecting device /dev/hvc0...
server # [    4.933975] systemd[1]: Expecting device /dev/ttyS0...
server # [    4.935001] systemd[1]: Reached target Local Encrypted Volumes.
server # [    4.936096] systemd[1]: Stopped target initrd-fs.target.
server # [    4.937103] systemd[1]: Stopped target initrd-root-fs.target.
server # [    4.938172] systemd[1]: Stopped target initrd-switch-root.target.
server # [    4.939350] systemd[1]: Reached target Virtual Machines and Containers.
server # [    4.940583] systemd[1]: Reached target Path Units.
server # [    4.941574] systemd[1]: Reached target Remote File Systems.
server # [    4.942662] systemd[1]: Reached target Slice Units.
server # [    4.943662] systemd[1]: Reached target Swaps.
server # [    4.946616] systemd[1]: Listening on Process Core Dump Socket.
server # [    4.949179] systemd[1]: Listening on Credential Encryption/Decryption.
server # [    4.950646] systemd[1]: Listening on Journal Audit Socket.
server # [    4.951859] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
server # [    4.953309] systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki
server # [    4.955124] systemd[1]: Listening on udev Control Socket.
server # [    4.957856] systemd[1]: Mounting Huge Pages File System...
server # [    4.960642] systemd[1]: Mounting POSIX Message Queue File System...
server # [    4.966538] systemd[1]: Mounting Kernel Debug File System...
server # [    4.972471] systemd[1]: Mounting Kernel Trace File System...
server # [    4.977686] systemd[1]: Starting Create List of Static Device Nodes...
server # [    4.980494] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio
server # [    4.989128] systemd[1]: Starting Load Kernel Module configfs...
client # [    5.002379] systemd-journald[125]: Received SIGTERM from PID 1 (systemd).
server # [    4.990471] systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm
server # [    4.998427] systemd[1]: Starting Load Kernel Module efi_pstore...
server # [    4.999938] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse
server # [    5.010829] systemd[1]: Mounting FUSE Control File System...
server # [    5.013387] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
server # [    5.025117] systemd[1]: Starting Journal Service...
server # [    5.031306] systemd[1]: Starting Load Kernel Modules...
server # [    5.037793] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
server # [    5.042026] systemd[1]: Starting Remount Root and Kernel File Systems...
server # [    5.044899] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
server # [    5.049803] systemd[1]: Starting Coldplug All udev Devices...
server # [    5.054687] systemd[1]: Mounted Huge Pages File System.
server # [    5.056975] systemd[1]: Mounted POSIX Message Queue File System.
server # [    5.060100] systemd[1]: Mounted Kernel Debug File System.
server # [    5.062151] systemd[1]: Mounted Kernel Trace File System.
server # [    5.065897] systemd[1]: Finished Create List of Static Device Nodes.
server # [    5.070120] systemd[1]: Mounted FUSE Control File System.
server # [    5.075029] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
client # [    5.091874] NET: Registered PF_VSOCK protocol family
server # [    5.093327] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
server # [    5.096870] systemd[1]: Finished Load Kernel Module efi_pstore.
client # [    5.110574] fuse: init (API version 7.45)
server # [    5.106775] systemd[1]: modprobe@configfs.service: Deactivated successfully.
server # [    5.109895] systemd[1]: Finished Load Kernel Module configfs.
server # [    5.114628] systemd[1]: Mounting Kernel Configuration File System...
server # [    5.134569] systemd[1]: Mounted Kernel Configuration File System.
client # [    5.142266] systemd[1]: systemd 259.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
client # [    5.148299] systemd[1]: Detected virtualization kvm.
client # [    5.149424] systemd[1]: Detected architecture x86-64.
client # [    5.150577] systemd[1]: Detected first boot.
server # [    5.140021] EXT4-fs (vda): re-mounted d5d77a68-8e04-41fc-a1a1-ee78283bfc9e.
client # [    5.152985] systemd[1]: Initializing machine ID from random generator.
server # [    5.147049] systemd[1]: Finished Remount Root and Kernel File Systems.
server # [    5.150226] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore
server # [    5.152397] loop: module loaded
server # [    5.155659] systemd-journald[758]: Collecting audit messages is enabled.
server # [    5.159371] systemd[1]: Starting Load/Save OS Random Seed...
server # [    5.161503] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
server # [    5.166397] systemd[1]: Finished Load Kernel Modules.
server # [    5.174078] systemd[1]: Starting Firewall...
server # [    5.177558] systemd[1]: Starting Apply Kernel Variables...
server # [    5.208544] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
server # [    5.217887] systemd[1]: Starting Create Static Device Nodes in /dev...
server # [    5.221917] systemd[1]: Finished Load/Save OS Random Seed.
server # [    5.223935] systemd[1]: Reached target First Boot Complete.
server # [    5.231437] systemd[1]: Started Journal Service.
server # [    5.026074] systemd[1]: Queued start job for default target Multi-User System.
server # [    5.029410] systemd[1]: systemd-journald.service: Deactivated successfully.
server # [    5.033686] systemd-modules-load[759]: Inserted module 'loop'
server # [    5.041380] systemd[1]: Starting Flush Journal to Persistent Storage...
server # [    5.063720] systemd[1]: Finished Apply Kernel Variables.
server # [    5.069212] systemd-oomd[760]: No swap; memory pressure usage will be degraded
server # [    5.079400] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
server # [    5.301554] systemd-journald[758]: Received client request to flush runtime journal.
client # [    5.344367] systemd[1]: bpf-restrict-fs: LSM BPF program attached
client # [    5.430642] systemd[1]: Applying preset policy.
server # [    5.228503] systemd[1]: Finished Create Static Device Nodes in /dev.
server # [    5.233414] systemd[1]: Reached target Preparation for Local File Systems.
server # [    5.235486] systemd[1]: Starting Rule-based Manager for Device Events and Files...
server # [    5.238423] systemd-udevd[791]: Using default interface naming scheme 'v259'.
server # [    5.240315] systemd[1]: Finished Flush Journal to Persistent Storage.
server # [    5.277888] systemd[1]: Finished Coldplug All udev Devices.
server # [    5.303232] systemd[1]: Started Rule-based Manager for Device Events and Files.
client # [    5.695897] systemd[1]: Populated /etc with preset unit settings.
server # [    5.507139] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.
server # [    5.539376] systemd[1]: Condition check resulted in /dev/ttyS0 being skipped.
server # [    5.564780] (udev-worker)[839]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
server # [    5.568599] (udev-worker)[839]: Network interface NamePolicy= disabled on kernel command line.
server # [    5.574531] (udev-worker)[837]: Network interface NamePolicy= disabled on kernel command line.
server # [    5.712724] systemd[1]: Mounting /run/wrappers...
server # [    5.730512] systemd[1]: Finished Firewall.
server # [    5.744558] systemd[1]: Mounted /run/wrappers.
server # [    5.746628] systemd[1]: Reached target Local File Systems.
server # [    5.750205] systemd[1]: Listening on Boot Entries Service Socket.
server # [    5.753221] systemd[1]: Starting register-nix-paths.service...
server # [    5.756627] systemd[1]: Starting Create SUID/SGID Wrappers...
server # [    5.758324] systemd[1]: Update Boot Loader Random Seed skipped, no trigger condition checks were met.
server # [    5.762315] systemd[1]: Starting Save Transient machine-id to Disk...
server # [    5.764738] systemd[1]: Starting Create System Files and Directories...
client # [    6.019185] systemd[1]: initrd-switch-root.service: Deactivated successfully.
client # [    6.021662] systemd[1]: Stopped initrd-switch-root.service.
client # [    6.025031] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
client # [    6.028256] systemd[1]: Created slice Slice /system/getty.
server # [    5.807453] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
client # [    6.030153] systemd[1]: Created slice User and Session Slice.
server # [    6.019111] mousedev: PS/2 mouse device common for all mice
client # [    6.031721] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client # [    6.033824] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
server # [    5.811914] systemd[1]: Finished Save Transient machine-id to Disk.
client # [    6.035391] systemd[1]: Expecting device /dev/hvc0...
client # [    6.036483] systemd[1]: Expecting device /dev/ttyS0...
client # [    6.037643] systemd[1]: Reached target Local Encrypted Volumes.
client # [    6.038864] systemd[1]: Stopped target initrd-fs.target.
client # [    6.040006] systemd[1]: Stopped target initrd-root-fs.target.
client # [    6.041208] systemd[1]: Stopped target initrd-switch-root.target.
client # [    6.042492] systemd[1]: Reached target Virtual Machines and Containers.
client # [    6.043833] systemd[1]: Reached target Path Units.
client # [    6.044913] systemd[1]: Reached target Remote File Systems.
client # [    6.046144] systemd[1]: Reached target Slice Units.
client # [    6.047230] systemd[1]: Reached target Swaps.
server # [    6.036700] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
client # [    6.050392] systemd[1]: Listening on Process Core Dump Socket.
client # [    6.053149] systemd[1]: Listening on Credential Encryption/Decryption.
client # [    6.054781] systemd[1]: Listening on Journal Audit Socket.
client # [    6.056135] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
client # [    6.057682] systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki
client # [    6.059696] systemd[1]: Listening on udev Control Socket.
client # [    6.062603] systemd[1]: Mounting Huge Pages File System...
client # [    6.065528] systemd[1]: Mounting POSIX Message Queue File System...
server # [    5.847941] systemd[1]: Finished Create System Files and Directories.
client # [    6.071439] systemd[1]: Mounting Kernel Debug File System...
server # [    5.853269] systemd[1]: Starting Rebuild Journal Catalog...
server # [    5.855677] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
client # [    6.078677] systemd[1]: Mounting Kernel Trace File System...
client # [    6.082371] systemd[1]: Starting Create List of Static Device Nodes...
client # [    6.084568] systemd[1]: Load Kernel Module 9pnet_virtio skipped, unmet condition check ConditionKernelModuleLoaded=!9pnet_virtio
client # [    6.096178] systemd[1]: Starting Load Kernel Module configfs...
client # [    6.097865] systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm
server # [    6.098303] ACPI: button: Power Button [PWRF]
client # [    6.114271] systemd[1]: Starting Load Kernel Module efi_pstore...
server # [    5.897557] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
client # [    6.119277] systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse
client # [    6.125864] systemd[1]: Mounting FUSE Control File System...
client # [    6.128832] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
client # [    6.138822] systemd[1]: Starting Journal Service...
client # [    6.142918] systemd[1]: Starting Load Kernel Modules...
client # [    6.153377] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
client # [    6.160537] systemd[1]: Starting Remount Root and Kernel File Systems...
server # [    5.940731] systemd[1]: Finished Rebuild Journal Catalog.
client # [    6.164166] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
server # [    6.152704] rtc_cmos 00:05: RTC can wake from S4
server # [    5.946280] systemd[1]: Starting Update is Completed...
client # [    6.174483] systemd[1]: Starting Coldplug All udev Devices...
client # [    6.180465] systemd[1]: Mounted Huge Pages File System.
client # [    6.183325] systemd[1]: Mounted POSIX Message Queue File System.
client # [    6.185745] systemd[1]: Mounted Kernel Debug File System.
client # [    6.188677] systemd[1]: Mounted Kernel Trace File System.
client # [    6.192697] systemd[1]: Finished Create List of Static Device Nodes.
client # [    6.196693] systemd[1]: Mounted FUSE Control File System.
server # [    6.186952] parport_pc 00:03: reported by Plug and Play ACPI
server # [    5.980921] systemd[1]: Finished Update is Completed.
client # [    6.203374] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
server # [    6.204446] rtc_cmos 00:05: registered as rtc0
server # [    6.209962] Floppy drive(s): fd0 is 2.88M AMI BIOS
client # [    6.230031] systemd[1]: modprobe@configfs.service: Deactivated successfully.
client # [    6.233580] systemd[1]: Finished Load Kernel Module configfs.
server # [    6.222428] rtc_cmos 00:05: setting system clock to 2026-04-12T12:58:08 UTC (1775998688)
client # [    6.238706] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
client # [    6.243144] systemd[1]: Finished Load Kernel Module efi_pstore.
server # [    6.231385] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
client # [    6.248951] systemd[1]: Mounting Kernel Configuration File System...
client # [    6.255896] EXT4-fs (vda): re-mounted 6970d4e1-e789-4b1c-b557-08fa0308bd49.
server # [    6.245396] FDC 0 is a S82078B
client # [    6.269631] systemd[1]: Mounted Kernel Configuration File System.
client # [    6.273531] systemd[1]: Finished Remount Root and Kernel File Systems.
client # [    6.275421] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore
client # [    6.279027] loop: module loaded
client # [    6.281885] systemd[1]: Starting Load/Save OS Random Seed...
server # [    6.270264] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
client # [    6.284141] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-uki
client # [    6.295254] systemd[1]: Finished Load Kernel Modules.
client # [    6.300748] systemd[1]: Starting Firewall...
client # [    6.302427] systemd-journald[736]: Collecting audit messages is enabled.
server # [    6.292279] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
client # [    6.307395] systemd[1]: Starting Apply Kernel Variables...
server # [    6.300714] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
client # [    6.347847] systemd[1]: Finished Load/Save OS Random Seed.
client # [    6.349863] systemd[1]: Reached target First Boot Complete.
client # [    6.369707] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
server # [    6.341411] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
client # [    6.374422] systemd[1]: Starting Create Static Device Nodes in /dev...
client # [    6.384253] systemd[1]: Started Journal Service.
client # [    6.187576] systemd[1]: Queued start job for default target Multi-User System.
server # [    6.175546] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
client # [    6.195882] systemd[1]: systemd-journald.service: Deactivated successfully.
server # [    6.177236] systemd[1]: Finished Create SUID/SGID Wrappers.
client # [    6.199589] systemd-modules-load[737]: Inserted module 'loop'
server # [    6.357881] Console: switching to colour dummy device 80x25
server # [    6.360443] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
client # [    6.207359] systemd[1]: Starting Flush Journal to Persistent Storage...
client # [    6.210725] systemd[1]: Finished Apply Kernel Variables.
server # [    6.411754] [drm] Found bochs VGA, ID 0xb0c5.
server # [    6.411756] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
client # [    6.222862] systemd-oomd[738]: No swap; memory pressure usage will be degraded
server # [    6.415890] bochs-drm 0000:00:02.0: [drm] Registered 1 planes with drm panic
server # [    6.429262] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
client # [    6.242176] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
server # [    6.433452] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
server # [    6.435331] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
client # [    6.473111] systemd-journald[736]: Received client request to flush runtime journal.
server # [    6.341545] systemd[1]: Finished register-nix-paths.service.
server # [    6.343271] systemd[1]: Reached target System Initialization.
server # [    6.345399] systemd[1]: Started Discard unused filesystem blocks once a week.
server # [    6.348162] systemd[1]: Started Daily Cleanup of Temporary Directories.
server # [    6.350214] systemd[1]: Reached target Timer Units.
server # [    6.352756] systemd[1]: Listening on D-Bus System Message Bus Socket.
server # [    6.356146] systemd[1]: Listening on Nix Daemon Socket.
server # [    6.357376] systemd[1]: Listening on Hostname Service Socket.
server # [    6.361608] systemd[1]: Reached target Socket Units.
server # [    6.363798] systemd[1]: Reached target Basic System.
server # [    6.369116] systemd[1]: Started backdoor.service.
server # [    6.372796] systemd[1]: Starting Import lastlog data into lastlog2 database...
client # [    6.399396] systemd[1]: Finished Create Static Device Nodes in /dev.
server # [    6.379218] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
client # [    6.405693] systemd[1]: Reached target Preparation for Local File Systems.
client # [    6.408906] systemd[1]: Starting Rule-based Manager for Device Events and Files...
client # [    6.412048] systemd-udevd[773]: Using default interface naming scheme 'v259'.
client # [    6.415109] systemd[1]: Finished Flush Journal to Persistent Storage.
server # [    6.480152] fbcon: bochs-drmdrmfb (fb0) is primary device
server # [    6.615595] Console: switching to colour frame buffer device 160x50
server # [    6.635641] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
server # [    6.383834] systemd[1]: Starting Post-Boot Actions...
server # [    6.429472] systemd[1]: Started Reset console on configuration changes.
server # [    6.432439] systemd[1]: Starting resolvconf update...
client # [    6.454345] systemd[1]: Finished Coldplug All udev Devices.
server # [    6.439337] systemd[1]: Starting D-Bus System Message Bus...
server # [    6.444191] systemd[1]: Starting Virtual Console Setup...
client # [    6.480654] systemd[1]: Started Rule-based Manager for Device Events and Files.
server # [    6.484709] systemd[1]: Finished Post-Boot Actions.
server # [    6.522288] systemd[1]: Started Name Service Cache Daemon (nsncd).
server # [    6.525259] systemd[1]: Reached target Host and Network Name Lookups.
server # connecting to host...
server # [    6.531422] systemd[1]: Reached target User and Group Name Lookups.
server # [    6.742734] ppdev: user-space parallel port driver
server # [    6.535278] nsncd[997]: Apr 12 12:58:09.006 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
server # [    6.542525] systemd[1]: Starting User Login Management...
server # [    6.546377] systemd[1]: Finished Import lastlog data into lastlog2 database.
server: Guest shell says: b'Spawning backdoor root shell...\n'
server: connected to guest root shell
server # [    6.568292] dbus-daemon[1001]: dbus[1001]: Unknown username "systemd-timesync" in message bus configuration file
server: (connecting took 7.28 seconds)
server: (finished: waiting for the VM to finish booting, in 7.28 seconds)
server # [    6.610095] systemd[1]: Started D-Bus System Message Bus.
server # [    6.637058] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
server # [    6.640115] systemd[1]: Stopped Virtual Console Setup.
server # [    6.646372] systemd[1]: Starting Virtual Console Setup...
server # [    6.651207] systemd[1]: Stopped target Host and Network Name Lookups.
server # [    6.652755] systemd[1]: Stopping Host and Network Name Lookups...
server # [    6.655227] systemd[1]: Stopped target User and Group Name Lookups.
server # [    6.658897] systemd[1]: Stopping User and Group Name Lookups...
server # [    6.662252] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
server # [    6.667318] systemd[1]: nscd.service: Deactivated successfully.
server # [    6.671155] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
server # [    6.677145] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
client # [    6.738705] systemd[1]: Condition check resulted in /dev/hvc0 being skipped.
server # [    6.723670] systemd-logind[1014]: New seat seat0.
server # [    6.728078] systemd-logind[1014]: Watching system buttons on /dev/input/event2 (Power Button)
server # [    6.733109] systemd-logind[1014]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
server # [    6.736568] systemd-logind[1014]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
server # [    6.741686] systemd[1]: Started User Login Management.
server # [    6.744658] systemd[1]: Starting linger-users.service...
client # [    6.769678] systemd[1]: Condition check resulted in /dev/ttyS0 being skipped.
server # [    6.757542] systemd[1]: Started Name Service Cache Daemon (nsncd).
server # [    6.760457] systemd[1]: Reached target Host and Network Name Lookups.
server # [    6.762857] nsncd[1071]: Apr 12 12:58:09.247 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
server # [    6.769178] systemd[1]: Reached target User and Group Name Lookups.
client # [    6.798698] (udev-worker)[816]: Network interface NamePolicy= disabled on kernel command line.
client # [    6.801504] (udev-worker)[823]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
server # [    6.785277] systemd[1]: Finished resolvconf update.
client # [    6.805478] (udev-worker)[823]: Network interface NamePolicy= disabled on kernel command line.
server # [    6.786879] systemd[1]: Reached target Preparation for Network.
server # [    6.791299] systemd[1]: Starting DHCP Client...
server # [    6.793788] systemd[1]: Starting Extra networking commands....
client # [    6.820959] systemd[1]: Mounting /run/wrappers...
server # [    6.810484] systemd[1]: linger-users.service: Deactivated successfully.
server # [    6.814393] systemd[1]: Finished linger-users.service.
server # [    6.828267] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
server # [    6.832163] systemd[1]: Stopped Virtual Console Setup.
client # [    6.852715] systemd[1]: Mounted /run/wrappers.
client # [    6.854357] systemd[1]: Reached target Local File Systems.
client # [    6.857442] systemd[1]: Listening on Boot Entries Service Socket.
server # [    6.838097] systemd[1]: Starting Virtual Console Setup...
client # [    6.861809] systemd[1]: Starting register-nix-paths.service...
client # [    6.864147] systemd[1]: Starting Create SUID/SGID Wrappers...
client # [    6.866865] systemd[1]: Update Boot Loader Random Seed skipped, no trigger condition checks were met.
client # [    6.870760] systemd[1]: Starting Save Transient machine-id to Disk...
client # [    6.874692] systemd[1]: Starting Create System Files and Directories...
client # [    6.927914] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
client # [    6.934296] systemd[1]: Finished Save Transient machine-id to Disk.
client # [    6.983367] systemd[1]: Finished Create System Files and Directories.
client # [    6.988395] systemd[1]: Starting Rebuild Journal Catalog...
client # [    6.991737] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
server # [    6.982091] systemd[1]: Finished Extra networking commands..
server # [    6.983301] systemd[1]: Reached target Network.
server # [    6.999840] systemd[1]: Starting Permit User Sessions...
client # [    7.045343] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
server # [    7.039576] dhcpcd[1114]: dhcpcd-10.3.1 starting
server # [    7.044826] systemd[1]: Finished Permit User Sessions.
server # [    7.050303] systemd[1]: Started Getty on tty1.
server # [    7.053207] systemd[1]: Reached target Login Prompts.
server # [    7.061116] dhcpcd[1159]: dev: loaded udev
server # [    7.284511] kvm_amd: TSC scaling supported
client # [    7.094731] systemd[1]: Finished Rebuild Journal Catalog.
server # [    7.285410] kvm_amd: Nested Virtualization enabled
server # [    7.286722] kvm_amd: Nested Paging enabled
server # [    7.287752] kvm_amd: LBR virtualization supported
client # [    7.098324] systemd[1]: Starting Update is Completed...
server # [    7.288986] kvm_amd: Virtual VMLOAD VMSAVE supported
server # [    7.290191] kvm_amd: Virtual GIF supported
server # [    7.295577] 8021q: 802.1Q VLAN Support v1.8
client # [    7.107140] systemd[1]: Finished Firewall.
client # [    7.141700] systemd[1]: Finished Update is Completed.
server # [    7.124741] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
server # [    7.351515] EDAC MC: Ver: 3.0.0
server # [    7.409424] cfg80211: Loading compiled-in X.509 certificates for regulatory database
server # [    7.429515] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
server # [    7.430487] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
server # [    7.433851] faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2
server # [    7.435064] cfg80211: failed to load regulatory.db
client # [    7.459951] mousedev: PS/2 mouse device common for all mice
client # [    7.473454] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
server # [    7.473556] 8021q: adding VLAN 0 to HW filter on device eth0
server # [    7.264985] dhcpcd[1159]: eth0: waiting for carrier
server # [    7.266609] dhcpcd[1159]: eth0: carrier acquired
server # [    7.273359] dhcpcd[1159]: DUID 00:01:00:01:31:6e:53:61:52:54:00:12:34:56
server # [    7.275139] dhcpcd[1159]: eth0: IAID 00:12:34:56
server # [    7.276425] dhcpcd[1159]: eth0: adding address fe80::5054:ff:fe12:3456
server # [    7.287870] systemd[1]: Finished Virtual Console Setup.
client # [    7.515885] ACPI: button: Power Button [PWRF]
client # [    7.332123] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
client # [    7.334259] systemd[1]: Finished Create SUID/SGID Wrappers.
client # [    7.538890] rtc_cmos 00:05: RTC can wake from S4
client # [    7.548415] parport_pc 00:03: reported by Plug and Play ACPI
client # [    7.551244] rtc_cmos 00:05: registered as rtc0
client # [    7.558771] Floppy drive(s): fd0 is 2.88M AMI BIOS
client # [    7.562299] rtc_cmos 00:05: setting system clock to 2026-04-12T12:58:10 UTC (1775998690)
client # [    7.568279] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
client # [    7.582284] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
client # [    7.591611] FDC 0 is a S82078B
client # [    7.636640] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
client # [    7.477180] systemd[1]: Finished register-nix-paths.service.
client # [    7.479180] systemd[1]: Reached target System Initialization.
client # [    7.481198] systemd[1]: Started Discard unused filesystem blocks once a week.
client # [    7.482646] systemd[1]: Started Daily Cleanup of Temporary Directories.
client # [    7.485277] systemd[1]: Reached target Timer Units.
client # [    7.487147] systemd[1]: Listening on D-Bus System Message Bus Socket.
client # [    7.489089] systemd[1]: Listening on Nix Daemon Socket.
client # [    7.491269] systemd[1]: Listening on Hostname Service Socket.
client # [    7.496821] systemd[1]: Reached target Socket Units.
client # [    7.497916] systemd[1]: Reached target Basic System.
client # [    7.500100] systemd[1]: Started backdoor.service.
client # [    7.503875] systemd[1]: Starting Import lastlog data into lastlog2 database...
client # [    7.652930] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
client # [    7.652963] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
client # [    7.676872] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
client # [    7.724819] Console: switching to colour dummy device 80x25
client # [    7.747590] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
client # [    7.747904] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
client # [    7.769363] [drm] Found bochs VGA, ID 0xb0c5.
client # [    7.769364] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
client # [    7.570498] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
client # [    7.572892] systemd[1]: Starting Post-Boot Actions...
client # [    7.577289] systemd[1]: Started Reset console on configuration changes.
client # [    7.582398] systemd[1]: Starting resolvconf update...
client # [    7.586850] systemd[1]: Starting D-Bus System Message Bus...
client # [    7.820785] bochs-drm 0000:00:02.0: [drm] Registered 1 planes with drm panic
client # [    7.622087] systemd[1]: Finished Post-Boot Actions.
client # connecting to host...
client # [    7.649270] systemd[1]: Started Name Service Cache Daemon (nsncd).
client # [    7.653941] systemd[1]: Reached target Host and Network Name Lookups.
client # [    7.656797] nsncd[973]: Apr 12 12:58:10.787 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
client # [    7.662749] systemd[1]: Reached target User and Group Name Lookups.
client # [    7.664925] systemd[1]: Starting User Login Management...
client # [    7.672331] systemd[1]: Finished Import lastlog data into lastlog2 database.
client # [    7.886817] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
client # [    7.691509] dbus-daemon[977]: dbus[977]: Unknown username "systemd-timesync" in message bus configuration file
client # [    7.724785] systemd[1]: Started D-Bus System Message Bus.
client # [    7.741297] systemd[1]: Starting Virtual Console Setup...
client # [    7.751958] systemd[1]: Stopped target Host and Network Name Lookups.
client # [    7.753806] systemd[1]: Stopping Host and Network Name Lookups...
client # [    7.759158] systemd[1]: Stopped target User and Group Name Lookups.
client # [    7.762297] systemd[1]: Stopping User and Group Name Lookups...
client # [    7.764117] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
client # [    7.765565] systemd[1]: nscd.service: Deactivated successfully.
client # [    7.768213] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
client # [    7.770584] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
client # [    7.801311] systemd-logind[1000]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
client # [    7.805387] systemd-logind[1000]: New seat seat0.
client # [    7.809805] systemd[1]: Started User Login Management.
client # [    7.813831] systemd[1]: Starting linger-users.service...
server: (finished: waiting for unit network.target, in 8.49 seconds)
server: must succeed: systemctl start network-online.target
client # [    7.837156] systemd[1]: Started Name Service Cache Daemon (nsncd).
client # [    7.840374] nsncd[1041]: Apr 12 12:58:10.975 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
client # [    7.847169] systemd[1]: Reached target Host and Network Name Lookups.
client # [    7.849313] systemd[1]: Reached target User and Group Name Lookups.
client # [    7.854265] systemd-logind[1000]: Watching system buttons on /dev/input/event2 (Power Button)
client # [    7.872290] systemd[1]: Finished resolvconf update.
client # [    7.873355] systemd[1]: Reached target Preparation for Network.
client # [    7.877198] systemd[1]: Starting DHCP Client...
client # [    7.881479] systemd[1]: Starting Extra networking commands....
client # [    7.884710] systemd[1]: linger-users.service: Deactivated successfully.
client # [    7.885958] systemd[1]: Finished linger-users.service.
client # [    8.059009] fbcon: bochs-drmdrmfb (fb0) is primary device
client # [    8.137460] ppdev: user-space parallel port driver
client # [    8.167708] Console: switching to colour frame buffer device 160x50
client # [    8.230985] 8021q: 802.1Q VLAN Support v1.8
client # [    8.243812] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
client # [    8.012348] dhcpcd[1076]: dhcpcd-10.3.1 starting
client # [    8.050328] dhcpcd[1081]: dev: loaded udev
client # [    8.055490] systemd-logind[1000]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
client # [    8.060356] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client # [    8.063738] systemd[1]: Stopped Virtual Console Setup.
client # [    8.066577] systemd[1]: Starting Virtual Console Setup...
client # [    8.124130] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
client # [    8.146986] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client # [    8.150617] systemd[1]: Stopped Virtual Console Setup.
client # [    8.163221] systemd[1]: Starting Virtual Console Setup...
client # [    8.368681] cfg80211: Loading compiled-in X.509 certificates for regulatory database
client # [    8.387414] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
client # [    8.388328] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
client # [    8.391796] faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2
client # [    8.392901] cfg80211: failed to load regulatory.db
client # [    8.260440] dhcpcd[1118]: /nix/store/hksp94ksh5qkwr97iv9knmipw970fm89-openresolv-3.17.0/sbin/.resolvconf-wrapped: line 1221: kill: (1087) - Operation not permitted
client # [    8.262981] dhcpcd[1118]: clearing stale lock pid 1087
client # [    8.272101] dhcpcd[1118]: /nix/store/hksp94ksh5qkwr97iv9knmipw970fm89-openresolv-3.17.0/sbin/.resolvconf-wrapped: line 1202: /run/resolvconf/lock/pid: No such file or directory
client # [    8.281604] systemd[1]: Finished Extra networking commands..
client # [    8.283256] systemd[1]: Reached target Network.
client # [    8.286869] systemd[1]: Starting Permit User Sessions...
client # [    8.494497] 8021q: adding VLAN 0 to HW filter on device eth0
client # [    8.294761] dhcpcd[1081]: eth0: waiting for carrier
client # [    8.297524] dhcpcd[1081]: libudev: received NULL device
client # [    8.299313] dhcpcd[1081]: libudev: received NULL device
client # [    8.301517] dhcpcd[1081]: eth0: carrier acquired
client # [    8.308582] dhcpcd[1081]: DUID 00:01:00:01:31:6e:53:63:52:54:00:12:34:56
client # [    8.309922] dhcpcd[1081]: eth0: IAID 00:12:34:56
client # [    8.311370] dhcpcd[1081]: eth0: adding address fe80::5054:ff:fe12:3456
client # [    8.520992] kvm_amd: TSC scaling supported
client # [    8.521665] kvm_amd: Nested Virtualization enabled
client # [    8.522431] kvm_amd: Nested Paging enabled
client # [    8.522959] kvm_amd: LBR virtualization supported
client # [    8.524285] kvm_amd: Virtual VMLOAD VMSAVE supported
client # [    8.524914] kvm_amd: Virtual GIF supported
client # [    8.330445] systemd[1]: Finished Permit User Sessions.
client # [    8.333838] systemd[1]: Started Getty on tty1.
client # [    8.335162] systemd[1]: Reached target Login Prompts.
client # [    8.563211] EDAC MC: Ver: 3.0.0
client # [    8.467908] systemd[1]: Finished Virtual Console Setup.
server # [    8.580514] dhcpcd[1159]: eth0: soliciting a DHCP lease
server # [    8.801415] NET: Registered PF_PACKET protocol family
server # [    8.596078] dhcpcd[1159]: eth0: offered 10.0.2.15 from 10.0.2.2
server # [    8.598179] dhcpcd[1159]: eth0: probing address 10.0.2.15/24
client # [    8.647692] dhcpcd[1081]: eth0: soliciting a DHCP lease
client # [    8.861383] NET: Registered PF_PACKET protocol family
client # [    8.663381] dhcpcd[1081]: eth0: offered 10.0.2.15 from 10.0.2.2
client # [    8.665180] dhcpcd[1081]: eth0: probing address 10.0.2.15/24
server # [    8.750565] dhcpcd[1159]: eth0: soliciting an IPv6 router
server # [    8.752114] dhcpcd[1159]: eth0: Router Advertisement from fe80::2
server # [    8.753369] dhcpcd[1159]: eth0: adding address fec0::5054:ff:fe12:3456/64
server # [    8.754694] dhcpcd[1159]: eth0: adding route to fec0::/64
server # [    8.755943] dhcpcd[1159]: eth0: adding default route via fe80::2
client # [    9.626823] dhcpcd[1081]: eth0: soliciting an IPv6 router
client # [    9.628548] dhcpcd[1081]: eth0: Router Advertisement from fe80::2
client # [    9.629776] dhcpcd[1081]: eth0: adding address fec0::5054:ff:fe12:3456/64
client # [    9.631143] dhcpcd[1081]: eth0: adding route to fec0::/64
client # [    9.632258] dhcpcd[1081]: eth0: adding default route via fe80::2
client # [   13.925894] dhcpcd[1081]: eth0: leased 10.0.2.15 for 86400 seconds
client # [   13.927221] dhcpcd[1081]: eth0: adding route to 10.0.2.0/24
client # [   13.928371] dhcpcd[1081]: eth0: adding default route via 10.0.2.2
client # [   13.988324] systemd[1]: Started DHCP Client.
client # [   13.990733] systemd[1]: Reached target Multi-User System.
client # [   13.992261] systemd[1]: Startup finished in 692ms (kernel) + 4.160s (initrd) + 9.136s (userspace) = 13.990s.
server # [   14.027696] dhcpcd[1159]: eth0: leased 10.0.2.15 for 86400 seconds
server # [   14.028983] dhcpcd[1159]: eth0: adding route to 10.0.2.0/24
server # [   14.030234] dhcpcd[1159]: eth0: adding default route via 10.0.2.2
server # [   14.090182] systemd[1]: Started DHCP Client.
server # [   14.092809] systemd[1]: Reached target Multi-User System.
server # [   14.095221] systemd[1]: Reached target Network is Online.
server # [   14.097284] systemd[1]: Startup finished in 687ms (kernel) + 3.103s (initrd) + 10.303s (userspace) = 14.094s.
server: (finished: must succeed: systemctl start network-online.target, in 6.29 seconds)
server: waiting for unit network-online.target
server: (finished: waiting for unit network-online.target, in 0.05 seconds)
client: must succeed: systemctl start network-online.target
client: waiting for the VM to finish booting
client: Guest shell says: b'Spawning backdoor root shell...\n'
client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
client # [   14.193830] systemd[1]: Reached target Network is Online.
client: (finished: must succeed: systemctl start network-online.target, in 0.02 seconds)
client: waiting for unit network-online.target
client: (finished: waiting for unit network-online.target, in 0.06 seconds)
client: must succeed: ip a
client: (finished: must succeed: ip a, in 0.02 seconds)
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
    altname enp0s3
    altname ens3
    altname enx525400123456
    inet 10.0.2.15/24 brd 10.0.2.255 scope global dynamic noprefixroute eth0
       valid_lft 86400sec preferred_lft 75600sec
    inet6 fec0::2566:9b5a:7696:53bb/64 scope site temporary dynamic
       valid_lft 86396sec preferred_lft 14396sec
    inet6 fec0::5054:ff:fe12:3456/64 scope site dynamic mngtmpaddr noprefixroute
       valid_lft 86396sec preferred_lft 14396sec
    inet6 fe80::5054:ff:fe12:3456/64 scope link
       valid_lft forever preferred_lft forever
3: eth1: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff

client: must succeed: ip route
client: (finished: must succeed: ip route, in 0.02 seconds)
default via 10.0.2.2 dev eth0 proto dhcp src 10.0.2.15 metric 1002
10.0.2.0/24 dev eth0 proto dhcp scope link src 10.0.2.15 metric 1002

client: must succeed: ip -6 route
client: (finished: must succeed: ip -6 route, in 0.01 seconds)
fe80::/64 dev eth0 proto kernel metric 256 pref medium
fec0::/64 dev eth0 proto ra metric 1002 expires 86395sec pref medium
default via fe80::2 dev eth0 proto ra metric 1002 expires 1795sec pref medium

client: must succeed: cat /etc/hosts
client: (finished: must succeed: cat /etc/hosts, in 0.02 seconds)
127.0.0.1 localhost
::1 localhost
127.0.0.2 client
192.168.1.1 client
2001:db8:1::1 client
192.168.1.2 server
2001:db8:1::2 server

client: must succeed: getent ahosts server
client: (finished: must succeed: getent ahosts server, in 0.02 seconds)
192.168.1.2     STREAM server
192.168.1.2     DGRAM
192.168.1.2     RAW
2001:db8:1::2   STREAM
2001:db8:1::2   DGRAM
2001:db8:1::2   RAW

client: must succeed: ping -c 1 server
client: output: PING server (192.168.1.2) 56(84) bytes of data.
From _gateway (10.0.2.2) icmp_seq=1 Destination Net Unreachable

--- server ping statistics ---
1 packets transmitted, 0 received, +1 errors, 100% packet loss, time 0ms

!!! Traceback (most recent call last):
!!!   File "<string>", line 14, in <module>
!!!     print(client.succeed("ping -c 1 server"))
!!!
!!! RequestedAssertionFailed: command `ping -c 1 server` failed (exit code 1)
cleanup
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 13)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)
error: build of '/nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv' on 'ssh://tomfitzhenry@build-box.nix-community.org' failed: Cannot build '/nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xx0xsfqv2dh54dkp3qd87xxx2xbdp3w6-vm-test-run-simple
       Last 25 log lines:
       >
       > client: must succeed: ping -c 1 server
       > client: output: PING server (192.168.1.2) 56(84) bytes of data.
       > From _gateway (10.0.2.2) icmp_seq=1 Destination Net Unreachable
       >
       > --- server ping statistics ---
       > 1 packets transmitted, 0 received, +1 errors, 100% packet loss, time 0ms
       >
       >
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 14, in <module>
       > !!!     print(client.succeed("ping -c 1 server"))
       > !!!
       > !!! RequestedAssertionFailed: command `ping -c 1 server` failed (exit code 1)
       > cleanup
       > kill QemuMachine (pid 12)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
       > vde_switch: EOF data port: Interrupted system call
       > kill QemuMachine (pid 13)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
       > vde_switch: EOF data port: Interrupted system call
       > kill vlan (pid 7)
       > vde_switch: EOF on stdin, cleaning up and exiting
       > vde_switch: Caught signal 15, cleaning up and exiting
       > (finished: cleanup, in 0.01 seconds)
       For full logs, run:
         nix log /nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv
error: Cannot build '/nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xx0xsfqv2dh54dkp3qd87xxx2xbdp3w6-vm-test-run-simple
       Last 25 log lines:
       >
       > client: must succeed: ping -c 1 server
       > client: output: PING server (192.168.1.2) 56(84) bytes of data.
       > From _gateway (10.0.2.2) icmp_seq=1 Destination Net Unreachable
       >
       > --- server ping statistics ---
       > 1 packets transmitted, 0 received, +1 errors, 100% packet loss, time 0ms
       >
       >
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 14, in <module>
       > !!!     print(client.succeed("ping -c 1 server"))
       > !!!
       > !!! RequestedAssertionFailed: command `ping -c 1 server` failed (exit code 1)
       > cleanup
       > kill QemuMachine (pid 12)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
       > vde_switch: EOF data port: Interrupted system call
       > kill QemuMachine (pid 13)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
       > vde_switch: EOF data port: Interrupted system call
       > kill vlan (pid 7)
       > vde_switch: EOF on stdin, cleaning up and exiting
       > vde_switch: Caught signal 15, cleaning up and exiting
       > (finished: cleanup, in 0.01 seconds)
       For full logs, run:
         nix-store -l /nix/store/rwgi076jccn2afn74izajcmi2xkxwchy-vm-test-run-simple.drv
