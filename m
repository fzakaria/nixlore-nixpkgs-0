From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Sat, 07 Feb 2026 18:49:52 +0000
Message-ID: <486572.c3865082460@nixpkgs.nixlore.dev>
In-Reply-To: <486572@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#issuecomment-3865082460
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't get the installer to send anything via `netconsole` even in the working configuration (but the same options worked on a Debian installation), but I think `keep_bootcon` got me somewhere.

I think the disc drive doesn't get recognised early into the boot process, so it just hangs there and waits. The drive is attached via IDE / PATA / "Ultra ATA/100" / however you want to call it, while everything else goes via SATA:

```
Feb 07 18:23:03 nixos kernel: ata1: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
Feb 07 18:23:03 nixos kernel: ata1.00: ATA-8: SAMSUNG HD501LJ, CR100-10, max UDMA7
Feb 07 18:23:03 nixos kernel: ata1.00: 976773168 sectors, multi 16: LBA48 NCQ (depth 0/32)
Feb 07 18:23:03 nixos kernel: ata1.00: configured for UDMA/133
Feb 07 18:23:03 nixos kernel: scsi 0:0:0:0: Direct-Access     ATA      SAMSUNG HD501LJ  0-10 PQ: 0 ANSI: 5

[once userspace is reached]

Feb 07 18:23:14 nixos kernel: pata-pci-macio 0001:03:0d.0: enabling device (0010 -> 0012)
Feb 07 18:23:14 nixos kernel: pata-pci-macio 0001:03:0d.0: Activating pata-macio chipset K2 ATA-6, Apple bus ID 3
Feb 07 18:23:14 nixos kernel: scsi host5: pata_macio
Feb 07 18:23:14 nixos kernel: ata5: PATA max UDMA/100 irq 39 lpm-pol 0
Feb 07 18:23:15 nixos kernel: ata5.00: ATAPI: PIONEER DVD-RW  DVR-109, A912, max UDMA/66
Feb 07 18:23:15 nixos kernel: scsi 5:0:0:0: CD-ROM            PIONEER  DVD-RW  DVR-109  A912 PQ: 0 ANSI: 5
```

[Debian's Kconfig](https://salsa.debian.org/kernel-team/linux/-/blob/fe2932a9bbbb0e9008c01716564ff187b594dc18/debian/config/kernelarch-powerpc/config#L77) says `y` to [`CONFIG_ATA`](https://github.com/torvalds/linux/blob/e7aa57247700733e52a8e2e4dee6a52c2a76de02/drivers/ata/Kconfig#L14-L30) and [`CONFIG_PATA_MACIO`](https://github.com/torvalds/linux/blob/e7aa57247700733e52a8e2e4dee6a52c2a76de02/drivers/ata/Kconfig#L805-L812), will build a kernel with these overnight and check if that fixes the booting issue for good.
