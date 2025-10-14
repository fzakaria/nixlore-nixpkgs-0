From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 14 Oct 2025 19:30:48 +0000
Message-ID: <445672.rc2430214570@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373753816@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373753816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2430214570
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

> Isn't it the opposite?

I'm going by https://gitlab.haskell.org/ghc/ghc/-/wikis/commentary/libraries/version-history
Though for some reason it doesn't act as the others we have with `= null`. So who knows.

Confusingly, it stopped being released on hackage at the same time it stopped being a core lib.
Even more confusing, https://hackage.haskell.org/package/libiserv was released only for a few exact ghc versions.
I don't know what's up with that so I went with
 - 9.6 >  : no iserv-proxy
 - 9.6 = : iserv-proxy with libiserv 9.6.6
 - 9.6 < : no libiserv
```
$ nix-build -A pkgsStatic.haskell.packages.native-bignum.ghc94.aeson-gadt-th
/nix/store/szkxi3q60sj0yndmvnw4g2b0p2lvlilh-aeson-gadt-th-static-x86_64-unknown-linux-musl-0.2.5.4
$ nix-build -A pkgsStatic.haskell.packages.native-bignum.ghc96.aeson-gadt-th
/nix/store/3hfzqc8899qcmngkwhh913cn4cahjp3f-aeson-gadt-th-static-x86_64-unknown-linux-musl-0.2.5.4
$ nix-build -A pkgsStatic.haskell.packages.native-bignum.ghc912.aeson-gadt-th
/nix/store/92r0i7d6b723d68cypk4ai0dhmxyknwy-aeson-gadt-th-static-x86_64-unknown-linux-musl-0.2.5.4
```
