From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: fix darwin build with system jemalloc
Date: Wed, 18 Nov 2026 21:51:09 +0000
Message-ID: <589902.rc4621347001@nixpkgs.nixlore.dev>
In-Reply-To: <589902.rc4621167111@nixpkgs.nixlore.dev>
References: <589902@nixpkgs.nixlore.dev> <589902.rc4621167111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589902#discussion_r4621347001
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

I tried it, but it fails:

> error: linking with `…/clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
>   = note: Undefined symbols for architecture arm64:
>             "_mallocx", referenced from: …
>             "_rallocx", referenced from: …
>             "_sdallocx", referenced from: …

Plain jemalloc is the only unprefixed one on darwin.
