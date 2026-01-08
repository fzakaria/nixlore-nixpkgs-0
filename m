From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: mark the firmware partition as bootable, not root
Date: Thu, 08 Jan 2026 20:18:02 +0000
Message-ID: <477779.c3725603661@nixpkgs.nixlore.dev>
In-Reply-To: <477779@nixpkgs.nixlore.dev>
References: <477779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477779#issuecomment-3725603661
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave:.

I'm not involved with contributions and maintaining NixOS anymore, but since I do have the domain-specific knowledge, I'll still answer.

But first, can you tell us how:

 - You have verified that this change *works*?
 - What exact setup you are using where this *does not work*?

* * *

> I changed the sd card image creation script so that the firmware (/boot) partition is marked as bootable, and not root partition. The current code creates sd images with non-bootable firmware partition, and u-boot can't find it.

Be careful, the FAT32 "firmware" partition is not what it may look like you think it would be used for. It holds *only* the "firmware" files for the Raspberry Pi family of devices since they are very inconvenient to work with.

 - https://github.com/NixOS/nixpkgs/blob/984a6ddfa998756cd29d50080f66744e947711a4/nixos/modules/installer/sd-card/sd-image.nix#L7-L9
 - https://github.com/NixOS/nixpkgs/blob/984a6ddfa998756cd29d50080f66744e947711a4/nixos/modules/installer/sd-card/sd-image.nix#L38-L43
 - https://github.com/NixOS/nixpkgs/blob/984a6ddfa998756cd29d50080f66744e947711a4/nixos/modules/installer/sd-card/sd-image.nix#L87-L90

The files that U-Boot will use to boot *should be* in the rootfs. (Unless I am missing a related change in Nixpkgs.)
