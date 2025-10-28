From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxmatcheq: fix build
Date: Tue, 28 Oct 2025 13:41:53 +0000
Message-ID: <455874.rc2469627338@nixpkgs.nixlore.dev>
In-Reply-To: <455874.patch.18042df49653@nixpkgs.nixlore.dev>
References: <455874@nixpkgs.nixlore.dev> <455874.patch.18042df49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455874#discussion_r2469627338
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -1,26 +1,32 @@
> [...]
> -
> -stdenv.mkDerivation rec {
> +let
> +  # see: https://github.com/brummer10/GxMatchEQ.lv2/issues/8
> +  # Use gcc13 on Linux, but default stdenv (clang) on Darwin since gcc13 doesn't build there
> +  buildStdenv = if stdenv.isDarwin then stdenv else gcc13Stdenv;
> +in
> +buildStdenv.mkDerivation (finalAttrs: {

Nit: Although for Hydra's platform it wouldn't matter much, I'd condition this on `stdenv.hostPlatform.isLinux`, as Linux is the exception and the others are common. Note also the usage of `hostPlatform` (this is not a nitpick).
