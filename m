From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacetimedb: fix system libraries + darwin build
Date: Mon, 16 Nov 2026 18:22:36 +0000
Message-ID: <588610.rc4589719106@nixpkgs.nixlore.dev>
In-Reply-To: <588610.rc4587405573@nixpkgs.nixlore.dev>
References: <588610@nixpkgs.nixlore.dev> <588610.rc4587405573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588610#discussion_r4589719106
X-GitHub-Login: akotro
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

Added a patch that updates the git2 crate. I'll look into getting this into upstream as well.
