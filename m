From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sat, 19 Jul 2025 14:00:25 +0000
Message-ID: <426639.rc2217326814@nixpkgs.nixlore.dev>
In-Reply-To: <426639.rc2217324948@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev> <426639.rc2217324948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#discussion_r2217326814
X-GitHub-Login: wolfgangwalther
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

Would you like me to switch this to `markBroken`? It would lose the error message - but that might not be a problem.

I figured it doesn't matter much, because I'm hoping that GHC 9.0 and GHC 9.2 will go away sooner than later.
