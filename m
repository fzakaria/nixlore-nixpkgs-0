From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moltenvk: use a custom namespace for SPIRV-Cross
Date: Thu, 22 Oct 2026 03:54:55 +0000
Message-ID: <574016.rc4344385848@nixpkgs.nixlore.dev>
In-Reply-To: <574016.rc4342601553@nixpkgs.nixlore.dev>
References: <574016@nixpkgs.nixlore.dev> <574016.rc4342601553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574016#discussion_r4344385848
X-GitHub-Login: reckenrode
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

I fixed the typo.
