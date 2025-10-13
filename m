From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 22:11:23 +0000
Message-ID: <445672.rc2427413294@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373753816@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373753816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2427413294
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -82,6 +82,9 @@ in
>    haddock-library =
>      assert super.haddock-library.version == "1.11.0";
>      doJailbreak super.haddock-library;
> +
> +  libiserv = doJailbreak super.libiserv;

> I guess that depends on how you call cabal2nix (?). Aka, if you do --compiler ghc-9.10 or so, then it should not?

That worked

> I think we should keep it marked as broken and use unmarkBroken in configuration-ghc-9.6.x.nix instead.

Actually it's a core library in 9.6 and under, so we have a `libiserv = null` in there. 
I just removed `libiserv` overrides
