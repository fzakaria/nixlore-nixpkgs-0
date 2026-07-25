From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.shishi: fix build
Date: Sat, 25 Jul 2026 12:28:48 +0000
Message-ID: <543385.rc3650163300@nixpkgs.nixlore.dev>
In-Reply-To: <543385.patch.9db57822fd10@nixpkgs.nixlore.dev>
References: <543385@nixpkgs.nixlore.dev> <543385.patch.9db57822fd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543385#discussion_r3650163300
X-GitHub-Login: SuperSandro2000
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

Should we not use a list here and toString to avoid having to think about the leading space?
