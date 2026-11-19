From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: fix darwin build with system jemalloc
Date: Thu, 19 Nov 2026 02:29:25 +0000
Message-ID: <589902.rc4623591899@nixpkgs.nixlore.dev>
In-Reply-To: <589902.rc4621167111@nixpkgs.nixlore.dev>
References: <589902@nixpkgs.nixlore.dev> <589902.rc4621167111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589902#discussion_r4623591899
X-GitHub-Login: NickCao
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

Ok GPT 6.2 Sol says this is a bug in the build script of jemalloc-sys 0.3.2. We should ask upstream to update it.
