From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleur: use system zstd
Date: Sun, 08 Nov 2026 10:18:43 +0000
Message-ID: <584879.rc4505857169@nixpkgs.nixlore.dev>
In-Reply-To: <584879.patch.52f05fa61448@nixpkgs.nixlore.dev>
References: <584879@nixpkgs.nixlore.dev> <584879.patch.52f05fa61448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584879#discussion_r4505857169
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
> @@ -26,8 +27,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      libgit2
> +    zstd
>    ];
>  
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +

I am pretty sure this isn't needed, as this should already be set by the Cargo hooks
