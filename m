From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 16:22:08 +0000
Message-ID: <522698.rc3282715412@nixpkgs.nixlore.dev>
In-Reply-To: <522698.patch.a3e601eb4e4f@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev> <522698.patch.a3e601eb4e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#discussion_r3282715412
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ovmf/generic.nix b/pkgs/applications/virtualization/ovmf/generic.nix
> @@ -1,83 +1,86 @@
> [...]
> -  # should change to a NixOS cert once we have our
> -  # own secure boot signing infrastructure.
> -  #
> -  # Ignored if msVarsTemplate is false.
> -  vendorPkKek ? "$NIX_BUILD_TOP/debian/PkKek-1-Debian.pem",
> +  # "split" = produces ${fwPrefix}_CODE.fd + ${fwPrefix}_VARS.fd (qemu/xen).
> +  # "single" = produces a single merged ${fwPrefix}.fd (cloud-hypervisor).
> +  firmwareLayout ? "split",

We can enforce this with `lib.assertOneOf`.
