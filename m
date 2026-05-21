From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF-xen: init
Date: Thu, 21 May 2026 09:04:30 +0000
Message-ID: <521333.c4506519528@nixpkgs.nixlore.dev>
In-Reply-To: <521333@nixpkgs.nixlore.dev>
References: <521333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521333#issuecomment-4506519528
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said before this looks perfectly alright to me, but a few more thoughts for clarity:

> OVMF as the PVH image/bootloader, on the other hand, gives more freedom. It allows the use of more standard UEFI bootloaders (systemd-boot, Limine, ...), and maybe even other operating systems if compatible with Xen PVH.

If Nixpkgs ever chooses to drop GRUB entirely, due to its age, maintenance issues and/or security issues, this OVMF will be a good "almost drop-in" replacement. For now, I think we have the capacity to maintain both.

> Right now the package is somehow sketchy. It's reused from the [earlier implementation](https://github.com/NixOS/nixpkgs/blob/d7a713c0b7e47c908258e71cba7a2d77cc8d71d5/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix) of pkgs.OVMF-cloud-hypervisor while a few months ago the OVMF for CH package [was turned to a standalone package](https://github.com/NixOS/nixpkgs/commit/66ee3dd76ddc2325ce8b7ac6ce1dae35932c4f05) after new maintainers' adoption.

It honestly seems fine to me. I accompanied the whole cloud-hypervisor thingy when it happened and while there are some minor improvements we can make to the main derivation to make these spin-offs better, this is fine for now.

> Also, by using OVMF.override there might be no room to plug a proper meta, and the package search will render the meta from pkgs.OVMF.

As I mentioned, we can improve this later with more overridable attributes or even just with `overrideAttrs`.

> The last nitpick is the package name: using OVMF-xen for parity with OVMF-cloud-hypervisor. This is also opened to discussions.

I approve of the name.
