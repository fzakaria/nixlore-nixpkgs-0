From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sat, 19 Jul 2025 13:53:25 +0000
Message-ID: <426639.rc2217324948@nixpkgs.nixlore.dev>
In-Reply-To: <426639.patch.1d4e0690fbc0@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev> <426639.patch.1d4e0690fbc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#discussion_r2217324948
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -108,7 +112,11 @@ self: super: {
>  
>    doctest = dontCheck super.doctest;
>  
> -  haskell-language-server = throw "haskell-language-server has dropped support for ghc 9.0 in version 2.4.0.0, please use a newer ghc version or an older nixpkgs version";
> +  haskell-language-server =

This one is tricky since it hasn't actually been removed, the package at this point is just broken. Effectively, the `throw` is a bit like `markBroken` here.
