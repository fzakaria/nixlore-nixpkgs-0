From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 16:19:48 +0000
Message-ID: <522698.rc3282700855@nixpkgs.nixlore.dev>
In-Reply-To: <522698.patch.a3e601eb4e4f@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev> <522698.patch.a3e601eb4e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#discussion_r3282700855
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ovmf/default.nix b/pkgs/applications/virtualization/ovmf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    firmwarePrefixByCpu = {
> +      x86_64 = "CLOUDHV";
> +      aarch64 = "CLOUDHV_EFI";
> +    };
> +    firmwareLayout = "single";
> +    meta = {
> +      description = "UEFI firmware for Cloud Hypervisor";
> +      platforms = lib.subtractLists lib.platforms.i686 edk2.meta.platforms;

I believe this is the same as the `platforms` in the generic builder?
