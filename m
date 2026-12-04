From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: expand-root-partition - rely directly upon the kernel
Date: Fri, 04 Dec 2026 12:59:53 +0000
Message-ID: <590509.c7412214485@nixpkgs.nixlore.dev>
In-Reply-To: <590509@nixpkgs.nixlore.dev>
References: <590509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590509#issuecomment-7412214485
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked on my RPi5:
```
● expand-root-partition.service - Grow the root partition and filesystem to fill the SD card
     Loaded: loaded (/etc/systemd/system/expand-root-partition.service; enabled; preset: ignored)
     Active: active (exited) since Thu 2026-11-05 13:25:30 UTC; 4 weeks 0 days ago
 Invocation: 598824ef05fb454ebb131cc3e19c1111
    Process: 519 ExecStart=/nix/store/h9m4bs15qpnkbpkq5f8mnh6swd2lzavf-unit-script-expand-root-partition-start/bin/expand-root-partition-start (code=ex>
   Main PID: 519 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 12.5M read, 27.2M written
   Mem peak: 16M
        CPU: 98ms

Nov 05 13:25:25 rpi5-nixos expand-root-partition-start[547]: The partition table has been altered.
Nov 05 13:25:25 rpi5-nixos expand-root-partition-start[547]: Calling ioctl() to re-read partition table.
Nov 05 13:25:25 rpi5-nixos expand-root-partition-start[547]: Re-reading the partition table failed.: Device or resource busy
Nov 05 13:25:25 rpi5-nixos expand-root-partition-start[547]: The kernel still uses the old table. The new table will be used at the next reboot or afte>
Nov 05 13:25:25 rpi5-nixos expand-root-partition-start[547]: Syncing disks.
Nov 05 13:25:25 rpi5-nixos expand-root-partition-start[590]: resize2fs 1.47.4 (6-Mar-2025)
Nov 05 13:25:30 rpi5-nixos expand-root-partition-start[590]: Filesystem at /dev/mmcblk0p2 is mounted on /; on-line resizing required
Nov 05 13:25:30 rpi5-nixos expand-root-partition-start[590]: old_desc_blocks = 1, new_desc_blocks = 15
Nov 05 13:25:30 rpi5-nixos expand-root-partition-start[590]: The filesystem on /dev/mmcblk0p2 is now 30401536 (4k) blocks long.
Nov 05 13:25:30 rpi5-nixos systemd[1]: Finished Grow the root partition and filesystem to fill the SD card.
```
