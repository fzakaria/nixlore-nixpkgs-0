From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Mon, 20 Apr 2026 20:13:10 +0000
Message-ID: <511229.rc3113395287@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3109340140@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3109340140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3113395287
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1006,9 +1020,7 @@ builtins.intersectAttrs super {
>    # loc and loc-test depend on each other for testing. Break that infinite cycle:
>    loc-test = super.loc-test.override { loc = dontCheck self.loc; };
>  
> -  smtlib-backends-process = overrideCabal (drv: {
> -    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.z3 ];
> -  }) super.smtlib-backends-process;
> +  smtlib-backends-process = addTestToolDepend pkgs.buildPackages.z3 super.smtlib-backends-process;

Hmmm, what you're saying makes sense to me, I'd expect it to be a runtime dep. However, trying this suggestion yields
``` 
     Sending a command expecting no response: FAIL
       Exception: z3: createProcess: posix_spawnp: does not exist ([smtlib-backends-process] while creating the solver process: No such file or directory)
       HasCallStack backtrace:
         collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
         toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
         throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-3srz6oRb6XUEXTfq3bDHX2:Control.Concurrent.Async
       
       
       Use -p '/Sending a command expecting no response/' to rerun this test only.
 
 29 out of 29 tests failed (0.14s)
 Test suite test: FAIL
 Test suite logged to: dist/test/smtlib-backends-process-0.3-test.log
 0 of 1 test suites (0 of 1 test cases) passed.
```
