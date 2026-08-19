From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hasktorch: jailbreak
Date: Wed, 19 Aug 2026 18:29:36 +0000
Message-ID: <554074.rc3815693387@nixpkgs.nixlore.dev>
In-Reply-To: <554074.rc3810737479@nixpkgs.nixlore.dev>
References: <554074@nixpkgs.nixlore.dev> <554074.rc3810737479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554074#discussion_r3815693387
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1928,6 +1928,8 @@ with haskellLib;
>      doJailbreak
>    ];
>  
> +  ghc-typelits-extra = dontCheck super.ghc-typelits-extra;

The [Tasty tests](https://github.com/clash-lang/ghc-typelits-extra/blob/master/tests/ShouldError/Tasty.hs) call GHC with GHC typelits extra as a plugin and fail with `Could not file module 'GHC.TypeLits.Extra.Solver'` suggesting that the Nix sandbox is unable to self-referentially find the plugin. Do you know a way to remedy this, or is the only workaround to stop checks? 

edit: I might've done something with `reanimate` several months back that enabled testing on a Nix environment but I don't want to do that here, since I don't maintain this package.
