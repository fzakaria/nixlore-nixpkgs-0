From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: Remove BIOS boot partition
Date: Thu, 12 Mar 2026 04:39:35 +0000
Message-ID: <499070.c4043916473@nixpkgs.nixlore.dev>
In-Reply-To: <499070@nixpkgs.nixlore.dev>
References: <499070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499070#issuecomment-4043916473
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test this considering you made such a rushed change?

This partition was deliberately added in #475297 after testing BIOS/GRUB and EFI/systemd-boot across ext4, btrfs, xfs and f2fs in QEMU. It wasn't accidental.

It exists to give GRUB a reliable ext4 /boot on BIOS systems. Without it, btrfs installs are prone to failure given the known limitations of GRUB's btrfs support. I didn't reproduce the unused encrypted partition behavior described here in any of those configurations.

Removing it unconditionally without reproducing the issue or consulting the author of the original change is premature. If the concern is EFI and encryption specifically, the fix should be scoped there. Not a blanket removal that introduces a regression risk on BIOS/btrfs installs.
