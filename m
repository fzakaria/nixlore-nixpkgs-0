From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Tue, 01 Sep 2026 08:55:15 +0000
Message-ID: <558615.rc3902466691@nixpkgs.nixlore.dev>
In-Reply-To: <558615.patch.a4390c31f5f3@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev> <558615.patch.a4390c31f5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615#discussion_r3902466691
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -96,6 +96,25 @@ with haskellLib;
> [...]
> +            --replace-fail "containers >= 0.5.8.0  && < 0.8" "containers >= 0.5.8.0  && < 0.9" \
> +            --replace-fail "time       >= 1.4.0.1  && < 1.15" "time       >= 1.4.0.1  && < 1.16"
> +        '';
> +      })
> +      (
> +        super.Cabal_3_14_2_0.override {
> +          # containers <0.8 and time <1.15
> +          Cabal-syntax = doJailbreak super.Cabal-syntax_3_14_2_0;

This should be at the top level.
