From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{opentracing-*, opentracing, lightstep-haskell}: drop
Date: Sun, 15 Mar 2026 12:42:35 +0000
Message-ID: <499983.c4062916058@nixpkgs.nixlore.dev>
In-Reply-To: <499983@nixpkgs.nixlore.dev>
References: <499983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499983#issuecomment-4062916058
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that it is currently not possible to outright remove packages from the haskell package set pending [NixOS/cabal2nix#667](https://github.com/NixOS/cabal2nix/pull/667). Adding the packages in question to `dont-distribute` is the best solution at the moment. Just run `./maintainers/script/haskell/regenerate-hackage-packages.sh --fast` on your branch to get the generated output into a state others will be able to reproduce later.

```
hackage2nix: constraint cassava ==0.5.4.1 cannot be resolved in Hackage
This could be due the package being missing in the hackage directory
or the file system not being case sensitive.

CallStack (from HasCallStack):
  error, called at hackage2nix/Main.hs:202:34 in cabal2nix-2.21.0-E9U5tp2bfjDIrBnUnd2jG1-hackage2nix:Main
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:204:5 in ghc-internal:GHC.Internal.Exception
  error, called at hackage2nix/Main.hs:202:34 in cabal2nix-2.21.0-E9U5tp2bfjDIrBnUnd2jG1-hackage2nix:Main


hackage2nix: thread blocked indefinitely in an MVar operation
```
