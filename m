From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Sun, 28 Dec 2025 17:39:20 +0000
Message-ID: <473065.rc2649832845@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2646862735@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2646862735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2649832845
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
> @@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    cmakeCommonFlags="$''\{cmakeFlags[@]}"
> +    cmakeCommonFlags="''${cmakeFlags[@]}"

It makes no sense to have `''\${` allowed when `''$\{` is not, and having *three* different ways of escaping the same interpolation (as practiced today) would be very weird so let's keep `''${` exclusively
