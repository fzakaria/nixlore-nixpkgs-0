From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Fri, 31 Oct 2025 09:28:29 +0000
Message-ID: <439700.c3472103370@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3472103370
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generic-extlinux-compatible can specify both fdtfile or fdtdir. loadDeviceTree=true is equivalent to use fdtfile in extlinux.conf.

We have mainly 5 bootloader in nixos:
1. extlinux compatible
2. grub/grub-efi
3. systemd-boot
4. limine
5. rEFInd

Only rEFInd does not support loadDeviceTree (limine and grub to be implemented), loadDevcieTree just take no effect on rEFInd. We can warn user if they set boot.loader.refind.enable = true and boot.loader.loadDeviceTree = true.
