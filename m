From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Sun, 17 Aug 2025 10:54:48 +0000
Message-ID: <433722.rc2280830066@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2280830066
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -31,6 +31,8 @@ default-package-overrides:
>    - hiedb < 0.7
>    # 2025-08-03: need to match stackage version of hosc
>    - hsc3 >= 0.21 && < 0.22
> +  # 2025-08-14: has to match the GHC version (currently 9.8.2)
> +  - liquid-fixpoint == 0.9.6.3.3

Sorry, if this has been discussed by the other discussion on this PR. But the default ghc on this branch is 9.10. Is the comment wrong? Or is that version forward compatible by accident?

I think this comment is awesome in principle, by the way, since it will be trivial us for us to see when to bump/drop the override.
