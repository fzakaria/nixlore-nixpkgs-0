From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: fix build with glibc 2.44
Date: Fri, 25 Sep 2026 18:23:18 +0000
Message-ID: <566255.rc4107427886@nixpkgs.nixlore.dev>
In-Reply-To: <566255.patch.57d85e1387d8@nixpkgs.nixlore.dev>
References: <566255@nixpkgs.nixlore.dev> <566255.patch.57d85e1387d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566255#discussion_r4107427886
X-GitHub-Login: NickCao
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

For fetchpatch2 we need to add `?full_index=1` to the url.
