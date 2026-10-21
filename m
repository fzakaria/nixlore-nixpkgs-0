From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moltenvk: use a custom namespace for SPIRV-Cross
Date: Wed, 21 Oct 2026 22:25:15 +0000
Message-ID: <574016.rc4342601553@nixpkgs.nixlore.dev>
In-Reply-To: <574016.patch.cfb6feeacb8f@nixpkgs.nixlore.dev>
References: <574016@nixpkgs.nixlore.dev> <574016.patch.cfb6feeacb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574016#discussion_r4342601553
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
> @@ -19,6 +19,15 @@
>    enablePrivateAPIUsage ? true,
>  }:
>  
> +let
> +  # SPIRV-Cross is statically linked. Use the MoltenVK custom namespace to avoid conflicts with applications
> +  # that vendor SPIRV-Cross and don’t use a custom namespace.
> +  # Fixes https://github.com/NixOS/nixpkgs/issues/485083
> +  MKV_spirv-cross = spirv-cross.override {

Probably meant to write MVK instead of MKV
