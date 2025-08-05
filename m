From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc{94,96,98}.ghc-lib-parser: fix eval
Date: Tue, 05 Aug 2025 10:17:00 +0000
Message-ID: <431006.rc2253889907@nixpkgs.nixlore.dev>
In-Reply-To: <431006.patch.a6ca1f9e544c@nixpkgs.nixlore.dev>
References: <431006@nixpkgs.nixlore.dev> <431006.patch.a6ca1f9e544c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431006#discussion_r2253889907
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -59,6 +59,9 @@ self: super: {
>    # Becomes a core package in GHC >= 9.10
>    os-string = doDistribute self.os-string_2_0_7;
>  
> +  # Becomes a core package in GHC >= 9.10

Normally this means that we would need to provide a suitable version for lower GHC versions. Best to note why this isn't possible.
```suggestion
  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
```
