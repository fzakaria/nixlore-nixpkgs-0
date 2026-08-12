From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: Fix multiple packages maintained by turion
Date: Wed, 12 Aug 2026 10:01:08 +0000
Message-ID: <549454.rc3765405930@nixpkgs.nixlore.dev>
In-Reply-To: <549454.patch.dbb43d1da694@nixpkgs.nixlore.dev>
References: <549454@nixpkgs.nixlore.dev> <549454.patch.dbb43d1da694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549454#discussion_r3765405930
X-GitHub-Login: sternenseemann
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

Is the jailbreak still needed (since you removed the comment?).
