From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: fix build with glibc 2.44
Date: Sat, 26 Sep 2026 09:22:51 +0000
Message-ID: <566255.rc4110888268@nixpkgs.nixlore.dev>
In-Reply-To: <566255.rc4107427886@nixpkgs.nixlore.dev>
References: <566255@nixpkgs.nixlore.dev> <566255.rc4107427886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566255#discussion_r4110888268
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
> @@ -77,6 +84,15 @@ in
>        (import ./generic.nix {
>          version = "1.11.9";
>          hash = "sha256-SX5jIfJfxQQfP2P5sCGtglFn+GZlOIyHgnQ3qrr8GSI=";
> +        patches = [
> +          # stackwalk: derive glibc longjmp pointer mangling
> +          # https://github.com/JuliaLang/julia/pull/62776
> +          # Probably not needed after the next release on this branch (1.11.10+)
> +          (fetchpatch2 {

Thanks! Done, I'll update the old fetchpatch2 call on some of the next PRs then
