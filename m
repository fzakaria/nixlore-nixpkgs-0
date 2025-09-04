From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Thu, 04 Sep 2025 00:49:59 +0000
Message-ID: <439700.c3251246122@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3251246122
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By saying "always" i mean if systemd-boot need to use the keyword devicetree in boot entries, it always has to install dtb to EFI partition as systemd-boot can not read ext4/btrfs/xfs in rootfs partition. So the description 
```
        Install the devicetree blob specified by `config.hardware.deviceTree.name`
        to the ESP and instruct systemd-boot to pass this DTB to linux.
```
make sense for systemd-boot. However, this is not the case for grub/limine which can load dtb directly from rootfs.

Both efi bootloadr (sd-boot,grub,limine) support specifying devicetree when executing the kernel. A more general option name to describle the common behavior would be `boot.loader.efi.loadDeviceTree`: Instruct efi bootloader to load the devicetree blob specified by `config.hardware.deviceTree.name`, for later use by a Linux kernel.

ref 
- sd-boot: https://uapi-group.org/specifications/specs/boot_loader_specification/#type-1-boot-loader-specification-entries
- grub: https://www.gnu.org/software/grub/manual/grub/html_node/devicetree.html
- limine: https://codeberg.org/Limine/Limine/src/commit/e01e8309910dd4c2514ff3e3971a7ee15e0a61bc/CONFIG.md?display=source#L214
