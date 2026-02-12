From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quadprogpp: rename from QuadProgpp
Date: Thu, 12 Feb 2026 08:21:39 +0000
Message-ID: <489663.rc2797389498@nixpkgs.nixlore.dev>
In-Reply-To: <489663.patch.1a6916b69a7e@nixpkgs.nixlore.dev>
References: <489663@nixpkgs.nixlore.dev> <489663.patch.1a6916b69a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489663#discussion_r2797389498
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -337801,11 +337801,11 @@ self: {
> [...]
>        ];
> -      librarySystemDepends = [ QuadProgpp ];
> +      librarySystemDepends = [ quadprogpp ];
>        description = "Bindings to the QuadProg++ quadratic programming library";
>        license = lib.licenses.bsd3;
>      }
> -  ) { inherit (pkgs) QuadProgpp; };
> +  ) { inherit (pkgs) quadprogpp; };

These changes need a change to https://github.com/NixOS/cabal2nix/blob/41509af4cbcfe423735ac34e4247ddf2ca0b5ee0/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L262, otherwise they will be reverted on the next run of hackage2nix.
