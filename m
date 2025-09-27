From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Sat, 27 Sep 2025 17:55:11 +0000
Message-ID: <430883.c3341948120@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3341948120
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp
Here are the kernel logs from the current boot (which had the issue).\
`journalctl -b 0 -k`

Kernel Logs
```
sep 27 13:50:35 glados kernel: Linux version 6.16.8 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Fri Sep 19 14:37:39 UTC 2025
sep 27 13:50:35 glados kernel: Command line: initrd=\EFI\nixos\8qh8152i0rrjmxm420w0gn8xdkksgsbk-initrd-linux-6.16.8-initrd.efi init=/nix/store/2yn6czls3csrihgd91bpi1qx9fbflh2f-nixos-system-glados-25.05.20250923.d1d8831/init amd_pstate=active amdgpu.dcdebugmask=0x10 amdgpu.gpu_recovery=1 boot.shell_on_fail splash quiet rd.systemd.show_status=auto udev.log_priority=3 root=fstab splash loglevel=3 lsm=landlock,yama,bpf
sep 27 13:50:35 glados kernel: x86/split lock detection: #DB: warning on user-space bus_locks
sep 27 13:50:35 glados kernel: BIOS-provided physical RAM map:
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000000000000-0x000000000009efff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x000000000009f000-0x00000000000fffff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000000100000-0x0000000009afffff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000009b00000-0x0000000009dfffff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000009e00000-0x0000000009efffff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000009f00000-0x0000000009f3bfff] ACPI NVS
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000009f3c000-0x000000007094dfff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x000000007094e000-0x0000000072b4dfff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000072b4e000-0x0000000072b66fff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000072b67000-0x0000000072b6cfff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000072b6d000-0x0000000072b6efff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000072b6f000-0x0000000072b6ffff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000072b70000-0x0000000076d7efff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000076d7f000-0x000000007977efff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x000000007977f000-0x0000000079f7efff] ACPI NVS
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000079f7f000-0x0000000079ffefff] ACPI data
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000079fff000-0x0000000079ffffff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x000000007a000000-0x000000007bffffff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x000000007d675000-0x00000000ffffffff] reserved
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x0000000100000000-0x000000185e17ffff] usable
sep 27 13:50:35 glados kernel: BIOS-e820: [mem 0x000000185e180000-0x00000018a01fffff] reserved
sep 27 13:50:35 glados kernel: NX (Execute Disable) protection: active
sep 27 13:50:35 glados kernel: APIC: Static calls initialized
sep 27 13:50:35 glados kernel: efi: EFI v2.9 by INSYDE Corp.
sep 27 13:50:35 glados kernel: efi: ACPI=0x79ffe000 ACPI 2.0=0x79ffe014 TPMFinalLog=0x79f3e000 SMBIOS=0x77e74000 SMBIOS 3.0=0x77e71000 MEMATTR=0x68d81018 ESRT=0x734fcd18 RNG=0x79f92f18 INITRD=0x68d83398 TPMEventLog=0x79f86018 
sep 27 13:50:35 glados kernel: random: crng init done
sep 27 13:50:35 glados kernel: efi: Remove mem61: MMIO range=[0x80000000-0xffffffff] (2048MB) from e820 map
sep 27 13:50:35 glados kernel: e820: remove [mem 0x80000000-0xffffffff] reserved
sep 27 13:50:35 glados kernel: efi: Remove mem63: MMIO range=[0x1880000000-0x18a01fffff] (514MB) from e820 map
sep 27 13:50:35 glados kernel: e820: remove [mem 0x1880000000-0x18a01fffff] reserved
sep 27 13:50:35 glados kernel: SMBIOS 3.3.0 present.
sep 27 13:50:35 glados kernel: DMI: Framework Laptop 13 (AMD Ryzen AI 300 Series)/FRANMGCP09, BIOS 03.04 06/10/2025
sep 27 13:50:35 glados kernel: DMI: Memory slots populated: 2/2
sep 27 13:50:35 glados kernel: tsc: Fast TSC calibration using PIT
sep 27 13:50:35 glados kernel: tsc: Detected 1996.248 MHz processor
sep 27 13:50:35 glados kernel: e820: update [mem 0x00000000-0x00000fff] usable ==> reserved
sep 27 13:50:35 glados kernel: e820: remove [mem 0x000a0000-0x000fffff] usable
sep 27 13:50:35 glados kernel: last_pfn = 0x185e180 max_arch_pfn = 0x400000000
sep 27 13:50:35 glados kernel: MTRR map: 8 entries (3 fixed + 5 variable; max 20), built from 9 variable MTRRs
sep 27 13:50:35 glados kernel: x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT  
sep 27 13:50:35 glados kernel: last_pfn = 0x7a000 max_arch_pfn = 0x400000000
sep 27 13:50:35 glados kernel: esrt: Reserving ESRT space from 0x00000000734fcd18 to 0x00000000734fcd50.
sep 27 13:50:35 glados kernel: e820: update [mem 0x734fc000-0x734fcfff] usable ==> reserved
sep 27 13:50:35 glados kernel: Using GB pages for direct mapping
sep 27 13:50:35 glados kernel: Secure boot disabled
sep 27 13:50:35 glados kernel: RAMDISK: [mem 0x5de10000-0x61c90fff]
sep 27 13:50:35 glados kernel: ACPI: Early table checksum verification disabled
sep 27 13:50:35 glados kernel: ACPI: RSDP 0x0000000079FFE014 000024 (v02 INSYDE)
sep 27 13:50:35 glados kernel: ACPI: XSDT 0x0000000079FA9228 0001AC (v01 INSYDE EDK2     00000001      01000013)
sep 27 13:50:35 glados kernel: ACPI: FACP 0x0000000079FEF000 000114 (v06 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: DSDT 0x0000000079FE1000 008BAE (v02 INSYDE EDK2     00040000 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: FACS 0x0000000079E72000 000040
sep 27 13:50:35 glados kernel: ACPI: UEFI 0x0000000079F66000 0001CF (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: ASF! 0x0000000079FFC000 000085 (v32 INSYDE EDK2     00000002 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FF4000 007F18 (v02 INSYDE EDK2     00000002 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FF3000 00033E (v02 INSYDE EDK2     00001000 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: ASF! 0x0000000079FF1000 0000A5 (v32 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: BOOT 0x0000000079FF0000 000028 (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: HPET 0x0000000079FEE000 000038 (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: MCFG 0x0000000079FED000 00003C (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SLIC 0x0000000079FEC000 000176 (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FE0000 000121 (v02 INSYDE EDK2     00000003 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: APIC 0x0000000079FDF000 00012A (v06 INSYDE EDK2     00000002 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FDE000 000ABF (v02 INSYDE EDK2     00001000 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SDEV 0x0000000079FDD000 0001F2 (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FDC000 00021A (v02 AMD    Hetero   00000001 INTL 20230628)
sep 27 13:50:35 glados kernel: ACPI: PCCT 0x0000000079FDB000 0000D4 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FD3000 007EA6 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: VFCT 0x0000000079FCD000 005484 (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: ABLT 0x0000000079FFD000 0002C2 (v00 INSYDE EDK2     00000000 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FCB000 0000FA (v02 INSYDE EDK2     00001000 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FCA000 000EB2 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FC9000 000D64 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FC7000 001DB7 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FC6000 000782 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FC5000 0006CD (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FC4000 000CA9 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FC1000 002AA6 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FB7000 009A53 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: FPDT 0x0000000079FB6000 000044 (v01 INSYDE EDK2     00000002 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: WSMT 0x0000000079FB4000 000028 (v01 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: TPM2 0x0000000079FEB000 000050 (v05 INSYDE EDK2     20505348 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FB1000 0023E0 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FEA000 00010D (v02 INSYDE EDK2     00000004 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FB0000 000051 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: IVRS 0x0000000079FAF000 0001F6 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FAE000 000A9A (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FAD000 000C37 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FAC000 000470 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FAA000 001699 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FA7000 00101C (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F9D000 0097D1 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F98000 004608 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079FCC000 000A40 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F97000 000500 (v02 INSYDE EDK2     00000002 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F96000 00096A (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F95000 00008D (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F94000 000509 (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: SSDT 0x0000000079F93000 000F5C (v02 INSYDE EDK2     00000001 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: BGRT 0x0000000079FB5000 000038 (v01 INSYDE EDK2     00000002 ACPI 00040000)
sep 27 13:50:35 glados kernel: ACPI: Reserving FACP table memory at [mem 0x79fef000-0x79fef113]
sep 27 13:50:35 glados kernel: ACPI: Reserving DSDT table memory at [mem 0x79fe1000-0x79fe9bad]
sep 27 13:50:35 glados kernel: ACPI: Reserving FACS table memory at [mem 0x79e72000-0x79e7203f]
sep 27 13:50:35 glados kernel: ACPI: Reserving UEFI table memory at [mem 0x79f66000-0x79f661ce]
sep 27 13:50:35 glados kernel: ACPI: Reserving ASF! table memory at [mem 0x79ffc000-0x79ffc084]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79ff4000-0x79ffbf17]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79ff3000-0x79ff333d]
sep 27 13:50:35 glados kernel: ACPI: Reserving ASF! table memory at [mem 0x79ff1000-0x79ff10a4]
sep 27 13:50:35 glados kernel: ACPI: Reserving BOOT table memory at [mem 0x79ff0000-0x79ff0027]
sep 27 13:50:35 glados kernel: ACPI: Reserving HPET table memory at [mem 0x79fee000-0x79fee037]
sep 27 13:50:35 glados kernel: ACPI: Reserving MCFG table memory at [mem 0x79fed000-0x79fed03b]
sep 27 13:50:35 glados kernel: ACPI: Reserving SLIC table memory at [mem 0x79fec000-0x79fec175]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fe0000-0x79fe0120]
sep 27 13:50:35 glados kernel: ACPI: Reserving APIC table memory at [mem 0x79fdf000-0x79fdf129]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fde000-0x79fdeabe]
sep 27 13:50:35 glados kernel: ACPI: Reserving SDEV table memory at [mem 0x79fdd000-0x79fdd1f1]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fdc000-0x79fdc219]
sep 27 13:50:35 glados kernel: ACPI: Reserving PCCT table memory at [mem 0x79fdb000-0x79fdb0d3]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fd3000-0x79fdaea5]
sep 27 13:50:35 glados kernel: ACPI: Reserving VFCT table memory at [mem 0x79fcd000-0x79fd2483]
sep 27 13:50:35 glados kernel: ACPI: Reserving ABLT table memory at [mem 0x79ffd000-0x79ffd2c1]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fcb000-0x79fcb0f9]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fca000-0x79fcaeb1]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fc9000-0x79fc9d63]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fc7000-0x79fc8db6]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fc6000-0x79fc6781]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fc5000-0x79fc56cc]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fc4000-0x79fc4ca8]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fc1000-0x79fc3aa5]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fb7000-0x79fc0a52]
sep 27 13:50:35 glados kernel: ACPI: Reserving FPDT table memory at [mem 0x79fb6000-0x79fb6043]
sep 27 13:50:35 glados kernel: ACPI: Reserving WSMT table memory at [mem 0x79fb4000-0x79fb4027]
sep 27 13:50:35 glados kernel: ACPI: Reserving TPM2 table memory at [mem 0x79feb000-0x79feb04f]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fb1000-0x79fb33df]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fea000-0x79fea10c]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fb0000-0x79fb0050]
sep 27 13:50:35 glados kernel: ACPI: Reserving IVRS table memory at [mem 0x79faf000-0x79faf1f5]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fae000-0x79faea99]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fad000-0x79fadc36]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fac000-0x79fac46f]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79faa000-0x79fab698]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fa7000-0x79fa801b]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f9d000-0x79fa67d0]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f98000-0x79f9c607]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79fcc000-0x79fcca3f]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f97000-0x79f974ff]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f96000-0x79f96969]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f95000-0x79f9508c]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f94000-0x79f94508]
sep 27 13:50:35 glados kernel: ACPI: Reserving SSDT table memory at [mem 0x79f93000-0x79f93f5b]
sep 27 13:50:35 glados kernel: ACPI: Reserving BGRT table memory at [mem 0x79fb5000-0x79fb5037]
sep 27 13:50:35 glados kernel: No NUMA configuration found
sep 27 13:50:35 glados kernel: Faking a node at [mem 0x0000000000000000-0x000000185e17ffff]
sep 27 13:50:35 glados kernel: NODE_DATA(0) allocated [mem 0x185e17a740-0x185e17fcbf]
sep 27 13:50:35 glados kernel: Zone ranges:
sep 27 13:50:35 glados kernel:   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
sep 27 13:50:35 glados kernel:   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
sep 27 13:50:35 glados kernel:   Normal   [mem 0x0000000100000000-0x000000185e17ffff]
sep 27 13:50:35 glados kernel:   Device   empty
sep 27 13:50:35 glados kernel: Movable zone start for each node
sep 27 13:50:35 glados kernel: Early memory node ranges
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000000001000-0x000000000009efff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000000100000-0x0000000009afffff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000009e00000-0x0000000009efffff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000009f3c000-0x000000007094dfff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000072b4e000-0x0000000072b66fff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000072b6d000-0x0000000072b6efff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000072b70000-0x0000000076d7efff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000079fff000-0x0000000079ffffff]
sep 27 13:50:35 glados kernel:   node   0: [mem 0x0000000100000000-0x000000185e17ffff]
sep 27 13:50:35 glados kernel: Initmem setup node 0 [mem 0x0000000000001000-0x000000185e17ffff]
sep 27 13:50:35 glados kernel: On node 0, zone DMA: 1 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA: 97 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA32: 768 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA32: 60 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA32: 8704 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA32: 6 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA32: 1 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone DMA32: 12928 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone Normal: 24576 pages in unavailable ranges
sep 27 13:50:35 glados kernel: On node 0, zone Normal: 7808 pages in unavailable ranges
sep 27 13:50:35 glados kernel: ACPI: PM-Timer IO Port: 0x408
sep 27 13:50:35 glados kernel: ACPI: X2APIC_NMI (uid[0xffffffff] high level lint[0x1])
sep 27 13:50:35 glados kernel: ACPI: LAPIC_NMI (acpi_id[0xff] high level lint[0x1])
sep 27 13:50:35 glados kernel: IOAPIC[0]: apic_id 33, version 33, address 0xfec00000, GSI 0-23
sep 27 13:50:35 glados kernel: IOAPIC[1]: apic_id 34, version 33, address 0xfd280000, GSI 24-55
sep 27 13:50:35 glados kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
sep 27 13:50:35 glados kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 low level)
sep 27 13:50:35 glados kernel: ACPI: Using ACPI (MADT) for SMP configuration information
sep 27 13:50:35 glados kernel: ACPI: HPET id: 0x10228201 base: 0xfed00000
sep 27 13:50:35 glados kernel: e820: update [mem 0x68d8d000-0x68e0dfff] usable ==> reserved
sep 27 13:50:35 glados kernel: CPU topo: Max. logical packages:   1
sep 27 13:50:35 glados kernel: CPU topo: Max. logical dies:       1
sep 27 13:50:35 glados kernel: CPU topo: Max. dies per package:   1
sep 27 13:50:35 glados kernel: CPU topo: Max. threads per core:   2
sep 27 13:50:35 glados kernel: CPU topo: Num. cores per package:    12
sep 27 13:50:35 glados kernel: CPU topo: Num. threads per package:  24
sep 27 13:50:35 glados kernel: CPU topo: Allowing 24 present CPUs plus 0 hotplug CPUs
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x09b00000-0x09dfffff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x09f00000-0x09f3bfff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x68d8d000-0x68e0dfff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x7094e000-0x72b4dfff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x72b67000-0x72b6cfff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x72b6f000-0x72b6ffff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x734fc000-0x734fcfff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x76d7f000-0x79ffefff]
sep 27 13:50:35 glados kernel: PM: hibernation: Registered nosave memory: [mem 0x7a000000-0xffffffff]
sep 27 13:50:35 glados kernel: [mem 0x80000000-0xffffffff] available for PCI devices
sep 27 13:50:35 glados kernel: Booting paravirtualized kernel on bare hardware
sep 27 13:50:35 glados kernel: clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
sep 27 13:50:35 glados kernel: setup_percpu: NR_CPUS:384 nr_cpumask_bits:24 nr_cpu_ids:24 nr_node_ids:1
sep 27 13:50:35 glados kernel: percpu: Embedded 97 pages/cpu s274432 r8192 d114688 u524288
sep 27 13:50:35 glados kernel: pcpu-alloc: s274432 r8192 d114688 u524288 alloc=1*2097152
sep 27 13:50:35 glados kernel: pcpu-alloc: [0] 00 01 02 03 [0] 04 05 06 07 
sep 27 13:50:35 glados kernel: pcpu-alloc: [0] 08 09 10 11 [0] 12 13 14 15 
sep 27 13:50:35 glados kernel: pcpu-alloc: [0] 16 17 18 19 [0] 20 21 22 23 
sep 27 13:50:35 glados kernel: Kernel command line: initrd=\EFI\nixos\8qh8152i0rrjmxm420w0gn8xdkksgsbk-initrd-linux-6.16.8-initrd.efi init=/nix/store/2yn6czls3csrihgd91bpi1qx9fbflh2f-nixos-system-glados-25.05.20250923.d1d8831/init amd_pstate=active amdgpu.dcdebugmask=0x10 amdgpu.gpu_recovery=1 boot.shell_on_fail splash quiet rd.systemd.show_status=auto udev.log_priority=3 root=fstab splash loglevel=3 lsm=landlock,yama,bpf
sep 27 13:50:35 glados kernel: Unknown kernel command line parameters "splash splash", will be passed to user space.
sep 27 13:50:35 glados kernel: printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes
sep 27 13:50:35 glados kernel: Dentry cache hash table entries: 8388608 (order: 14, 67108864 bytes, linear)
sep 27 13:50:35 glados kernel: Inode-cache hash table entries: 4194304 (order: 13, 33554432 bytes, linear)
sep 27 13:50:35 glados kernel: software IO TLB: area num 32.
sep 27 13:50:35 glados kernel: Fallback order for Node 0: 0 
sep 27 13:50:35 glados kernel: Built 1 zonelists, mobility grouping on.  Total pages: 24979803
sep 27 13:50:35 glados kernel: Policy zone: Normal
sep 27 13:50:35 glados kernel: mem auto-init: stack:all(zero), heap alloc:on, heap free:off
sep 27 13:50:35 glados kernel: SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=24, Nodes=1
sep 27 13:50:35 glados kernel: allocated 200278016 bytes of page_ext
sep 27 13:50:35 glados kernel: ftrace: allocating 46841 entries in 184 pages
sep 27 13:50:35 glados kernel: ftrace: allocated 184 pages with 4 groups
sep 27 13:50:35 glados kernel: Dynamic Preempt: voluntary
sep 27 13:50:35 glados kernel: rcu: Preemptible hierarchical RCU implementation.
sep 27 13:50:35 glados kernel: rcu:         RCU event tracing is enabled.
sep 27 13:50:35 glados kernel: rcu:         RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=24.
sep 27 13:50:35 glados kernel:         Trampoline variant of Tasks RCU enabled.
sep 27 13:50:35 glados kernel:         Rude variant of Tasks RCU enabled.
sep 27 13:50:35 glados kernel:         Tracing variant of Tasks RCU enabled.
sep 27 13:50:35 glados kernel: rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
sep 27 13:50:35 glados kernel: rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=24
sep 27 13:50:35 glados kernel: RCU Tasks: Setting shift to 5 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=24.
sep 27 13:50:35 glados kernel: RCU Tasks Rude: Setting shift to 5 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=24.
sep 27 13:50:35 glados kernel: RCU Tasks Trace: Setting shift to 5 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=24.
sep 27 13:50:35 glados kernel: NR_IRQS: 24832, nr_irqs: 1160, preallocated irqs: 16
sep 27 13:50:35 glados kernel: rcu: srcu_init: Setting srcu_struct sizes based on contention.
sep 27 13:50:35 glados kernel: kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
sep 27 13:50:35 glados kernel: Console: colour dummy device 80x25
sep 27 13:50:35 glados kernel: printk: legacy console [tty0] enabled
sep 27 13:50:35 glados kernel: ACPI: Core revision 20250404
sep 27 13:50:35 glados kernel: clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 133484873504 ns
sep 27 13:50:35 glados kernel: APIC: Switch to symmetric I/O mode setup
sep 27 13:50:35 glados kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:ID00, rdevid:0xa0
sep 27 13:50:35 glados kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:ID01, rdevid:0xa0
sep 27 13:50:35 glados kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:ID02, rdevid:0xa0
sep 27 13:50:35 glados kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:ID03, rdevid:0x98
sep 27 13:50:35 glados kernel: AMD-Vi: ivrs, add hid:MSFT0201, uid:1, rdevid:0x60
sep 27 13:50:35 glados kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:ID04, rdevid:0x98
sep 27 13:50:35 glados kernel: AMD-Vi: Using global IVHD EFR:0x246577efa2254afa, EFR2:0x10
sep 27 13:50:35 glados kernel: ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
sep 27 13:50:35 glados kernel: clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x398cac3bdaf, max_idle_ns: 881590646346 ns
sep 27 13:50:35 glados kernel: Calibrating delay loop (skipped), value calculated using timer frequency.. 3992.49 BogoMIPS (lpj=1996248)
sep 27 13:50:35 glados kernel: x86/cpu: User Mode Instruction Prevention (UMIP) activated
sep 27 13:50:35 glados kernel: LVT offset 1 assigned for vector 0xf9
sep 27 13:50:35 glados kernel: LVT offset 2 assigned for vector 0xf4
sep 27 13:50:35 glados kernel: Last level iTLB entries: 4KB 64, 2MB 64, 4MB 32
sep 27 13:50:35 glados kernel: Last level dTLB entries: 4KB 128, 2MB 128, 4MB 64, 1GB 0
sep 27 13:50:35 glados kernel: process: using mwait in idle threads
sep 27 13:50:35 glados kernel: Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
sep 27 13:50:35 glados kernel: Spectre V2 : Mitigation: Enhanced / Automatic IBRS
sep 27 13:50:35 glados kernel: Spectre V2 : User space: Mitigation: STIBP always-on protection
sep 27 13:50:35 glados kernel: Speculative Return Stack Overflow: Mitigation: IBPB on VMEXIT only
sep 27 13:50:35 glados kernel: VMSCAPE: Mitigation: IBPB on VMEXIT
sep 27 13:50:35 glados kernel: Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
sep 27 13:50:35 glados kernel: Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
sep 27 13:50:35 glados kernel: x86/fpu: Supporting XSAVE feature 0x800: 'Control-flow User registers'
sep 27 13:50:35 glados kernel: x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
sep 27 13:50:35 glados kernel: x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
sep 27 13:50:35 glados kernel: x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
sep 27 13:50:35 glados kernel: x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
sep 27 13:50:35 glados kernel: x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
sep 27 13:50:35 glados kernel: x86/fpu: xstate_offset[11]: 2440, xstate_sizes[11]:   16
sep 27 13:50:35 glados kernel: x86/fpu: Enabled xstate features 0xae7, context size is 2456 bytes, using 'compacted' format.
sep 27 13:50:35 glados kernel: Freeing SMP alternatives memory: 44K
sep 27 13:50:35 glados kernel: pid_max: default: 32768 minimum: 301
sep 27 13:50:35 glados kernel: LSM: initializing lsm=capability,landlock,yama,bpf
sep 27 13:50:35 glados kernel: landlock: Up and running.
sep 27 13:50:35 glados kernel: Yama: becoming mindful.
sep 27 13:50:35 glados kernel: LSM support for eBPF active
sep 27 13:50:35 glados kernel: Mount-cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
sep 27 13:50:35 glados kernel: Mountpoint-cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
sep 27 13:50:35 glados kernel: smpboot: CPU0: AMD Ryzen AI 9 HX 370 w/ Radeon 890M (family: 0x1a, model: 0x24, stepping: 0x0)
sep 27 13:50:35 glados kernel: Performance Events: Fam17h+ 16-deep LBR, core perfctr, AMD PMU driver.
sep 27 13:50:35 glados kernel: ... version:                2
sep 27 13:50:35 glados kernel: ... bit width:              48
sep 27 13:50:35 glados kernel: ... generic registers:      6
sep 27 13:50:35 glados kernel: ... value mask:             0000ffffffffffff
sep 27 13:50:35 glados kernel: ... max period:             00007fffffffffff
sep 27 13:50:35 glados kernel: ... fixed-purpose events:   0
sep 27 13:50:35 glados kernel: ... event mask:             000000000000003f
sep 27 13:50:35 glados kernel: signal: max sigframe size: 3376
sep 27 13:50:35 glados kernel: rcu: Hierarchical SRCU implementation.
sep 27 13:50:35 glados kernel: rcu:         Max phase no-delay instances is 400.
sep 27 13:50:35 glados kernel: Timer migration: 2 hierarchy levels; 8 children per group; 2 crossnode level
sep 27 13:50:35 glados kernel: NMI watchdog: Enabled. Permanently consumes one hw-PMU counter.
sep 27 13:50:35 glados kernel: smp: Bringing up secondary CPUs ...
sep 27 13:50:35 glados kernel: smpboot: x86: Booting SMP configuration:
sep 27 13:50:35 glados kernel: .... node  #0, CPUs:        #1  #2  #3  #4  #5  #6  #7  #8  #9 #10 #11 #12 #13 #14 #15 #16 #17 #18 #19 #20 #21 #22 #23
sep 27 13:50:35 glados kernel: Spectre V2 : Update user space SMT mitigation: STIBP always-on
sep 27 13:50:35 glados kernel: smp: Brought up 1 node, 24 CPUs
sep 27 13:50:35 glados kernel: smpboot: Total of 24 processors activated (95819.90 BogoMIPS)
sep 27 13:50:35 glados kernel: Memory: 97830188K/99919212K available (16888K kernel code, 2669K rwdata, 13552K rodata, 3544K init, 3044K bss, 1853608K reserved, 0K cma-reserved)
sep 27 13:50:35 glados kernel: devtmpfs: initialized
sep 27 13:50:35 glados kernel: x86/mm: Memory block size: 2048MB
sep 27 13:50:35 glados kernel: ACPI: PM: Registering ACPI NVS region [mem 0x09f00000-0x09f3bfff] (245760 bytes)
sep 27 13:50:35 glados kernel: ACPI: PM: Registering ACPI NVS region [mem 0x7977f000-0x79f7efff] (8388608 bytes)
sep 27 13:50:35 glados kernel: clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
sep 27 13:50:35 glados kernel: posixtimers hash table entries: 16384 (order: 6, 262144 bytes, linear)
sep 27 13:50:35 glados kernel: futex hash table entries: 8192 (524288 bytes on 1 NUMA nodes, total 512 KiB, linear).
sep 27 13:50:35 glados kernel: pinctrl core: initialized pinctrl subsystem
sep 27 13:50:35 glados kernel: PM: RTC time: 17:50:35, date: 2025-09-27
sep 27 13:50:35 glados kernel: NET: Registered PF_NETLINK/PF_ROUTE protocol family
sep 27 13:50:35 glados kernel: DMA: preallocated 4096 KiB GFP_KERNEL pool for atomic allocations
sep 27 13:50:35 glados kernel: DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
sep 27 13:50:35 glados kernel: DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
sep 27 13:50:35 glados kernel: audit: initializing netlink subsys (disabled)
sep 27 13:50:35 glados kernel: audit: type=2000 audit(1758995435.141:1): state=initialized audit_enabled=0 res=1
sep 27 13:50:35 glados kernel: thermal_sys: Registered thermal governor 'bang_bang'
sep 27 13:50:35 glados kernel: thermal_sys: Registered thermal governor 'step_wise'
sep 27 13:50:35 glados kernel: cpuidle: using governor menu
sep 27 13:50:35 glados kernel: Detected 1 PCC Subspaces
sep 27 13:50:35 glados kernel: Registering PCC driver as Mailbox controller
sep 27 13:50:35 glados kernel: Simple Boot Flag at 0x44 set to 0x1
sep 27 13:50:35 glados kernel: acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
sep 27 13:50:35 glados kernel: PCI: ECAM [mem 0xe0000000-0xefffffff] (base 0xe0000000) for domain 0000 [bus 00-ff]
sep 27 13:50:35 glados kernel: PCI: Using configuration type 1 for base access
sep 27 13:50:35 glados kernel: kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
sep 27 13:50:35 glados kernel: HugeTLB: allocation took 0ms with hugepage_allocation_threads=6
sep 27 13:50:35 glados kernel: HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
sep 27 13:50:35 glados kernel: HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
sep 27 13:50:35 glados kernel: HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
sep 27 13:50:35 glados kernel: HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
sep 27 13:50:35 glados kernel: ACPI: Added _OSI(Module Device)
sep 27 13:50:35 glados kernel: ACPI: Added _OSI(Processor Device)
sep 27 13:50:35 glados kernel: ACPI: Added _OSI(Processor Aggregator Device)
sep 27 13:50:35 glados kernel: ACPI: 32 ACPI AML tables successfully acquired and loaded
sep 27 13:50:35 glados kernel: ACPI: USB4 _OSC: OS supports USB3+ DisplayPort+ PCIe+ XDomain+
sep 27 13:50:35 glados kernel: ACPI: USB4 _OSC: OS controls USB3+ DisplayPort+ PCIe+ XDomain+
sep 27 13:50:35 glados kernel: ACPI: EC: EC started
sep 27 13:50:35 glados kernel: ACPI: EC: interrupt blocked
sep 27 13:50:35 glados kernel: ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.LPC0.EC0_: Boot DSDT EC used to handle transactions
sep 27 13:50:35 glados kernel: ACPI: Interpreter enabled
sep 27 13:50:35 glados kernel: ACPI: PM: (supports S0 S4 S5)
sep 27 13:50:35 glados kernel: ACPI: Using IOAPIC for interrupt routing
sep 27 13:50:35 glados kernel: PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
sep 27 13:50:35 glados kernel: PCI: Ignoring E820 reservations for host bridge windows
sep 27 13:50:35 glados kernel: ACPI: Enabled 3 GPEs in block 00 to 1F
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPP0.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPP0.SWUS.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPP1.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPP1.SWUS.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPP3.P0NV: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPP5.PWSR: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPA.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPA.VGA_.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPA.ACP_.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPA.AZAL.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPA.HDAU.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPA.XHC1.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPC.XHC0.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPC.XHC3.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPC.XHC4.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPC.NHI0.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.GPPC.NHI1.PWRS: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.FN10: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PRWL: New power resource
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PRWB: New power resource
sep 27 13:50:35 glados kernel: ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
sep 27 13:50:35 glados kernel: acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
sep 27 13:50:35 glados kernel: acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR]
sep 27 13:50:35 glados kernel: PCI host bridge to bus 0000:00
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [io  0x0d00-0xfeff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0x000c0000-0x000cffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0x000d0000-0x000effff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0x80000000-0xdfffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xf0000000-0xfcffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xfec00000-0xfec01fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xfed45000-0xfed811ff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xfed81900-0xfed81fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xfedc0000-0xfedc0fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xfedc6000-0xfedc6fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0xfee01000-0xffffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [mem 0x18a0200000-0x913fffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: root bus resource [bus 00-ff]
sep 27 13:50:35 glados kernel: pci 0000:00:00.0: [1022:1507] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:00.2: [1022:1508] type 00 class 0x080600 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:01.0: [1022:1509] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:01.1: [1022:150a] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:01.1: PCI bridge to [bus 01-5f]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1:   bridge window [io  0x6000-0x9fff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1:   bridge window [mem 0x98000000-0xafffffff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1:   bridge window [mem 0x4000000000-0x5fffffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:01.2: [1022:150a] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:01.2: PCI bridge to [bus 60-be]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2:   bridge window [io  0x2000-0x5fff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2:   bridge window [mem 0x80000000-0x97ffffff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2:   bridge window [mem 0x2000000000-0x3fffffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:02.0: [1022:1509] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:02.1: [1022:150b] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:02.1: PCI bridge to [bus bf]
sep 27 13:50:35 glados kernel: pci 0000:00:02.1:   bridge window [mem 0xb0500000-0xb05fffff]
sep 27 13:50:35 glados kernel: pci 0000:00:02.1: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:02.3: [1022:150b] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:02.3: PCI bridge to [bus c0]
sep 27 13:50:35 glados kernel: pci 0000:00:02.3:   bridge window [mem 0xb0600000-0xb08fffff]
sep 27 13:50:35 glados kernel: pci 0000:00:02.3: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:03.0: [1022:1509] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:08.0: [1022:1509] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: [1022:150c] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: PCI bridge to [bus c1]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1:   bridge window [io  0x1000-0x1fff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1:   bridge window [mem 0xb0000000-0xb04fffff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1:   bridge window [mem 0x6000000000-0x60107fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: [1022:150c] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: PCI bridge to [bus c2]
sep 27 13:50:35 glados kernel: pci 0000:00:08.2:   bridge window [mem 0xb0d00000-0xb0efffff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.2:   bridge window [mem 0x6010800000-0x60108fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: [1022:150c] type 01 class 0x060400 PCIe Root Port
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: PCI bridge to [bus c3]
sep 27 13:50:35 glados kernel: pci 0000:00:08.3:   bridge window [mem 0xb0900000-0xb0cfffff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:14.0: [1022:790b] type 00 class 0x0c0500 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:14.3: [1022:790e] type 00 class 0x060100 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.0: [1022:16f8] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.1: [1022:16f9] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.2: [1022:16fa] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.3: [1022:16fb] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.4: [1022:16fc] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.5: [1022:16fd] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.6: [1022:16fe] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:18.7: [1022:16ff] type 00 class 0x060000 conventional PCI endpoint
sep 27 13:50:35 glados kernel: pci 0000:00:01.1: PCI bridge to [bus 01-5f]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2: PCI bridge to [bus 60-be]
sep 27 13:50:35 glados kernel: pci 0000:bf:00.0: [1987:5016] type 00 class 0x010802 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:bf:00.0: BAR 0 [mem 0xb0500000-0xb0503fff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:00:02.1: PCI bridge to [bus bf]
sep 27 13:50:35 glados kernel: pci 0000:c0:00.0: [14c3:0717] type 00 class 0x028000 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c0:00.0: BAR 0 [mem 0xb0600000-0xb07fffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c0:00.0: BAR 2 [mem 0xb0800000-0xb0807fff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c0:00.0: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:02.3: PCI bridge to [bus c0]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: [1002:150e] type 00 class 0x038000 PCIe Legacy Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: BAR 0 [mem 0x6000000000-0x600fffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: BAR 2 [mem 0xb0000000-0xb01fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: BAR 4 [io  0x1000-0x10ff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: BAR 5 [mem 0xb0400000-0xb047ffff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: PME# supported from D1 D2 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c1:00.1: [1002:1640] type 00 class 0x040300 PCIe Legacy Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c1:00.1: BAR 0 [mem 0xb04c8000-0xb04cbfff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.1: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c1:00.1: PME# supported from D1 D2 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c1:00.2: [1022:17e0] type 00 class 0x108000 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c1:00.2: BAR 2 [mem 0xb0300000-0xb03fffff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.2: BAR 5 [mem 0xb04cc000-0xb04cdfff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.2: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c1:00.4: [1022:151e] type 00 class 0x0c0330 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c1:00.4: BAR 0 [mem 0xb0200000-0xb02fffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.4: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c1:00.4: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c1:00.5: [1022:15e2] type 00 class 0x048000 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c1:00.5: BAR 0 [mem 0xb0480000-0xb04bffff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.5: BAR 2 [mem 0x6010000000-0x60107fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.5: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c1:00.5: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c1:00.6: [1022:15e3] type 00 class 0x040300 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c1:00.6: BAR 0 [mem 0xb04c0000-0xb04c7fff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.6: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c1:00.6: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: PCI bridge to [bus c1]
sep 27 13:50:35 glados kernel: pci 0000:c2:00.0: [1022:150d] type 00 class 0x130000 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c2:00.0: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: [1022:17f0] type 00 class 0x118000 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: BAR 0 [mem 0xb0d00000-0xb0dfffff]
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: BAR 1 [mem 0xb0e00000-0xb0e01fff]
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: BAR 2 [mem 0x6010800000-0x601087ffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: BAR 4 [mem 0xb0e03000-0xb0e03fff]
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: BAR 5 [mem 0xb0e02000-0xb0e02fff]
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: PCI bridge to [bus c2]
sep 27 13:50:35 glados kernel: pci 0000:c3:00.0: [1022:151f] type 00 class 0x0c0330 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c3:00.0: BAR 0 [mem 0xb0900000-0xb09fffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c3:00.0: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c3:00.0: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c3:00.3: [1022:151a] type 00 class 0x0c0330 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c3:00.3: BAR 0 [mem 0xb0a00000-0xb0afffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c3:00.3: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c3:00.3: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c3:00.4: [1022:151b] type 00 class 0x0c0330 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c3:00.4: BAR 0 [mem 0xb0b00000-0xb0bfffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c3:00.4: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c3:00.4: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c3:00.5: [1022:151c] type 00 class 0x0c0340 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c3:00.5: BAR 0 [mem 0xb0c00000-0xb0c7ffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c3:00.5: Max Payload Size set to 128 (was 256, max 256)
sep 27 13:50:35 glados kernel: pci 0000:c3:00.5: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c3:00.5: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:c3:00.6: [1022:151d] type 00 class 0x0c0340 PCIe Endpoint
sep 27 13:50:35 glados kernel: pci 0000:c3:00.6: BAR 0 [mem 0xb0c80000-0xb0cfffff 64bit]
sep 27 13:50:35 glados kernel: pci 0000:c3:00.6: Max Payload Size set to 128 (was 256, max 256)
sep 27 13:50:35 glados kernel: pci 0000:c3:00.6: enabling Extended Tags
sep 27 13:50:35 glados kernel: pci 0000:c3:00.6: PME# supported from D0 D3hot D3cold
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: PCI bridge to [bus c3]
sep 27 13:50:35 glados kernel: Low-power S0 idle used by default for system suspend
sep 27 13:50:35 glados kernel: ACPI: EC: interrupt unblocked
sep 27 13:50:35 glados kernel: ACPI: EC: event unblocked
sep 27 13:50:35 glados kernel: ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
sep 27 13:50:35 glados kernel: ACPI: EC: GPE=0xa
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.LPC0.EC0_: Boot DSDT EC initialization complete
sep 27 13:50:35 glados kernel: ACPI: \_SB_.PCI0.LPC0.EC0_: EC: Used to handle transactions and events
sep 27 13:50:35 glados kernel: iommu: Default domain type: Translated
sep 27 13:50:35 glados kernel: iommu: DMA domain TLB invalidation policy: lazy mode
sep 27 13:50:35 glados kernel: ACPI: bus type USB registered
sep 27 13:50:35 glados kernel: usbcore: registered new interface driver usbfs
sep 27 13:50:35 glados kernel: usbcore: registered new interface driver hub
sep 27 13:50:35 glados kernel: usbcore: registered new device driver usb
sep 27 13:50:35 glados kernel: efivars: Registered efivars operations
sep 27 13:50:35 glados kernel: NetLabel: Initializing
sep 27 13:50:35 glados kernel: NetLabel:  domain hash size = 128
sep 27 13:50:35 glados kernel: NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
sep 27 13:50:35 glados kernel: NetLabel:  unlabeled traffic allowed by default
sep 27 13:50:35 glados kernel: PCI: Using ACPI for IRQ routing
sep 27 13:50:35 glados kernel: PCI: pci_cache_line_size set to 64 bytes
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x0009f000-0x0009ffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x09b00000-0x0bffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x09f00000-0x0bffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x68d8d000-0x6bffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x7094e000-0x73ffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x72b67000-0x73ffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x72b6f000-0x73ffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x734fc000-0x73ffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x76d7f000-0x77ffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x7a000000-0x7bffffff]
sep 27 13:50:35 glados kernel: e820: reserve RAM buffer [mem 0x185e180000-0x185fffffff]
sep 27 13:50:35 glados kernel: vgaarb: loaded
sep 27 13:50:35 glados kernel: hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
sep 27 13:50:35 glados kernel: hpet0: 3 comparators, 32-bit 14.318180 MHz counter
sep 27 13:50:35 glados kernel: clocksource: Switched to clocksource tsc-early
sep 27 13:50:35 glados kernel: VFS: Disk quotas dquot_6.6.0
sep 27 13:50:35 glados kernel: VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
sep 27 13:50:35 glados kernel: pnp: PnP ACPI init
sep 27 13:50:35 glados kernel: system 00:00: [mem 0xe0000000-0xefffffff] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0400-0x04cf] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x04d0-0x04d1] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x04d6] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0c00-0x0c01] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0c14] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0c50-0x0c52] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0c6c] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0c6f] has been reserved
sep 27 13:50:35 glados kernel: system 00:02: [io  0x0cd0-0x0cdb] has been reserved
sep 27 13:50:35 glados kernel: system 00:03: [mem 0xff000000-0xffffffff] has been reserved
sep 27 13:50:35 glados kernel: pnp: PnP ACPI: found 5 devices
sep 27 13:50:35 glados kernel: clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
sep 27 13:50:35 glados kernel: NET: Registered PF_INET protocol family
sep 27 13:50:35 glados kernel: IP idents hash table entries: 262144 (order: 9, 2097152 bytes, linear)
sep 27 13:50:35 glados kernel: tcp_listen_portaddr_hash hash table entries: 65536 (order: 8, 1048576 bytes, linear)
sep 27 13:50:35 glados kernel: Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
sep 27 13:50:35 glados kernel: TCP established hash table entries: 524288 (order: 10, 4194304 bytes, linear)
sep 27 13:50:35 glados kernel: TCP bind hash table entries: 65536 (order: 9, 2097152 bytes, linear)
sep 27 13:50:35 glados kernel: TCP: Hash tables configured (established 524288 bind 65536)
sep 27 13:50:35 glados kernel: MPTCP token hash table entries: 65536 (order: 8, 1572864 bytes, linear)
sep 27 13:50:35 glados kernel: UDP hash table entries: 65536 (order: 10, 4194304 bytes, linear)
sep 27 13:50:35 glados kernel: UDP-Lite hash table entries: 65536 (order: 10, 4194304 bytes, linear)
sep 27 13:50:35 glados kernel: NET: Registered PF_UNIX/PF_LOCAL protocol family
sep 27 13:50:35 glados kernel: NET: Registered PF_XDP protocol family
sep 27 13:50:35 glados kernel: pci 0000:00:01.1: PCI bridge to [bus 01-5f]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1:   bridge window [io  0x6000-0x9fff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1:   bridge window [mem 0x98000000-0xafffffff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.1:   bridge window [mem 0x4000000000-0x5fffffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2: PCI bridge to [bus 60-be]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2:   bridge window [io  0x2000-0x5fff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2:   bridge window [mem 0x80000000-0x97ffffff]
sep 27 13:50:35 glados kernel: pci 0000:00:01.2:   bridge window [mem 0x2000000000-0x3fffffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:02.1: PCI bridge to [bus bf]
sep 27 13:50:35 glados kernel: pci 0000:00:02.1:   bridge window [mem 0xb0500000-0xb05fffff]
sep 27 13:50:35 glados kernel: pci 0000:00:02.3: PCI bridge to [bus c0]
sep 27 13:50:35 glados kernel: pci 0000:00:02.3:   bridge window [mem 0xb0600000-0xb08fffff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: PCI bridge to [bus c1]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1:   bridge window [io  0x1000-0x1fff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1:   bridge window [mem 0xb0000000-0xb04fffff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.1:   bridge window [mem 0x6000000000-0x60107fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: PCI bridge to [bus c2]
sep 27 13:50:35 glados kernel: pci 0000:00:08.2:   bridge window [mem 0xb0d00000-0xb0efffff]
sep 27 13:50:35 glados kernel: pci 0000:00:08.2:   bridge window [mem 0x6010800000-0x60108fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: PCI bridge to [bus c3]
sep 27 13:50:35 glados kernel: pci 0000:00:08.3:   bridge window [mem 0xb0900000-0xb0cfffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 5 [io  0x0d00-0xfeff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 7 [mem 0x000c0000-0x000cffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 8 [mem 0x000d0000-0x000effff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 9 [mem 0x80000000-0xdfffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 10 [mem 0xf0000000-0xfcffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 11 [mem 0xfec00000-0xfec01fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 12 [mem 0xfed45000-0xfed811ff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 13 [mem 0xfed81900-0xfed81fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 14 [mem 0xfedc0000-0xfedc0fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 15 [mem 0xfedc6000-0xfedc6fff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 16 [mem 0xfee01000-0xffffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:00: resource 17 [mem 0x18a0200000-0x913fffffff window]
sep 27 13:50:35 glados kernel: pci_bus 0000:01: resource 0 [io  0x6000-0x9fff]
sep 27 13:50:35 glados kernel: pci_bus 0000:01: resource 1 [mem 0x98000000-0xafffffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:01: resource 2 [mem 0x4000000000-0x5fffffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci_bus 0000:60: resource 0 [io  0x2000-0x5fff]
sep 27 13:50:35 glados kernel: pci_bus 0000:60: resource 1 [mem 0x80000000-0x97ffffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:60: resource 2 [mem 0x2000000000-0x3fffffffff 64bit pref]
sep 27 13:50:35 glados kernel: pci_bus 0000:bf: resource 1 [mem 0xb0500000-0xb05fffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:c0: resource 1 [mem 0xb0600000-0xb08fffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:c1: resource 0 [io  0x1000-0x1fff]
sep 27 13:50:35 glados kernel: pci_bus 0000:c1: resource 1 [mem 0xb0000000-0xb04fffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:c1: resource 2 [mem 0x6000000000-0x60107fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci_bus 0000:c2: resource 1 [mem 0xb0d00000-0xb0efffff]
sep 27 13:50:35 glados kernel: pci_bus 0000:c2: resource 2 [mem 0x6010800000-0x60108fffff 64bit pref]
sep 27 13:50:35 glados kernel: pci_bus 0000:c3: resource 1 [mem 0xb0900000-0xb0cfffff]
sep 27 13:50:35 glados kernel: pci 0000:c1:00.1: D0 power state depends on 0000:c1:00.0
sep 27 13:50:35 glados kernel: PCI: CLS 64 bytes, default 64
sep 27 13:50:35 glados kernel: pci 0000:00:00.2: AMD-Vi: IOMMU performance counters supported
sep 27 13:50:35 glados kernel: Trying to unpack rootfs image as initramfs...
sep 27 13:50:35 glados kernel: platform MSFT0201:00: Adding to iommu group 0
sep 27 13:50:35 glados kernel: pci 0000:00:00.0: Adding to iommu group 1
sep 27 13:50:35 glados kernel: pci 0000:00:01.0: Adding to iommu group 2
sep 27 13:50:35 glados kernel: pci 0000:00:01.1: Adding to iommu group 3
sep 27 13:50:35 glados kernel: pci 0000:00:01.2: Adding to iommu group 4
sep 27 13:50:35 glados kernel: pci 0000:00:02.0: Adding to iommu group 5
sep 27 13:50:35 glados kernel: pci 0000:00:02.1: Adding to iommu group 6
sep 27 13:50:35 glados kernel: pci 0000:00:02.3: Adding to iommu group 7
sep 27 13:50:35 glados kernel: pci 0000:00:03.0: Adding to iommu group 8
sep 27 13:50:35 glados kernel: pci 0000:00:08.0: Adding to iommu group 9
sep 27 13:50:35 glados kernel: pci 0000:00:08.1: Adding to iommu group 10
sep 27 13:50:35 glados kernel: pci 0000:00:08.2: Adding to iommu group 11
sep 27 13:50:35 glados kernel: pci 0000:00:08.3: Adding to iommu group 12
sep 27 13:50:35 glados kernel: pci 0000:00:14.0: Adding to iommu group 13
sep 27 13:50:35 glados kernel: pci 0000:00:14.3: Adding to iommu group 13
sep 27 13:50:35 glados kernel: pci 0000:00:18.0: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.1: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.2: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.3: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.4: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.5: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.6: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:00:18.7: Adding to iommu group 14
sep 27 13:50:35 glados kernel: pci 0000:bf:00.0: Adding to iommu group 15
sep 27 13:50:35 glados kernel: pci 0000:c0:00.0: Adding to iommu group 16
sep 27 13:50:35 glados kernel: pci 0000:c1:00.0: Adding to iommu group 17
sep 27 13:50:35 glados kernel: pci 0000:c1:00.1: Adding to iommu group 18
sep 27 13:50:35 glados kernel: pci 0000:c1:00.2: Adding to iommu group 19
sep 27 13:50:35 glados kernel: pci 0000:c1:00.4: Adding to iommu group 20
sep 27 13:50:35 glados kernel: pci 0000:c1:00.5: Adding to iommu group 21
sep 27 13:50:35 glados kernel: pci 0000:c1:00.6: Adding to iommu group 22
sep 27 13:50:35 glados kernel: pci 0000:c2:00.0: Adding to iommu group 23
sep 27 13:50:35 glados kernel: pci 0000:c2:00.1: Adding to iommu group 24
sep 27 13:50:35 glados kernel: pci 0000:c3:00.0: Adding to iommu group 25
sep 27 13:50:35 glados kernel: pci 0000:c3:00.3: Adding to iommu group 26
sep 27 13:50:35 glados kernel: pci 0000:c3:00.4: Adding to iommu group 27
sep 27 13:50:35 glados kernel: pci 0000:c3:00.5: Adding to iommu group 28
sep 27 13:50:35 glados kernel: pci 0000:c3:00.6: Adding to iommu group 29
sep 27 13:50:35 glados kernel: AMD-Vi: Extended features (0x246577efa2254afa, 0x10): PPR NX GT [5] IA GA PC GA_vAPIC
sep 27 13:50:35 glados kernel: AMD-Vi: Interrupt remapping enabled
sep 27 13:50:35 glados kernel: AMD-Vi: Virtual APIC enabled
sep 27 13:50:35 glados kernel: PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
sep 27 13:50:35 glados kernel: software IO TLB: mapped [mem 0x0000000059e10000-0x000000005de10000] (64MB)
sep 27 13:50:35 glados kernel: LVT offset 0 assigned for vector 0x400
sep 27 13:50:35 glados kernel: perf: AMD IBS detected (0x00081bff)
sep 27 13:50:35 glados kernel: perf/amd_iommu: Detected AMD IOMMU #0 (2 banks, 4 counters/bank).
sep 27 13:50:35 glados kernel: Initialise system trusted keyrings
sep 27 13:50:35 glados kernel: workingset: timestamp_bits=40 max_order=25 bucket_order=0
sep 27 13:50:35 glados kernel: Key type asymmetric registered
sep 27 13:50:35 glados kernel: Asymmetric key parser 'x509' registered
sep 27 13:50:35 glados kernel: Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
sep 27 13:50:35 glados kernel: io scheduler mq-deadline registered
sep 27 13:50:35 glados kernel: io scheduler kyber registered
sep 27 13:50:35 glados kernel: pcieport 0000:00:01.1: PME: Signaling with IRQ 34
sep 27 13:50:35 glados kernel: pcieport 0000:00:01.1: pciehp: Slot #0 AttnBtn- PwrCtrl- MRL- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLActRep+
sep 27 13:50:35 glados kernel: pcieport 0000:00:01.2: PME: Signaling with IRQ 35
sep 27 13:50:35 glados kernel: pcieport 0000:00:01.2: pciehp: Slot #0 AttnBtn- PwrCtrl- MRL- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLActRep+
sep 27 13:50:35 glados kernel: pcieport 0000:00:02.1: PME: Signaling with IRQ 36
sep 27 13:50:35 glados kernel: pcieport 0000:00:02.3: PME: Signaling with IRQ 37
sep 27 13:50:35 glados kernel: pcieport 0000:00:08.1: PME: Signaling with IRQ 38
sep 27 13:50:35 glados kernel: pcieport 0000:00:08.2: PME: Signaling with IRQ 39
sep 27 13:50:35 glados kernel: pcieport 0000:00:08.3: PME: Signaling with IRQ 40
sep 27 13:50:35 glados kernel: Monitor-Mwait will be used to enter C-1 state
sep 27 13:50:35 glados kernel: Estimated ratio of average max frequency by base frequency (times 1024): 1832
sep 27 13:50:35 glados kernel: Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
sep 27 13:50:35 glados kernel: Linux agpgart interface v0.103
sep 27 13:50:35 glados kernel: ACPI: bus type drm_connector registered
sep 27 13:50:35 glados kernel: usbcore: registered new interface driver usbserial_generic
sep 27 13:50:35 glados kernel: usbserial: USB Serial support registered for generic
sep 27 13:50:35 glados kernel: simple-framebuffer simple-framebuffer.0: [drm] Registered 1 planes with drm panic
sep 27 13:50:35 glados kernel: [drm] Initialized simpledrm 1.0.0 for simple-framebuffer.0 on minor 0
sep 27 13:50:35 glados kernel: fbcon: Deferring console take-over
sep 27 13:50:35 glados kernel: simple-framebuffer simple-framebuffer.0: [drm] fb0: simpledrmdrmfb frame buffer device
sep 27 13:50:35 glados kernel: drop_monitor: Initializing network drop monitor service
sep 27 13:50:35 glados kernel: NET: Registered PF_INET6 protocol family
sep 27 13:50:35 glados kernel: Freeing initrd memory: 64004K
sep 27 13:50:35 glados kernel: Segment Routing with IPv6
sep 27 13:50:35 glados kernel: In-situ OAM (IOAM) with IPv6
sep 27 13:50:35 glados kernel: microcode: Current revision: 0x0b204032
sep 27 13:50:35 glados kernel: resctrl: L3 allocation detected
sep 27 13:50:35 glados kernel: resctrl: MB allocation detected
sep 27 13:50:35 glados kernel: resctrl: SMBA allocation detected
sep 27 13:50:35 glados kernel: resctrl: L3 monitoring detected
sep 27 13:50:35 glados kernel: IPI shorthand broadcast: enabled
sep 27 13:50:35 glados kernel: sched_clock: Marking stable (526036010, 2411364)->(533252792, -4805418)
sep 27 13:50:35 glados kernel: registered taskstats version 1
sep 27 13:50:35 glados kernel: Loading compiled-in X.509 certificates
sep 27 13:50:35 glados kernel: Demotion targets for Node 0: null
sep 27 13:50:35 glados kernel: Key type .fscrypt registered
sep 27 13:50:35 glados kernel: Key type fscrypt-provisioning registered
sep 27 13:50:35 glados kernel: PM:   Magic number: 9:639:846
sep 27 13:50:35 glados kernel: processor cpu10: hash matches
sep 27 13:50:35 glados kernel: RAS: Correctable Errors collector initialized.
sep 27 13:50:35 glados kernel: clk: Disabling unused clocks
sep 27 13:50:35 glados kernel: PM: genpd: Disabling unused power domains
sep 27 13:50:35 glados kernel: Freeing unused decrypted memory: 2028K
sep 27 13:50:35 glados kernel: Freeing unused kernel image (initmem) memory: 3544K
sep 27 13:50:35 glados kernel: Write protecting the kernel read-only data: 32768k
sep 27 13:50:35 glados kernel: Freeing unused kernel image (text/rodata gap) memory: 1540K
sep 27 13:50:35 glados kernel: Freeing unused kernel image (rodata/data gap) memory: 784K
sep 27 13:50:35 glados kernel: x86/mm: Checked W+X mappings: passed, no W+X pages found.
sep 27 13:50:35 glados kernel: Run /init as init process
sep 27 13:50:35 glados kernel:   with arguments:
sep 27 13:50:35 glados kernel:     /init
sep 27 13:50:35 glados kernel:     splash
sep 27 13:50:35 glados kernel:     splash
sep 27 13:50:35 glados kernel:   with environment:
sep 27 13:50:35 glados kernel:     HOME=/
sep 27 13:50:35 glados kernel:     TERM=linux
sep 27 13:50:35 glados systemd[1]: Inserted module 'autofs4'
sep 27 13:50:35 glados systemd[1]: Failed to make /usr/ a mount point, ignoring: No such file or directory
sep 27 13:50:35 glados systemd[1]: systemd 257.9 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
sep 27 13:50:35 glados systemd[1]: Detected architecture x86-64.
sep 27 13:50:35 glados systemd[1]: Running in initrd.
sep 27 13:50:35 glados systemd[1]: Hostname set to <glados>.
sep 27 13:50:35 glados systemd[1]: Initializing machine ID from random generator.
sep 27 13:50:35 glados systemd[1]: Queued start job for default target Initrd Default Target.
sep 27 13:50:35 glados systemd[1]: Created slice Slice /system/modprobe.
sep 27 13:50:35 glados systemd[1]: Expecting device /dev/disk/by-uuid/ddbafbac-da4b-4215-8ef7-578918a839ed...
sep 27 13:50:35 glados systemd[1]: Expecting device /dev/tpmrm0...
sep 27 13:50:35 glados systemd[1]: Reached target Slice Units.
sep 27 13:50:35 glados systemd[1]: Reached target Swaps.
sep 27 13:50:35 glados systemd[1]: Reached target Timer Units.
sep 27 13:50:35 glados systemd[1]: Listening on Journal Socket (/dev/log).
sep 27 13:50:35 glados systemd[1]: Listening on Journal Sockets.
sep 27 13:50:35 glados systemd[1]: Listening on udev Control Socket.
sep 27 13:50:35 glados systemd[1]: Listening on udev Kernel Socket.
sep 27 13:50:35 glados systemd[1]: Reached target Socket Units.
sep 27 13:50:35 glados systemd[1]: Starting Create List of Static Device Nodes...
sep 27 13:50:35 glados systemd[1]: Starting Load Kernel Module configfs...
sep 27 13:50:35 glados systemd[1]: Starting Journal Service...
sep 27 13:50:35 glados systemd[1]: Starting Load Kernel Modules...
sep 27 13:50:35 glados systemd[1]: Starting Coldplug All udev Devices...
sep 27 13:50:35 glados systemd[1]: Starting Virtual Console Setup...
sep 27 13:50:35 glados systemd[1]: Finished Create List of Static Device Nodes.
sep 27 13:50:35 glados systemd[1]: modprobe@configfs.service: Deactivated successfully.
sep 27 13:50:35 glados systemd[1]: Finished Load Kernel Module configfs.
sep 27 13:50:35 glados systemd[1]: Kernel Configuration File System was skipped because of an unmet condition check (ConditionPathExists=/sys/kernel/config).
sep 27 13:50:35 glados systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
sep 27 13:50:35 glados systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
sep 27 13:50:35 glados systemd[1]: Starting Create Static Device Nodes in /dev...
sep 27 13:50:35 glados systemd-journald[236]: Collecting audit messages is disabled.
sep 27 13:50:35 glados systemd[1]: Finished Virtual Console Setup.
sep 27 13:50:35 glados systemd[1]: Finished Create Static Device Nodes in /dev.
sep 27 13:50:35 glados systemd[1]: Reached target Preparation for Local File Systems.
sep 27 13:50:35 glados systemd[1]: Reached target Local File Systems.
sep 27 13:50:35 glados systemd[1]: Tell Plymouth To Write Out Runtime Data was skipped because of an unmet condition check (ConditionPathExists=!/etc/initrd-release).
sep 27 13:50:35 glados kernel: device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev
sep 27 13:50:35 glados systemd[1]: Starting Rule-based Manager for Device Events and Files...
sep 27 13:50:35 glados systemd[1]: Started Journal Service.
sep 27 13:50:35 glados kernel: ACPI: video: Video Device [VGA] (multi-head: yes  rom: no  post: no)
sep 27 13:50:35 glados kernel: input: Video Bus as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/device:16/LNXVIDEO:00/input/input0
sep 27 13:50:35 glados kernel: Key type psk registered
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c1:00.4: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c1:00.4: new USB bus registered, assigned bus number 1
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c1:00.4: hcc params 0x0118ffc5 hci version 0x120 quirks 0x0000000200000010
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c1:00.4: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c1:00.4: new USB bus registered, assigned bus number 2
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c1:00.4: Host supports USB 3.1 Enhanced SuperSpeed
sep 27 13:50:35 glados kernel: usb usb1: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb1: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb1: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb1: SerialNumber: 0000:c1:00.4
sep 27 13:50:35 glados kernel: hub 1-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 1-0:1.0: 1 port detected
sep 27 13:50:35 glados kernel: usb usb2: We don't know the algorithms for LPM for this host, disabling LPM.
sep 27 13:50:35 glados kernel: usb usb2: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb2: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb2: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb2: SerialNumber: 0000:c1:00.4
sep 27 13:50:35 glados kernel: hub 2-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 2-0:1.0: 1 port detected
sep 27 13:50:35 glados kernel: ACPI: bus type thunderbolt registered
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.0: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.0: new USB bus registered, assigned bus number 3
sep 27 13:50:35 glados kernel: i8042: PNP: PS/2 Controller [PNP0303:KBC0] at 0x60,0x64 irq 1
sep 27 13:50:35 glados kernel: i8042: PNP: PS/2 appears to have AUX port disabled, if this is incorrect please boot with i8042.nopnp
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.0: hcc params 0x0128ffc5 hci version 0x120 quirks 0x0000000200000010
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.0: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.0: new USB bus registered, assigned bus number 4
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.0: Host supports USB 3.1 Enhanced SuperSpeed
sep 27 13:50:35 glados kernel: usb usb3: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb3: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb3: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb3: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb3: SerialNumber: 0000:c3:00.0
sep 27 13:50:35 glados kernel: hub 3-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 3-0:1.0: 5 ports detected
sep 27 13:50:35 glados kernel: usb usb4: We don't know the algorithms for LPM for this host, disabling LPM.
sep 27 13:50:35 glados kernel: usb usb4: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb4: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb4: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb4: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb4: SerialNumber: 0000:c3:00.0
sep 27 13:50:35 glados kernel: hub 4-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 4-0:1.0: 2 ports detected
sep 27 13:50:35 glados kernel: i8042: Warning: Keylock active
sep 27 13:50:35 glados kernel: serio: i8042 KBD port at 0x60,0x64 irq 1
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.3: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.3: new USB bus registered, assigned bus number 5
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.3: hcc params 0x0118ffc5 hci version 0x120 quirks 0x0000000200000010
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.3: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.3: new USB bus registered, assigned bus number 6
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.3: Host supports USB 3.1 Enhanced SuperSpeed
sep 27 13:50:35 glados kernel: usb usb5: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb5: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb5: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb5: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb5: SerialNumber: 0000:c3:00.3
sep 27 13:50:35 glados kernel: hub 5-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 5-0:1.0: 1 port detected
sep 27 13:50:35 glados kernel: usb usb6: We don't know the algorithms for LPM for this host, disabling LPM.
sep 27 13:50:35 glados kernel: usb usb6: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb6: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb6: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb6: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb6: SerialNumber: 0000:c3:00.3
sep 27 13:50:35 glados kernel: hub 6-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 6-0:1.0: 1 port detected
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.4: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.4: new USB bus registered, assigned bus number 7
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.4: hcc params 0x0118ffc5 hci version 0x120 quirks 0x0000000200000010
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.4: xHCI Host Controller
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.4: new USB bus registered, assigned bus number 8
sep 27 13:50:35 glados kernel: xhci_hcd 0000:c3:00.4: Host supports USB 3.1 Enhanced SuperSpeed
sep 27 13:50:35 glados kernel: usb usb7: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb7: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb7: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb7: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb7: SerialNumber: 0000:c3:00.4
sep 27 13:50:35 glados kernel: hub 7-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 7-0:1.0: 1 port detected
sep 27 13:50:35 glados kernel: usb usb8: We don't know the algorithms for LPM for this host, disabling LPM.
sep 27 13:50:35 glados kernel: usb usb8: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 6.16
sep 27 13:50:35 glados kernel: usb usb8: New USB device strings: Mfr=3, Product=2, SerialNumber=1
sep 27 13:50:35 glados kernel: usb usb8: Product: xHCI Host Controller
sep 27 13:50:35 glados kernel: usb usb8: Manufacturer: Linux 6.16.8 xhci-hcd
sep 27 13:50:35 glados kernel: usb usb8: SerialNumber: 0000:c3:00.4
sep 27 13:50:35 glados kernel: hub 8-0:1.0: USB hub found
sep 27 13:50:35 glados kernel: hub 8-0:1.0: 1 port detected
sep 27 13:50:35 glados kernel: nvme 0000:bf:00.0: platform quirk: setting simple suspend
sep 27 13:50:35 glados kernel: nvme nvme0: pci function 0000:bf:00.0
sep 27 13:50:35 glados kernel: nvme nvme0: D3 entry latency set to 10 seconds
sep 27 13:50:35 glados kernel: nvme nvme0: 8/0/0 default/read/poll queues
sep 27 13:50:35 glados kernel: nvme nvme0: Ignoring bogus Namespace Identifiers
sep 27 13:50:35 glados kernel: input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input1
sep 27 13:50:35 glados kernel:  nvme0n1: p1 p2
sep 27 13:50:35 glados kernel: usb 1-1: new full-speed USB device number 2 using xhci_hcd
sep 27 13:50:35 glados kernel: usb 3-2: new full-speed USB device number 2 using xhci_hcd
sep 27 13:50:35 glados kernel: usb 1-1: New USB device found, idVendor=27c6, idProduct=609c, bcdDevice= 1.00
sep 27 13:50:35 glados kernel: usb 1-1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
sep 27 13:50:35 glados kernel: usb 1-1: Product: Goodix Fingerprint USB Device
sep 27 13:50:35 glados kernel: usb 1-1: Manufacturer: Goodix Technology Co., Ltd.
sep 27 13:50:35 glados kernel: usb 1-1: SerialNumber: UID83291415_XXXX_MOC_B0
sep 27 13:50:35 glados kernel: usb 3-2: New USB device found, idVendor=32ac, idProduct=0002, bcdDevice= 0.00
sep 27 13:50:35 glados kernel: usb 3-2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
sep 27 13:50:35 glados kernel: usb 3-2: Product: HDMI Expansion Card
sep 27 13:50:35 glados kernel: usb 3-2: Manufacturer: Framework
sep 27 13:50:35 glados kernel: usb 3-2: SerialNumber: 11AD1D00A1D5400412320B00
sep 27 13:50:36 glados kernel: usb 3-3: new high-speed USB device number 3 using xhci_hcd
sep 27 13:50:36 glados kernel: usb 3-3: New USB device found, idVendor=32ac, idProduct=001c, bcdDevice= 1.11
sep 27 13:50:36 glados kernel: usb 3-3: New USB device strings: Mfr=3, Product=1, SerialNumber=2
sep 27 13:50:36 glados kernel: usb 3-3: Product: Laptop Webcam Module (2nd Gen)
sep 27 13:50:36 glados kernel: usb 3-3: Manufacturer: Framework
sep 27 13:50:36 glados kernel: usb 3-3: SerialNumber: FRANJBCHA15091020J
sep 27 13:50:37 glados kernel: tsc: Refined TSC clocksource calibration: 1996.218 MHz
sep 27 13:50:37 glados kernel: clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x398c73a24fd, max_idle_ns: 881590616612 ns
sep 27 13:50:37 glados kernel: clocksource: Switched to clocksource tsc
sep 27 13:50:37 glados kernel: Setting dangerous option gpu_recovery - tainting kernel
sep 27 13:50:37 glados kernel: [drm] amdgpu kernel modesetting enabled.
sep 27 13:50:37 glados kernel: amdgpu: Virtual CRAT table created for CPU
sep 27 13:50:37 glados kernel: amdgpu: Topology: Add CPU node
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: enabling device (0006 -> 0007)
sep 27 13:50:37 glados kernel: [drm] initializing kernel modesetting (IP DISCOVERY 0x1002:0x150E 0xF111:0x000B 0xC1).
sep 27 13:50:37 glados kernel: [drm] register mmio base: 0xB0400000
sep 27 13:50:37 glados kernel: [drm] register mmio size: 524288
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 0 <soc21_common>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 1 <gmc_v11_0>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 2 <ih_v6_1>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 3 <psp>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 4 <smu>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 5 <dm>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 6 <gfx_v11_0>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 7 <sdma_v6_0>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 8 <vcn_v4_0_5>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 9 <jpeg_v4_0_5>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 10 <mes_v11_0>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 11 <vpe_v6_1>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: detected ip block number 12 <isp_ip>
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: Fetched VBIOS from VFCT
sep 27 13:50:37 glados kernel: amdgpu: ATOM BIOS: 113-STRIXEMU-001
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: VPE: collaborate mode false
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: [drm] Optional firmware "amdgpu/isp_4_1_0.bin" was not found
sep 27 13:50:37 glados kernel: usb 3-5: new high-speed USB device number 4 using xhci_hcd
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: Trusted Memory Zone (TMZ) feature disabled as experimental (default)
sep 27 13:50:37 glados kernel: [drm] vm size is 262144 GB, 4 levels, block size is 9-bit, fragment size is 9-bit
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: VRAM: 512M 0x0000008000000000 - 0x000000801FFFFFFF (512M used)
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: GART: 512M 0x00007FFF00000000 - 0x00007FFF1FFFFFFF
sep 27 13:50:37 glados kernel: [drm] Detected VRAM RAM=512M, BAR=512M
sep 27 13:50:37 glados kernel: [drm] RAM width 128bits DDR5
sep 27 13:50:37 glados kernel: [drm] amdgpu: 512M of VRAM memory ready
sep 27 13:50:37 glados kernel: [drm] amdgpu: 47918M of GTT memory ready.
sep 27 13:50:37 glados kernel: [drm] GART: num cpu pages 131072, num gpu pages 131072
sep 27 13:50:37 glados kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008001700000).
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: [drm] Loading DMUB firmware via PSP: version=0x09002C01
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: Found VCN firmware Version ENC: 1.24 DEC: 9 VEP: 0 Revision: 22
sep 27 13:50:37 glados kernel: tpm_crb MSFT0101:00: Disabling hwrng
sep 27 13:50:37 glados kernel: hid: raw HID events driver (C) Jiri Kosina
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: reserve 0x8900000 from 0x8010000000 for PSP TMR
sep 27 13:50:37 glados kernel: usbcore: registered new interface driver usbhid
sep 27 13:50:37 glados kernel: usbhid: USB HID core driver
sep 27 13:50:37 glados kernel: EXT4-fs (dm-1): mounted filesystem ddbafbac-da4b-4215-8ef7-578918a839ed r/w with ordered data mode. Quota mode: none.
sep 27 13:50:37 glados kernel: hid-generic 0003:32AC:0002.0001: hiddev96,hidraw0: USB HID v1.11 Device [Framework HDMI Expansion Card] on usb-0000:c3:00.0-2/input1
sep 27 13:50:37 glados kernel: usb 3-5: New USB device found, idVendor=0e8d, idProduct=0717, bcdDevice= 1.00
sep 27 13:50:37 glados kernel: usb 3-5: New USB device strings: Mfr=5, Product=6, SerialNumber=7
sep 27 13:50:37 glados kernel: usb 3-5: Product: Wireless_Device
sep 27 13:50:37 glados kernel: usb 3-5: Manufacturer: MediaTek Inc.
sep 27 13:50:37 glados kernel: usb 3-5: SerialNumber: 000000000
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: RAS: optional ras ta ucode is not available
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: RAP: optional rap ta ucode is not available
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: SECUREDISPLAY: optional securedisplay ta ucode is not available
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: SMU is initialized successfully!
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: [drm] Display Core v3.2.334 initialized on DCN 3.5
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: [drm] DP-HDMI FRL PCON supported
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: [drm] DMUB hardware initialized: version=0x09002C01
sep 27 13:50:37 glados kernel: kfd kfd: amdgpu: Allocated 3969056 bytes on gart
sep 27 13:50:37 glados kernel: kfd kfd: amdgpu: Total number of KFD nodes to be created: 1
sep 27 13:50:37 glados kernel: amdgpu: Virtual CRAT table created for GPU
sep 27 13:50:37 glados kernel: amdgpu: Topology: Add dGPU node [0x150e:0x1002]
sep 27 13:50:37 glados kernel: kfd kfd: amdgpu: added device 1002:150e
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: SE 1, SH per SE 2, CU per SH 8, active_cu_number 16
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring vcn_unified_0 uses VM inv eng 0 on hub 8
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring jpeg_dec_0 uses VM inv eng 1 on hub 8
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring mes_kiq_3.1.0 uses VM inv eng 13 on hub 0
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: ring vpe uses VM inv eng 4 on hub 8
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: Runtime PM not available
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: amdgpu: [drm] Using custom brightness curve
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: [drm] Registered 4 planes with drm panic
sep 27 13:50:37 glados kernel: [drm] Initialized amdgpu 3.64.0 for 0000:c1:00.0 on minor 1
sep 27 13:50:37 glados kernel: fbcon: Deferring console take-over
sep 27 13:50:37 glados kernel: amdgpu 0000:c1:00.0: [drm] fb0: amdgpudrmfb frame buffer device
sep 27 13:50:37 glados kernel: fbcon: Taking over console
sep 27 13:50:37 glados kernel: [drm] pre_validate_dsc:1628 MST_DSC dsc precompute is not needed
sep 27 13:50:38 glados kernel: Console: switching to colour frame buffer device 180x60
sep 27 13:50:39 glados systemd-journald[236]: Received SIGTERM from PID 1 (systemd).
sep 27 13:50:39 glados kernel: /proc/cgroups lists only v1 controllers, use cgroup.controllers of root cgroup for v2 info
sep 27 13:50:39 glados systemd[1]: systemd 257.9 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
sep 27 13:50:39 glados systemd[1]: Detected architecture x86-64.
sep 27 13:50:39 glados systemd[1]: bpf-restrict-fs: LSM BPF program attached
sep 27 13:50:39 glados kernel: zram: Added device: zram0
sep 27 13:50:39 glados systemd[1]: /etc/systemd/system/cups.socket:5: ListenStream= references a path below legacy directory /var/run/, updating /var/run/cups/cups.sock → /run/cups/cups.sock; please update the unit file accordingly.
sep 27 13:50:39 glados systemd[1]: initrd-switch-root.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Stopped initrd-switch-root.service.
sep 27 13:50:39 glados systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
sep 27 13:50:39 glados systemd[1]: Created slice Slice /system/getty.
sep 27 13:50:39 glados systemd[1]: Created slice Slice /system/systemd-fsck.
sep 27 13:50:39 glados systemd[1]: Created slice Slice /system/systemd-zram-setup.
sep 27 13:50:39 glados systemd[1]: Created slice User and Session Slice.
sep 27 13:50:39 glados systemd[1]: Dispatch Password Requests to Console Directory Watch was skipped because of an unmet condition check (ConditionPathExists=!/run/plymouth/pid).
sep 27 13:50:39 glados systemd[1]: Started Forward Password Requests to Wall Directory Watch.
sep 27 13:50:39 glados systemd[1]: Set up automount Arbitrary Executable File Formats File System Automount Point.
sep 27 13:50:39 glados systemd[1]: Expecting device /dev/disk/by-uuid/CFB0-70D0...
sep 27 13:50:39 glados systemd[1]: Expecting device /dev/zram0...
sep 27 13:50:39 glados systemd[1]: Reached target Local Encrypted Volumes.
sep 27 13:50:39 glados systemd[1]: Stopped target initrd-fs.target.
sep 27 13:50:39 glados systemd[1]: Stopped target initrd-root-fs.target.
sep 27 13:50:39 glados systemd[1]: Stopped target initrd-switch-root.target.
sep 27 13:50:39 glados systemd[1]: Reached target Containers.
sep 27 13:50:39 glados systemd[1]: Reached target Path Units.
sep 27 13:50:39 glados systemd[1]: Reached target Remote File Systems.
sep 27 13:50:39 glados systemd[1]: Reached target Slice Units.
sep 27 13:50:39 glados systemd[1]: Listening on Process Core Dump Socket.
sep 27 13:50:39 glados systemd[1]: Listening on Credential Encryption/Decryption.
sep 27 13:50:39 glados systemd[1]: Listening on Journal Audit Socket.
sep 27 13:50:39 glados systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
sep 27 13:50:39 glados systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
sep 27 13:50:39 glados systemd[1]: Listening on udev Control Socket.
sep 27 13:50:39 glados systemd[1]: Listening on udev Kernel Socket.
sep 27 13:50:39 glados systemd[1]: Activating swap /dev/disk/by-uuid/78f65fc2-34b1-4dcc-947b-77c0acc6d415...
sep 27 13:50:39 glados systemd[1]: Mounting Huge Pages File System...
sep 27 13:50:39 glados systemd[1]: Mounting POSIX Message Queue File System...
sep 27 13:50:39 glados systemd[1]: Mounting Kernel Debug File System...
sep 27 13:50:39 glados systemd[1]: Mounting Kernel Trace File System...
sep 27 13:50:39 glados systemd[1]: Starting Create List of Static Device Nodes...
sep 27 13:50:39 glados systemd[1]: Starting Load Kernel Module configfs...
sep 27 13:50:39 glados systemd[1]: Starting Load Kernel Module drm...
sep 27 13:50:39 glados systemd[1]: Starting Load Kernel Module efi_pstore...
sep 27 13:50:39 glados systemd[1]: Starting Load Kernel Module fuse...
sep 27 13:50:39 glados systemd[1]: Starting mount-pstore.service...
sep 27 13:50:39 glados systemd[1]: plymouth-switch-root.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Stopped Plymouth switch root service.
sep 27 13:50:39 glados systemd[1]: Started Forward Password Requests to Plymouth.
sep 27 13:50:39 glados systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
sep 27 13:50:39 glados systemd[1]: Starting Journal Service...
sep 27 13:50:39 glados systemd[1]: Starting Load Kernel Modules...
sep 27 13:50:39 glados kernel: pstore: Using crash dump compression: deflate
sep 27 13:50:39 glados systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
sep 27 13:50:39 glados systemd[1]: Starting Remount Root and Kernel File Systems...
sep 27 13:50:39 glados systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
sep 27 13:50:39 glados kernel: pstore: Registered efi_pstore as persistent store backend
sep 27 13:50:39 glados systemd[1]: Starting Coldplug All udev Devices...
sep 27 13:50:39 glados systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Stopped Virtual Console Setup.
sep 27 13:50:39 glados kernel: Adding 100663292k swap on /dev/mapper/vg_system-lv_swap.  Priority:-2 extents:1 across:100663292k SS
sep 27 13:50:39 glados systemd[1]: Activated swap /dev/disk/by-uuid/78f65fc2-34b1-4dcc-947b-77c0acc6d415.
sep 27 13:50:39 glados systemd[1]: Mounted Huge Pages File System.
sep 27 13:50:39 glados systemd[1]: Mounted POSIX Message Queue File System.
sep 27 13:50:39 glados systemd[1]: Mounted Kernel Debug File System.
sep 27 13:50:39 glados systemd[1]: Mounted Kernel Trace File System.
sep 27 13:50:39 glados systemd[1]: Finished Create List of Static Device Nodes.
sep 27 13:50:39 glados systemd[1]: modprobe@configfs.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Finished Load Kernel Module configfs.
sep 27 13:50:39 glados systemd[1]: modprobe@drm.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Finished Load Kernel Module drm.
sep 27 13:50:39 glados systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Finished Load Kernel Module efi_pstore.
sep 27 13:50:39 glados systemd[1]: Mounting Kernel Configuration File System...
sep 27 13:50:39 glados systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
sep 27 13:50:39 glados kernel: fuse: init (API version 7.44)
sep 27 13:50:39 glados systemd[1]: modprobe@fuse.service: Deactivated successfully.
sep 27 13:50:39 glados systemd[1]: Finished Load Kernel Module fuse.
sep 27 13:50:39 glados systemd-journald[632]: Collecting audit messages is enabled.
sep 27 13:50:39 glados kernel: cros_ec_lpcs FRMWC004:00: loaded with quirks 00000001
sep 27 13:50:39 glados systemd[1]: Mounting FUSE Control File System...
sep 27 13:50:39 glados systemd[1]: Mounted Kernel Configuration File System.
sep 27 13:50:39 glados systemd[1]: Started Journal Service.
sep 27 13:50:39 glados kernel: EXT4-fs (dm-1): re-mounted ddbafbac-da4b-4215-8ef7-578918a839ed.
sep 27 13:50:39 glados systemd-journald[632]: Received client request to flush runtime journal.
sep 27 13:50:39 glados kernel: cros_ec_lpcs FRMWC004:00: Chrome EC device registered
sep 27 13:50:39 glados kernel: zram0: detected capacity change from 0 to 98137088
sep 27 13:50:39 glados kernel: ccp 0000:c1:00.2: enabling device (0000 -> 0002)
sep 27 13:50:39 glados kernel: input: Lid Switch as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/device:41/PNP0C09:00/PNP0C0D:00/input/input2
sep 27 13:50:39 glados kernel: ACPI: button: Lid Switch [LID0]
sep 27 13:50:39 glados kernel: input: Power Button as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input3
sep 27 13:50:39 glados kernel: ccp 0000:c1:00.2: tee enabled
sep 27 13:50:39 glados kernel: ccp 0000:c1:00.2: psp enabled
sep 27 13:50:39 glados kernel: ACPI: button: Power Button [PWRB]
sep 27 13:50:39 glados kernel: rtc_cmos 00:01: RTC can wake from S4
sep 27 13:50:39 glados kernel: thermal LNXTHERM:00: registered as thermal_zone0
sep 27 13:50:39 glados kernel: ACPI: thermal: Thermal Zone [TZ00] (22 C)
sep 27 13:50:39 glados kernel: rtc_cmos 00:01: registered as rtc0
sep 27 13:50:39 glados kernel: rtc_cmos 00:01: setting system clock to 2025-09-27T17:50:39 UTC (1758995439)
sep 27 13:50:39 glados kernel: rtc_cmos 00:01: alarms up to one month, y3k, 114 bytes nvram
sep 27 13:50:39 glados kernel: thermal LNXTHERM:01: registered as thermal_zone1
sep 27 13:50:39 glados kernel: ACPI: thermal: Thermal Zone [TZ01] (23 C)
sep 27 13:50:39 glados kernel: ACPI: AC: AC Adapter [ACAD] (off-line)
sep 27 13:50:39 glados kernel: ACPI: battery: Slot [BAT1] (battery present)
sep 27 13:50:39 glados kernel: thermal LNXTHERM:02: registered as thermal_zone2
sep 27 13:50:39 glados kernel: ACPI: thermal: Thermal Zone [TZ02] (20 C)
sep 27 13:50:39 glados kernel: thermal LNXTHERM:03: registered as thermal_zone3
sep 27 13:50:39 glados kernel: ACPI: thermal: Thermal Zone [TZ03] (39 C)
sep 27 13:50:39 glados kernel: framework_laptop: loading out-of-tree module taints kernel.
sep 27 13:50:39 glados kernel: ACPI: battery: new hook: Framework Laptop Battery Extension
sep 27 13:50:39 glados kernel: amdxdna 0000:c2:00.1: enabling device (0000 -> 0002)
sep 27 13:50:39 glados kernel: RAPL PMU: API unit is 2^-32 Joules, 2 fixed counters, 163840 ms ovfl timer
sep 27 13:50:39 glados kernel: RAPL PMU: hw unit of domain package 2^-16 Joules
sep 27 13:50:39 glados kernel: RAPL PMU: hw unit of domain core 2^-16 Joules
sep 27 13:50:39 glados kernel: mc: Linux media interface: v0.10
sep 27 13:50:39 glados kernel: kvm_amd: TSC scaling supported
sep 27 13:50:39 glados kernel: kvm_amd: Nested Virtualization enabled
sep 27 13:50:39 glados kernel: kvm_amd: Nested Paging enabled
sep 27 13:50:39 glados kernel: kvm_amd: LBR virtualization supported
sep 27 13:50:39 glados kernel: kvm_amd: Virtual VMLOAD VMSAVE supported
sep 27 13:50:39 glados kernel: kvm_amd: Virtual GIF supported
sep 27 13:50:39 glados kernel: kvm_amd: Virtual NMI enabled
sep 27 13:50:39 glados kernel: hid-generic 0018:32AC:001B.0002: hidraw1: I2C HID v1.00 Device [FRMW0005:00 32AC:001B] on i2c-FRMW0005:00
sep 27 13:50:39 glados kernel: input: FRMW0004:00 32AC:0006 Wireless Radio Control as /devices/platform/AMDI0010:01/i2c-1/i2c-FRMW0004:00/0018:32AC:0006.0003/input/input4
sep 27 13:50:39 glados kernel: input: FRMW0004:00 32AC:0006 Consumer Control as /devices/platform/AMDI0010:01/i2c-1/i2c-FRMW0004:00/0018:32AC:0006.0003/input/input5
sep 27 13:50:39 glados kernel: hid-generic 0018:32AC:0006.0003: input,hidraw2: I2C HID v1.00 Device [FRMW0004:00 32AC:0006] on i2c-FRMW0004:00
sep 27 13:50:39 glados kernel: [drm] Initialized amdxdna_accel_driver 0.0.0 for 0000:c2:00.1 on minor 0
sep 27 13:50:39 glados kernel: hid-sensor-hub 0018:32AC:001B.0002: hidraw1: I2C HID v1.00 Device [FRMW0005:00 32AC:001B] on i2c-FRMW0005:00
sep 27 13:50:39 glados kernel: Bluetooth: Core ver 2.22
sep 27 13:50:39 glados kernel: NET: Registered PF_BLUETOOTH protocol family
sep 27 13:50:39 glados kernel: Bluetooth: HCI device and connection manager initialized
sep 27 13:50:39 glados kernel: Bluetooth: HCI socket layer initialized
sep 27 13:50:39 glados kernel: Bluetooth: L2CAP socket layer initialized
sep 27 13:50:39 glados kernel: Bluetooth: SCO socket layer initialized
sep 27 13:50:39 glados kernel: intel_rapl_common: Found RAPL domain package
sep 27 13:50:39 glados kernel: intel_rapl_common: Found RAPL domain core
sep 27 13:50:39 glados kernel: amd_atl: AMD Address Translation Library initialized
sep 27 13:50:39 glados kernel: input: PIXA3854:00 093A:0274 Mouse as /devices/platform/AMDI0010:03/i2c-2/i2c-PIXA3854:00/0018:093A:0274.0004/input/input6
sep 27 13:50:39 glados kernel: input: PIXA3854:00 093A:0274 Touchpad as /devices/platform/AMDI0010:03/i2c-2/i2c-PIXA3854:00/0018:093A:0274.0004/input/input7
sep 27 13:50:39 glados kernel: hid-generic 0018:093A:0274.0004: input,hidraw3: I2C HID v1.00 Mouse [PIXA3854:00 093A:0274] on i2c-PIXA3854:00
sep 27 13:50:39 glados kernel: piix4_smbus 0000:00:14.0: SMBus Host Controller at 0xb00, revision 0
sep 27 13:50:39 glados kernel: piix4_smbus 0000:00:14.0: Using register 0x02 for SMBus port selection
sep 27 13:50:39 glados kernel: EDAC MC: Ver: 3.0.0
sep 27 13:50:39 glados kernel: i2c i2c-21: Successfully instantiated SPD at 0x50
sep 27 13:50:39 glados kernel: i2c i2c-21: Successfully instantiated SPD at 0x51
sep 27 13:50:39 glados kernel: piix4_smbus 0000:00:14.0: Auxiliary SMBus Host Controller at 0xb20
sep 27 13:50:39 glados kernel: MCE: In-kernel MCE decoding enabled.
sep 27 13:50:39 glados kernel: i2c i2c-23: Successfully instantiated SPD at 0x50
sep 27 13:50:39 glados kernel: i2c i2c-23: Successfully instantiated SPD at 0x51
sep 27 13:50:39 glados kernel: videodev: Linux video capture interface: v2.00
sep 27 13:50:39 glados kernel: usbcore: registered new interface driver btusb
sep 27 13:50:39 glados kernel: cros-charge-control cros-charge-control.4.auto: Framework charge control detected, preventing load
sep 27 13:50:39 glados kernel: bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
sep 27 13:50:39 glados kernel: Bluetooth: hci0: HW/SW Version: 0x00000000, Build Time: 20250825220109
sep 27 13:50:39 glados kernel: sp5100_tco: SP5100/SB800 TCO WatchDog Timer Driver
sep 27 13:50:39 glados kernel: sp5100-tco sp5100-tco: Using 0xfeb00000 for watchdog MMIO address
sep 27 13:50:39 glados kernel: sp5100-tco sp5100-tco: initialized. heartbeat=60 sec (nowayout=0)
sep 27 13:50:39 glados kernel: cfg80211: Loading compiled-in X.509 certificates for regulatory database
sep 27 13:50:39 glados kernel: input: PIXA3854:00 093A:0274 Mouse as /devices/platform/AMDI0010:03/i2c-2/i2c-PIXA3854:00/0018:093A:0274.0004/input/input8
sep 27 13:50:39 glados kernel: input: PIXA3854:00 093A:0274 Touchpad as /devices/platform/AMDI0010:03/i2c-2/i2c-PIXA3854:00/0018:093A:0274.0004/input/input9
sep 27 13:50:39 glados kernel: hid-multitouch 0018:093A:0274.0004: input,hidraw3: I2C HID v1.00 Mouse [PIXA3854:00 093A:0274] on i2c-PIXA3854:00
sep 27 13:50:39 glados kernel: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
sep 27 13:50:39 glados kernel: Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
sep 27 13:50:39 glados kernel: amd-pmf AMDI0103:00: No Smart PC policy present
sep 27 13:50:39 glados kernel: amd-pmf AMDI0103:00: registered PMF device successfully
sep 27 13:50:39 glados kernel: mousedev: PS/2 mouse device common for all mice
sep 27 13:50:39 glados kernel: tun: Universal TUN/TAP device driver, 1.6
sep 27 13:50:39 glados kernel: snd_acp_pci 0000:c1:00.5: enabling device (0000 -> 0002)
sep 27 13:50:39 glados kernel: spd5118 21-0050: DDR5 temperature sensor: vendor 0x06:0x32 revision 1.6
sep 27 13:50:39 glados kernel: loop: module loaded
sep 27 13:50:39 glados kernel: snd_hda_intel 0000:c1:00.1: enabling device (0000 -> 0002)
sep 27 13:50:39 glados kernel: snd_hda_intel 0000:c1:00.1: Handle vga_switcheroo audio client
sep 27 13:50:39 glados kernel: snd_hda_intel 0000:c1:00.6: enabling device (0000 -> 0002)
sep 27 13:50:39 glados kernel: spd5118 21-0051: DDR5 temperature sensor: vendor 0x06:0x32 revision 1.6
sep 27 13:50:39 glados kernel: Adding 49068540k swap on /dev/zram0.  Priority:5 extents:1 across:49068540k SSDsc
sep 27 13:50:39 glados kernel: usb 3-3: Found UVC 1.50 device Laptop Webcam Module (2nd Gen) (32ac:001c)
sep 27 13:50:39 glados kernel: snd_hda_intel 0000:c1:00.1: bound 0000:c1:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
sep 27 13:50:39 glados kernel: input: HD-Audio Generic HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:08.1/0000:c1:00.1/sound/card0/input10
sep 27 13:50:39 glados kernel: input: HD-Audio Generic HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:08.1/0000:c1:00.1/sound/card0/input11
sep 27 13:50:39 glados kernel: input: HD-Audio Generic HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:08.1/0000:c1:00.1/sound/card0/input12
sep 27 13:50:39 glados kernel: input: HD-Audio Generic HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:08.1/0000:c1:00.1/sound/card0/input13
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0: ALC285: picked fixup  for PCI SSID f111:000b
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0: autoconfig for ALC285: line_outs=1 (0x14/0x0/0x0/0x0/0x0) type:speaker
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0:    hp_outs=1 (0x21/0x0/0x0/0x0/0x0)
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0:    mono: mono_out=0x0
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0:    inputs:
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0:      Internal Mic=0x12
sep 27 13:50:39 glados kernel: snd_hda_codec_realtek hdaudioC1D0:      Headset Mic=0x19
sep 27 13:50:39 glados kernel: usbcore: registered new interface driver uvcvideo
sep 27 13:50:39 glados kernel: mt7925e 0000:c0:00.0: ASIC revision: 79250000
sep 27 13:50:39 glados kernel: mt7925e 0000:c0:00.0: HW/SW Version: 0x8a108a10, Build Time: 20250825215832a
sep 27 13:50:40 glados kernel: mt7925e 0000:c0:00.0: WM Firmware Version: ____000000, Build Time: 20250825215925
sep 27 13:50:40 glados kernel: ucsi_acpi USBC000:00: unknown error 256
sep 27 13:50:40 glados kernel: input: HD-Audio Generic Headphone as /devices/pci0000:00/0000:00:08.1/0000:c1:00.6/sound/card1/input14
sep 27 13:50:41 glados kernel: mt7925e 0000:c0:00.0 wlp192s0: renamed from wlan0
sep 27 13:50:41 glados kernel: ucsi_acpi USBC000:00: unknown error 0
sep 27 13:50:41 glados kernel: Bluetooth: hci0: Device setup in 1713573 usecs
sep 27 13:50:41 glados kernel: Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
sep 27 13:50:41 glados kernel: Bluetooth: BNEP (Ethernet Emulation) ver 1.3
sep 27 13:50:41 glados kernel: Bluetooth: BNEP socket layer initialized
sep 27 13:50:41 glados kernel: Bluetooth: MGMT ver 1.23
sep 27 13:50:41 glados kernel: NET: Registered PF_ALG protocol family
sep 27 13:50:42 glados kernel: NET: Registered PF_PACKET protocol family
sep 27 13:50:44 glados kernel: Bluetooth: RFCOMM TTY layer initialized
sep 27 13:50:44 glados kernel: Bluetooth: RFCOMM socket layer initialized
sep 27 13:50:44 glados kernel: Bluetooth: RFCOMM ver 1.11
sep 27 13:50:44 glados kernel: NET: Registered PF_QIPCRTR protocol family
sep 27 13:50:48 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:50:50 glados kernel: nvme nvme0: using unchecked data buffer
sep 27 13:50:51 glados kernel: wlp192s0: authenticate with bc:f8:7e:73:ad:4a (local address=d8:b3:2f:bd:b5:1b)
sep 27 13:50:52 glados kernel: wlp192s0: send auth to bc:f8:7e:73:ad:4a (try 1/3)
sep 27 13:50:52 glados kernel: wlp192s0: authenticated
sep 27 13:50:52 glados kernel: wlp192s0: associate with bc:f8:7e:73:ad:4a (try 1/3)
sep 27 13:50:52 glados kernel: wlp192s0: RX AssocResp from bc:f8:7e:73:ad:4a (capab=0x1511 status=0 aid=131)
sep 27 13:50:52 glados kernel: wlp192s0: associated
sep 27 13:50:52 glados kernel: wlp192s0: Limiting TX power to 21 (24 - 3) dBm as advertised by bc:f8:7e:73:ad:4a
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=31870 DF PROTO=TCP SPT=36618 DPT=445 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=21150 DF PROTO=TCP SPT=38722 DPT=139 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=64389 DF PROTO=TCP SPT=51176 DPT=62078 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=40192 DF PROTO=TCP SPT=48510 DPT=5443 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=56620 DF PROTO=TCP SPT=41122 DPT=443 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=28021 DF PROTO=TCP SPT=59218 DPT=88 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=48392 DF PROTO=TCP SPT=55128 DPT=8000 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=44843 DF PROTO=TCP SPT=39878 DPT=8080 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:58 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=30756 DF PROTO=TCP SPT=33902 DPT=80 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=30757 DF PROTO=TCP SPT=33902 DPT=80 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=44844 DF PROTO=TCP SPT=39878 DPT=8080 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=48393 DF PROTO=TCP SPT=55128 DPT=8000 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=28022 DF PROTO=TCP SPT=59218 DPT=88 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=56621 DF PROTO=TCP SPT=41122 DPT=443 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=40193 DF PROTO=TCP SPT=48510 DPT=5443 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=64390 DF PROTO=TCP SPT=51176 DPT=62078 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=21151 DF PROTO=TCP SPT=38722 DPT=139 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:50:59 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=31871 DF PROTO=TCP SPT=36618 DPT=445 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=31872 DF PROTO=TCP SPT=36618 DPT=445 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=21152 DF PROTO=TCP SPT=38722 DPT=139 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=64391 DF PROTO=TCP SPT=51176 DPT=62078 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=40194 DF PROTO=TCP SPT=48510 DPT=5443 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=56622 DF PROTO=TCP SPT=41122 DPT=443 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=28023 DF PROTO=TCP SPT=59218 DPT=88 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=48394 DF PROTO=TCP SPT=55128 DPT=8000 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=44845 DF PROTO=TCP SPT=39878 DPT=8080 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:01 glados kernel: refused connection: IN=wlp192s0 OUT= MAC=d8:b3:2f:bd:b5:1b:bc:f8:7e:73:ad:48:08:00 SRC=192.168.1.1 DST=192.168.1.248 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=30758 DF PROTO=TCP SPT=33902 DPT=80 WINDOW=64240 RES=0x00 SYN URGP=0 
sep 27 13:51:14 glados systemd-journald[632]: Time jumped backwards, rotating.
sep 27 13:51:35 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:36 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:40 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:44 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:45 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:46 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:49 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:50 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:51 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:57 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:51:59 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:00 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:01 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:02 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:05 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:06 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:09 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:10 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:12 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:13 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:17 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:18 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:20 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:21 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:27 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:30 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:31 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:32 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:33 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:34 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:36 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:37 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:38 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:39 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:41 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:42 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:43 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:44 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:46 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:47 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:48 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:49 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:51 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:52 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:53 glados kernel: pcieport 0000:00:08.3: PME: Spurious native interrupt!
sep 27 13:52:53 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:54 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:56 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:52:57 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:00 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:02 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:05 glados kernel: usb 1-1: reset full-speed USB device number 2 using xhci_hcd
sep 27 13:53:05 glados kernel: usb 1-1: reset full-speed USB device number 2 using xhci_hcd
sep 27 13:53:05 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:10 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:12 glados kernel: pcieport 0000:00:08.3: PME: Spurious native interrupt!
sep 27 13:53:12 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:14 glados kernel: pcieport 0000:00:08.3: PME: Spurious native interrupt!
sep 27 13:53:15 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:17 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:19 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:21 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:23 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:24 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:28 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:29 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:31 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:33 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:35 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:36 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:38 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:40 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:42 glados kernel: pcieport 0000:00:08.3: PME: Spurious native interrupt!
sep 27 13:53:43 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:47 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:49 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:52 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:54 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:55 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:56 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:57 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:53:59 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:54:04 glados kernel: pcieport 0000:00:08.3: PME: Spurious native interrupt!
sep 27 13:54:04 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:54:08 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:54:10 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:54:11 glados kernel: pcieport 0000:00:08.3: PME: Spurious native interrupt!
sep 27 13:54:13 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:54:15 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
sep 27 13:54:16 glados kernel: xhci_hcd 0000:c3:00.0: Refused to change power state from D0 to D3hot
```
