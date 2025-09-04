From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Thu, 04 Sep 2025 05:07:58 +0000
Message-ID: <439700.c3251894911@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3251894911
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is not the case for grub/limine which can load dtb directly from rootfs

In theory, systemd-boot can do this as well with [XBOOTLDR](https://wiki.archlinux.org/title/Systemd-boot#Installation_using_XBOOTLDR), where the DTB could live on something like ext4. For the argument you're making about being able to pull the DTB directly out of the nix store, while I agree that some boot loaders have the capability of doing this, I am against this for a few reasons:
- it is inflexible for doing things like LUKS full-disk encryption, which not every boot loader supports (or wants to support, since the initrd is really the place where LUKS things should happen)
- the same argument could be made for the kernel and initrd, which are both also in the nix store and are much larger files compared to the DTB
- the DTB is a property of how the kernel is invoked, just like the kernel and initrd, and as such should live alongside the kernel and initrd

As for the naming of the option, while I would like to stay detached from the bootloader implementation of what it _does_ with the DTB, `loadDeviceTree` sounds reasonable enough, so I'd like to move forward with this. I'd argue that this should go into `boot.loader.loadDeviceTree`, since this isn't strictly tied to UEFI, does that sound good to you?
