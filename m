From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacetimedb: fix system libraries + darwin build
Date: Mon, 16 Nov 2026 15:03:32 +0000
Message-ID: <588610.rc4587405573@nixpkgs.nixlore.dev>
In-Reply-To: <588610.patch.e8402944d8b6@nixpkgs.nixlore.dev>
References: <588610@nixpkgs.nixlore.dev> <588610.patch.e8402944d8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588610#discussion_r4587405573
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -42,35 +43,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    zstd
> +    rust-jemalloc-sys
>    ];
>  
> +  # libgit2-sys 0.17 needs libgit2 1.8, nixpkgs has 1.9, so use the vendored copy
> +  preBuild = ''
> +    export LIBGIT2_NO_VENDOR=0
> +  '';

I would prefer if we would patch the dependency to work with our version.
(And ideally sent a patch upstream)
Vendoring should be a last resort.
