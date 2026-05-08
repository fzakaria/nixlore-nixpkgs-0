From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: re-install grub on package change
Date: Fri, 08 May 2026 11:01:27 +0000
Message-ID: <495788.c4405894067@nixpkgs.nixlore.dev>
In-Reply-To: <495788@nixpkgs.nixlore.dev>
References: <495788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495788#issuecomment-4405894067
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My hypothesis is that the commit itself is not a root cause, but the root trigger that causes a – until now – silently-wrong grub config to take effect.

I was thinking of something similar, but I don't know what that would be.

---

> You are using legacy/BIOS boot, correct?

No, I'm using UEFI. I also just checked to make sure and dmesg shows indeed that I booted via UEFI.

> please provide fdisk -l /dev/nvme0n1

I attached the whole `fdisk -l` output, because I'm using BTRFS raid0 and the layout of the two disks is not the same.

```
Disk /dev/nvme1n1: 931.51 GiB, 1000204886016 bytes, 1953525168 sectors
Disk model: CT1000P1SSD8                            
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: gpt
Disk identifier: 667E9D46-4B07-4706-AC4B-E25BAF7878DD

Device           Start        End    Sectors   Size Type
/dev/nvme1n1p1    2048       4095       2048     1M BIOS boot
/dev/nvme1n1p2    4096    2101247    2097152     1G EFI System
/dev/nvme1n1p3 2101248 1953523711 1951422464 930.5G Linux filesystem


Disk /dev/nvme0n1: 931.51 GiB, 1000204886016 bytes, 1953525168 sectors
Disk model: Samsung SSD 980 1TB                     
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 16384 bytes / 131072 bytes
Disklabel type: gpt
Disk identifier: C6E01CE7-F0A7-44A3-980D-E838BF7190D6

Device         Start        End    Sectors   Size Type
/dev/nvme0n1p1  2048 1953523711 1953521664 931.5G Linux filesystem
```

> all your boot.loader.grub option values from your config.

```nix
      grub = {
        enable = true;
        efiSupport = true;
        device = "/dev/nvme0n1";
      };
```

---

While looking at this data I noticed something very strange: My disko config specifies /dev/nvme0n1 to have the BIOS and EFI partitions, but on my currently running system /dev/nvme1n1 has them!

So the grub failure now makes sense to me, since my config tells it to install to a device that doesn't have the appropriate partitions.

Maybe this means this PR is indeed not at fault and it only surfaced my configuration issue.
