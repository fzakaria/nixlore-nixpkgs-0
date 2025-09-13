From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: 1.56.0 -> 1.61.0
Date: Sat, 13 Sep 2025 10:32:05 +0000
Message-ID: <442548.rc2346339766@nixpkgs.nixlore.dev>
In-Reply-To: <442548.patch.f7d7829abdae@nixpkgs.nixlore.dev>
References: <442548@nixpkgs.nixlore.dev> <442548.patch.f7d7829abdae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442548#discussion_r2346339766
X-GitHub-Login: ThanePatrol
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

Is there a better way to ensure compilation doesn't fail?
Eg could we identify which warning is causing the compilation failure and explicitly disable that instead?
