From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: 1.56.0 -> 1.61.0
Date: Sat, 13 Sep 2025 19:34:41 +0000
Message-ID: <442548.rc2346915493@nixpkgs.nixlore.dev>
In-Reply-To: <442548.rc2346339766@nixpkgs.nixlore.dev>
References: <442548@nixpkgs.nixlore.dev> <442548.rc2346339766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442548#discussion_r2346915493
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -46,19 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -  postFixup = ''
> -    for f in $out/lib/crypto/cmake/*/crypto-targets.cmake; do
> -      substituteInPlace "$f" \
> -        --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES ""'
> -    done
> -  '';
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error";

In this case it is caused by a glibc header's `#warning` , so I think only `-Wno-error=cpp` would work here.
