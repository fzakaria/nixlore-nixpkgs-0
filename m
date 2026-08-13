From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: Fix multiple packages maintained by turion
Date: Thu, 13 Aug 2026 10:30:28 +0000
Message-ID: <549454.rc3774528311@nixpkgs.nixlore.dev>
In-Reply-To: <549454.rc3765405930@nixpkgs.nixlore.dev>
References: <549454@nixpkgs.nixlore.dev> <549454.rc3765405930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549454#discussion_r3774528311
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2947,22 +2936,31 @@ with haskellLib;
> [...]
> -      # Too strict bounds on brick (<2.6), vty (<6.3)
> -      # https://github.com/tweag/monad-bayes/issues/378
> -      (doJailbreak super.monad-bayes);
> +  # Test suite is brittle, dependent on the random number generator
> +  # implementation and architecture. See:
> +  # * https://github.com/tweag/monad-bayes/pull/389
> +  # * https://github.com/tweag/monad-bayes/issues/368
> +  monad-bayes = dontCheck (doJailbreak super.monad-bayes);

It's still necessary, but the link to the issue was not up to date anymore:
```
monad-bayes> Configuring monad-bayes-1.3.0.5...
monad-bayes> Error: [Cabal-8010]
monad-bayes> Encountered missing or private dependencies:
monad-bayes>     QuickCheck >=2.14 && <2.16,
monad-bayes>     brick >=2.10 && <2.11,
monad-bayes>     optparse-applicative >=0.17 && <0.19,
monad-bayes>     random >=1.2 && <1.3,
monad-bayes>     time >=1.9 && <1.13,
monad-bayes>     vty >=6.4 && <6.6,
monad-bayes>     vty-unix >=0.2.0.0 && <0.3
```
