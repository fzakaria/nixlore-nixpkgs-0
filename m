From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 20:03:10 +0000
Message-ID: <439700.c3250599753@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3250599753
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd-boot always need to install kernel/initrd/dtb to EFI partion, so installDeviceTree essentially means loadDeviceTree for systemd-boot. For grub/limine implemention, i think the word loadDeviceTree would be more appropriate. Now boot.loader.systemd-boot.installDeviceTree default to `with config.hardware.deviceTree; enable && name != null`, it's a intermediate variable for explicitly enable/disable deviceTree override support for efi bootloader. I would suggest using the name boot.loader.efi.loadDeviceTree.

It is not always the case that systemd-boot should install the devicetree blob. For platforms that have the DTB (that linux would use) built into the firmware, and exposed via the [UEFI configuration table](https://uefi.org/specs/UEFI/2.10/04_EFI_System_Table.html#efi-configuration-table-properties-table), it is not necessary that we install a devicetree to the ESP at all. The name `installDeviceTree` is not meant to describe what happens when the bootloader is ran, but rather what happens when the bootloader install programs (that we write) run, i.e. whether or not we _install_ the devicetree blob to the ESP. The description says this as well (https://github.com/nixos/nixpkgs/blob/231bf43f72ff6cbc22bfb4f3ba4249cba5ef8375/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L251). I think this name applies to both systemd-boot and grub alike.
