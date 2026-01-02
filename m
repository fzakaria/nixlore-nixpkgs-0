From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lingeling: Fix build errors with GCC 15
Date: Fri, 02 Jan 2026 06:36:42 +0000
Message-ID: <476133.rc2656944624@nixpkgs.nixlore.dev>
In-Reply-To: <476133.patch.7ddc14f846f7@nixpkgs.nixlore.dev>
References: <476133@nixpkgs.nixlore.dev> <476133.patch.7ddc14f846f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476133#discussion_r2656944624
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lingeling/package.nix b/pkgs/by-name/li/lingeling/package.nix
> @@ -17,6 +18,15 @@ stdenv.mkDerivation {
>      sha256 = "1lb2g37nd8qq5hw5g6l691nx5095336yb2zlbaw43mg56hkj8357";
>    };
>  
> +  patches = [
> +    # Fix incompatible pointer type errors from GCC 15
> +    # https://github.com/arminbiere/lingeling/pull/11
> +    (fetchpatch {
> +      url = "https://github.com/arminbiere/lingeling/commit/f1e35d1102a87eb576ce3f09da5cdf1d4b09722c.patch";

Please vendor the patch.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
