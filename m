From: "joey-commits" <joey-commits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Calamares FileSystemType Chooser
Date: Sat, 07 Mar 2026 17:13:49 +0000
Message-ID: <457135.c4016951889@nixpkgs.nixlore.dev>
In-Reply-To: <457135@nixpkgs.nixlore.dev>
References: <457135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457135#issuecomment-4016951889
X-GitHub-Login: joey-commits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I first want to thank you for all the work you did creating this filesystem chooser.
I have recently tested this using an unstable graphical iso and a number of things seem to have regressed, and I wanted to document them here.
I tested on EFI hardware, and I also tested legacy boot via qemu using a completely empty disk in all cases.
When installing on efi hardware using the ext4 and btrfs graphical options, I noticed that a partition of size 1 gb formatted with ext4 is created and not used. I think this may be the partition that is used as /boot in legacy systems.
I also noticed that when installing on efi and legacy systems using the BTRFS graphical option in the installer, the compress and noatime mount options do not persist to the installed system.
One question I have, when specifically did you find that nixos-generate-config generated incorrect subvolume names? I bypassed the fix_btrfs_subvolumes function for testing that you added in main.py and did encrypted and unencrypted installs. In these tests, the subvolume names did not have a "/" before them. I also had no trouble booting any of these installs. It would be good to document the exact combination of hardware and installer options you found that causes nixos-generate-config to generate incorrect subvolume names. If it has been fixed, it would be ideal to remove this workaround from main.py
