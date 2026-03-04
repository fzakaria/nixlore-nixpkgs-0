From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.packages.ghc914.haskell-debugger: fix compilation
Date: Wed, 04 Mar 2026 06:23:51 +0000
Message-ID: <496489.rc2882058384@nixpkgs.nixlore.dev>
In-Reply-To: <496489.patch.f26469276b0a@nixpkgs.nixlore.dev>
References: <496489@nixpkgs.nixlore.dev> <496489.patch.f26469276b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496489#discussion_r2882058384
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -121,6 +126,23 @@ with haskellLib;
>    # https://github.com/sjakobi/newtype-generics/pull/28/files
>    newtype-generics = warnAfterVersion "0.6.2" (doJailbreak super.newtype-generics);
> 
> +  # haskell-debugger only works with ghc 9.14+
> +  haskell-debugger-view = unmarkBroken super.haskell-debugger-view;
> +  haskell-debugger = lib.pipe super.haskell-debugger [
> +    doJailbreak # hie-bios < 0.18, random >=1.3.1
> +    dontCheck # lots of errors

There're several fixes needed here - I'll circle back to the tests on a later PR.
