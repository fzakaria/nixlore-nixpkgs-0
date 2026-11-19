From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: fix darwin build with system jemalloc
Date: Thu, 19 Nov 2026 08:04:31 +0000
Message-ID: <589902.rc4625893248@nixpkgs.nixlore.dev>
In-Reply-To: <589902.rc4621167111@nixpkgs.nixlore.dev>
References: <589902@nixpkgs.nixlore.dev> <589902.rc4621167111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589902#discussion_r4625893248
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

Indeed, it seems to be a bug in jemalloc-sys 0.3.2. I prepared a fix upstream (switching to tikv-jemallocator, iedame/lightningcss@47ae6ba2ba49c0a6aa6cfe5bcec9f604a45cd199), and with it we could use rust-jemalloc-sys here instead.

 I tested it on aarch64-darwin. But opening PRs is currently restricted to collaborators, and I can’t create an issue either. For now this fixes it here. Considering JohnRTitor's [parcel-bundler/lightningcss#713](https://github.com/parcel-bundler/lightningcss/issues/713) has been open since 2024, I’m not very optimistic about it landing soon anyway.
