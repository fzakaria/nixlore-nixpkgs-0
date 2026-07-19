From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Sun, 19 Jul 2026 14:46:07 +0000
Message-ID: <543351.rc3610764675@nixpkgs.nixlore.dev>
In-Reply-To: <543351.rc3610430320@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev> <543351.rc3610430320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#discussion_r3610764675
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2042,14 +2042,29 @@ with haskellLib;
> [...]
> +  darcs =
> +    overrideCabal
> +      (drv: {
> +        # fgl isn’t used; removing it avoids Template Haskell & its
> +        # cross-compilation failures.
> +        #
> +        # See: https://hub.darcs.net/darcs/darcs-reviewed/patch/3a8e57ef9fed776f62a3538f8842b6593546e368
> +        libraryHaskellDepends = builtins.filter (x: x.pname or "" != "fgl") drv.libraryHaskellDepends;

@sternenseemann this null suggestion didn’t work
```
Using Parsec parser
Configuring darcs-2.18.5...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    fgl >=5.5.2.3 && <5.9
CallStack (from HasCallStack):
dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-6655:Distribution.Simple.Configure
```
Seems it _needs_ to be stripped form the cabal file.
