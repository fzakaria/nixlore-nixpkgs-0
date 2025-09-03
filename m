From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 17:05:49 +0000
Message-ID: <439700.c3250069822@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3250069822
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-boot always need to install kernel/initrd/dtb to EFI partion, so installDeviceTree essentially means loadDeviceTree for systemd-boot.  For grub/limine implemention, i think the word loadDeviceTree would be more appropriate.
Now boot.loader.systemd-boot.installDeviceTree default to `with config.hardware.deviceTree; enable && name != null`,
it's a intermediate variable for explicitly enable/disable deviceTree override support for efi bootloader.
I would suggest using the name  boot.loader.efi.loadDeviceTree.
