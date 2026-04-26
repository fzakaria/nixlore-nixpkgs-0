From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sun, 26 Apr 2026 14:29:35 +0000
Message-ID: <513339.rc3143625930@nixpkgs.nixlore.dev>
In-Reply-To: <513339.patch.99b1d7bdc858@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev> <513339.patch.99b1d7bdc858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#discussion_r3143625930
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -486,7 +486,10 @@ builtins.intersectAttrs super {
>    # Add necessary reference to gtk3 package
>    gi-dbusmenugtk3 = addPkgconfigDepend pkgs.gtk3 super.gi-dbusmenugtk3;
>  
> -  nix-serve-ng = lib.pipe (super.nix-serve-ng.override { nix = pkgs.nixVersions.nix_2_28; }) [
> +  # cbits/nix.cpp targets the Nix 2.28 C++ API; the symbols it relies on were
> +  # removed/renamed in Nix >= 2.29, so build the Lix-backed variant by default.

Sounds good, `nix-serve-ng` is probably more relevant to Lix users by comparison.

Should get a changelog entry though since this changes `pkgs.nix-serve-ng`.
