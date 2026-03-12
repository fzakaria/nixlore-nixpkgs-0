From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: Remove BIOS boot partition
Date: Thu, 12 Mar 2026 08:07:39 +0000
Message-ID: <499070.c4044781167@nixpkgs.nixlore.dev>
In-Reply-To: <499070@nixpkgs.nixlore.dev>
References: <499070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499070#issuecomment-4044781167
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want `/boot` on legacy boot, we should move the ESP to `/efi` for new installs, and use FAT32 for an unconditional `/boot`, because e.g. Limine deliberately only supports FAT and ISO9660 and `systemd-boot` expects a FAT XBOOTLDR `/boot` on UEFI systems. That will work with Calamares and matches systemd upstream’s recommendations.

Adding an ext4 `/boot` will further our coupling with the headache that is GRUB and is surely a revert‐worthy regression if it ends up present and unused on the common case of new UEFI installations.
