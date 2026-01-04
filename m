From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlterm: force c17 on gcc to fix build with gcc15
Date: Sun, 04 Jan 2026 07:55:15 +0000
Message-ID: <476413.rc2659482864@nixpkgs.nixlore.dev>
In-Reply-To: <476413.patch.cac8f4a3b18b@nixpkgs.nixlore.dev>
References: <476413@nixpkgs.nixlore.dev> <476413.patch.cac8f4a3b18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476413#discussion_r2659482864
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
> @@ -181,8 +181,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  env = lib.optionalAttrs stdenv.cc.isClang {
> -    NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion -Wno-error=incompatible-function-pointer-types";
> +  env = {
> +    NIX_CFLAGS_COMPILE =
> +      (lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion -Wno-error=incompatible-function-pointer-types ")
> +      + (lib.optionalString stdenv.cc.isGNU " -std=c17 ");

Nit: Please add a code comment explaining why this helps.
