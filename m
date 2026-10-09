From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages.ede: disable tests
Date: Fri, 09 Oct 2026 11:05:48 +0000
Message-ID: <572089.rc4229433069@nixpkgs.nixlore.dev>
In-Reply-To: <572089.patch.39034cc15bd4@nixpkgs.nixlore.dev>
References: <572089@nixpkgs.nixlore.dev> <572089.patch.39034cc15bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572089#discussion_r4229433069
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1728,6 +1728,9 @@ with haskellLib;
>    # Avoids infinite recursion
>    hspec-core = dontCheck super.hspec-core;
>  
> +  # https://github.com/brendanhay/ede/pull/61
> +  ede = lib.pipe super.ede [ markUnbroken dontCheck ];

To unmark the package as broken, remove it from `configuration-hackage2nix/broken.yaml` instead and then run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`. You will need to have `nixfmt` on `PATH` for the latter.
