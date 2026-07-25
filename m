From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.shishi: fix build
Date: Sat, 25 Jul 2026 15:07:35 +0000
Message-ID: <543385.rc3650387356@nixpkgs.nixlore.dev>
In-Reply-To: <543385.rc3650163300@nixpkgs.nixlore.dev>
References: <543385@nixpkgs.nixlore.dev> <543385.rc3650163300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543385#discussion_r3650387356
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
> @@ -66,7 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT";
> +  # gnulib's crc.c exports a "crc32" symbol (unused by shishi, which only calls crc32_update_no_xor).
> +  # On static builds it conflicts with "crc32" from zlib (transitive dependency of gnutls).
> +  env.NIX_CFLAGS_COMPILE =
> +    optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT"
> +    + optionalString stdenv.hostPlatform.isStatic " -Dcrc32=shishi_gnulib_crc32";

Yes, good idea. Applied. Also added `passthru.tests.static`.
