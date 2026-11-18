From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: fix darwin build with system jemalloc
Date: Wed, 18 Nov 2026 21:56:05 +0000
Message-ID: <589902.rc4621399461@nixpkgs.nixlore.dev>
In-Reply-To: <589902.rc4621167111@nixpkgs.nixlore.dev>
References: <589902@nixpkgs.nixlore.dev> <589902.rc4621167111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589902#discussion_r4621399461
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningcss/package.nix b/pkgs/by-name/li/lightningcss/package.nix
> @@ -39,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--lib"
>    ];
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    # jemalloc-sys 0.3.2 expects unprefixed symbols when JEMALLOC_OVERRIDE is set,
> +    # so use jemalloc (unprefixed on darwin) instead of the _rjem_-prefixed rust-jemalloc-sys
> +    JEMALLOC_OVERRIDE = "${lib.getLib jemalloc}/lib/libjemalloc${stdenv.hostPlatform.extensions.sharedLibrary}";

`rust-jemalloc-sys-unprefixed` is still `_rjem_-prefixed` on darwin, since unprefixed is ignored there: https://github.com/NixOS/nixpkgs/blob/4b4925d3f5d8a86a72e42e2011392cbee3667f17/pkgs/by-name/ru/rust-jemalloc-sys/package.nix#L11-L17
