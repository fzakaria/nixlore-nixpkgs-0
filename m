From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: fix darwin build with system jemalloc
Date: Wed, 18 Nov 2026 13:07:12 +0000
Message-ID: <589902.rc4614374346@nixpkgs.nixlore.dev>
In-Reply-To: <589902.rc4614048749@nixpkgs.nixlore.dev>
References: <589902@nixpkgs.nixlore.dev> <589902.rc4614048749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589902#discussion_r4614374346
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningcss/package.nix b/pkgs/by-name/li/lightningcss/package.nix
> @@ -39,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--lib"
>    ];
>  
> +  env = {
> +    # jemalloc-sys 0.3.2 expects unprefixed symbols when JEMALLOC_OVERRIDE is set,
> +    # so use jemalloc (unprefixed on darwin) instead of the _rjem_-prefixed rust-jemalloc-sys
> +    JEMALLOC_OVERRIDE = lib.optionalString stdenv.hostPlatform.isDarwin "${lib.getLib jemalloc}/lib/libjemalloc${stdenv.hostPlatform.extensions.sharedLibrary}";

Good point, done! Thank you
