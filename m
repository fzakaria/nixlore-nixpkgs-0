From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdf: unvendor brotli; clean up
Date: Tue, 03 Nov 2026 15:44:14 +0000
Message-ID: <582656.rc4456962247@nixpkgs.nixlore.dev>
In-Reply-To: <582656.rc4456462626@nixpkgs.nixlore.dev>
References: <582656@nixpkgs.nixlore.dev> <582656.rc4456462626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582656#discussion_r4456962247
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
> @@ -20,20 +22,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    rustPlatform.bindgenHook
>      cairo
> +    brotli
>    ];
>  
> -  # Tests depend on cpuprofiler, which is not packaged in nixpkgs
> -  doCheck = false;
> +  env.CARGO_FEATURE_SYS_LIB_BROTLI = "1";

Felt like it might be out of scope and put unneeded burden on the maintainer of the nix package
