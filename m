From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc{94,96,98,912}.haskell-language-server: Fix build
Date: Tue, 23 Sep 2025 11:33:49 +0000
Message-ID: <444937.rc2372000555@nixpkgs.nixlore.dev>
In-Reply-To: <444937.rc2371721034@nixpkgs.nixlore.dev>
References: <444937@nixpkgs.nixlore.dev> <444937.rc2371721034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444937#discussion_r2372000555
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -130,22 +130,32 @@ self: super: {
> [...]
>          ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
>          hlint = self.hlint_3_6_1;
>          stylish-haskell = self.stylish-haskell_0_14_5_0;
> +        retrie = doJailbreak super.retrie;
> +        floskell = doJailbreak super.floskell;
>        }
>      )
> +    retrie

Ah, yeah. I tested on haskell-updates were it was not marked broken.

The pain is that something on 9.10 is terribly broken so that various tools only support < 9.10 and >= 9.12. Which means that all our expressions which are generated for 9.10 are unhelpful on those versions.

I guess using unmarkBroken is the correct solution here, because haskellPackages.retry is actually broken.
