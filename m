From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot/limine: improve module
Date: Sun, 01 Mar 2026 02:56:44 +0000
Message-ID: <494822.c3978931048@nixpkgs.nixlore.dev>
In-Reply-To: <494822@nixpkgs.nixlore.dev>
References: <494822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494822#issuecomment-3978931048
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@programmerlexi - for Xen with secureboot we'd need to use the UKIs for Xen, we do build these: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/xen-boot-builder.sh#L92

The current secureboot/UKI build code for Xen is tied to the Xen module's systemd-boot support unfortunately. We could extract it out so it was callable via other bootloaders, or provide a script to generate it for Limine, there's a couple of options, but it's only generated for systemd-boot currently.

Until then, a simple assert if secure boot, Xen and Limine's EFI support is enabled might be a good option to at least make it clear the combination is not supported, and we could skip Xen EFI entries if secureboot is enabled in the EFI config generation code in the Limine module.

Let me know if I can help with that one, happy to dig into it based on how you'd like it to work for Limine.
