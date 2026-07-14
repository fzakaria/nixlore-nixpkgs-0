From: "CyberKite" <CyberKite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot NixOS Live ISO image from GRUB
Date: Tue, 14 Jul 2026 15:14:09 +0000
Message-ID: <459766.c4970805033@nixpkgs.nixlore.dev>
In-Reply-To: <459766@nixpkgs.nixlore.dev>
References: <459766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459766#issuecomment-4970805033
X-GitHub-Login: CyberKite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to mark as not stale, still reproducible with the current ISO (I only tried minimal)

GRUB loopback booting reaches the installer kernel, and the kernel command line contains the expected findiso=/path/to/image.iso, but the systemd-based initrd still times out waiting for /dev/disk/by-label/nixos-minimal-…

I also moved the ISO from ext4 to FAT32 and, from the emergency shell, made sure that the FAT32 partition itself is mountable, so fs drivers aren't the issue

As far as I can tell, the ISO's GRUB configuration should support loopback via findiso=, but the systemd initrd seems not to. 

IMO either the loopback-specific GRUB logic should be removed if it is unsupported with systemd stage 1, or the initrd should get support for findiso=.
