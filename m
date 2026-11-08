From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciel: use system zstd
Date: Sun, 08 Nov 2026 10:18:55 +0000
Message-ID: <584882.rc4505857661@nixpkgs.nixlore.dev>
In-Reply-To: <584882.patch.334afc1c2939@nixpkgs.nixlore.dev>
References: <584882@nixpkgs.nixlore.dev> <584882.patch.334afc1c2939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584882#discussion_r4505857661
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciel/package.nix b/pkgs/by-name/ci/ciel/package.nix
> @@ -42,9 +43,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    zstd
>      zlib
>    ];
>  
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +

I am pretty sure this isn't needed, as this should already be set by the Cargo hooks
