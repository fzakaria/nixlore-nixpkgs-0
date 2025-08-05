From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc{94,96,98}.ghc-lib-parser: fix eval
Date: Tue, 05 Aug 2025 10:22:57 +0000
Message-ID: <431006.rc2253904174@nixpkgs.nixlore.dev>
In-Reply-To: <431006.rc2253893581@nixpkgs.nixlore.dev>
References: <431006@nixpkgs.nixlore.dev> <431006.rc2253893581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431006#discussion_r2253904174
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -193,6 +196,9 @@ in
>  
>    # A given major version of ghc-exactprint only supports one version of GHC.
>    ghc-exactprint = addBuildDepend self.extra super.ghc-exactprint_1_7_1_0;
> +
> +  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250515;

Yes, agreed. I consider this potentially temporary until we know better - but it needs to be done to fix eval for now.

(at least the part for GHC 9.8, the one for GHC 9.6 might not be needed for eval)
