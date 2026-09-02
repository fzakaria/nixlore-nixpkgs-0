From: "gitRaiku" <gitRaiku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Wed, 02 Sep 2026 09:25:34 +0000
Message-ID: <557828.rc3912640593@nixpkgs.nixlore.dev>
In-Reply-To: <557828.rc3909479074@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.rc3909479074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3912640593
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -28,33 +48,78 @@ let
> [...]
> +  hasUArch = arch: output: lib.optionals (lib.elem arch selectedUArches) output;
>  in
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nextpnr";
> -  version = "0.10";
> +  tag = "0.11.1";
> +  version = "${finalAttrs.tag}-unstable-2026-08-27";

I was under the (false) impression that the 0.11.1 release did not include the necessary commits to be able to build nextpnr with tests enabled. I will be changing this now
