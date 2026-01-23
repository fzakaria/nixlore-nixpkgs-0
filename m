From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_installer:_sd-image-aarch64:_confusing_split_between_generi?= =?utf-8?q?c_and_Raspberry_Pi=E2=80=93specific_SD_image_modules?=
Date: Fri, 23 Jan 2026 01:57:00 +0000
Message-ID: <482740.c3787758660@nixpkgs.nixlore.dev>
In-Reply-To: <482740@nixpkgs.nixlore.dev>
References: <482740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482740#issuecomment-3787758660
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point I believe it would be unwise to drop extlinux in favor of UEFI support in the name of "standard boot paths". I'll skip reiterating the differences but what we call generic-extlinux-compatible does Just Work (tm) on Good U-Boot (tm) and is perfectly fine [as a de facto standard](https://docs.u-boot.org/en/latest/develop/bootstd/extlinux.html).

Long term speaking, I am in support of dropping the rpi firmware from these images. Maybe `pkgs.raspberrypifw` can stay (see e.g. `m1n1`, but that one is built from source and has customization options, so it isn't exactly the same situation), but it is expected, desirable even, that the users be very aware of sd-only boot on rpi have some special stuff going on.

Names subject to bikeshedding, having both `sd-image-aarch64-extlinux` and `sd-image-aarch64-efi` would meet most needs after demoting the rpi firmware partition to nixos-hardware.
