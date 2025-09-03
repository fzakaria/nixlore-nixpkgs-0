From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 16:52:12 +0000
Message-ID: <439700.c3250018373@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3250018373
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern is whether we should rename boot.loader.systemd-boot.installDeviceTree to boot.loader.efi.installDeviceTree. In my opinion, for the grub/limine implementation, it’s not essential for bootloader to install dtb into the EFI partition.
We can have a minimal 4 MB EFI partition containing only grub.efi, while keeping /boot and /nix/store on a single Btrfs partition. In that case, we don’t install the device tree into EFI but instead load the DTB directly from the Nix store.
Having option boot.loader.efi.installDeviceTree really confuse me for grub deviceTree loader implemention in https://github.com/NixOS/nixpkgs/pull/403746
