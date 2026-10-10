From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages.ede: disable tests
Date: Sat, 10 Oct 2026 21:54:57 +0000
Message-ID: <572089.rc4239339352@nixpkgs.nixlore.dev>
In-Reply-To: <572089.rc4229433069@nixpkgs.nixlore.dev>
References: <572089@nixpkgs.nixlore.dev> <572089.rc4229433069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572089#discussion_r4239339352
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

The big diff is unexpected. Looking at it closer, all the directly broken packages are added to the transitive broken packages list as well. This does not result in additional changes in hackage-packages.nix, so is more cosmetic than an actual problem.

I tracked this down to #557381, which caused `<pkg>.meta.broken` to behave differently when `config.allowBroken` is enabled: Previously it would *still* return `true` for `meta.broken` in that case, but now it doesn't anymore. We'll need to adjust `maintainers/scripts/haskell/transitive-broken-packages.nix` to account for that, but I did not immediately succeed doing so.
