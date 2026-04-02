From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Thu, 02 Apr 2026 19:05:58 +0000
Message-ID: <504509.c4179910765@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4179910765
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you been able to reproduce the pandoc failure?

I ran it once locally earlier this week and it failed. Not sure whether it was the same way. Just ran it again and it failed as well. I did not check whether it fails predictably in the same way / test or whether that's different from run to run. The latest failure was here:

```
    ipynb
      reader:                                                        OK (0.06s)
      writer:                                                        FAIL
        Exception: ipynb/simple.ipynb: withFile: does not exist (No such file or directory)
        HasCallStack backtrace:
          collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
          toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
          throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-3srz6oRb6XUEXTfq3bDHX2:Control.Concurrent.Async


        Use -p '$0=="pandoc tests.Old.ipynb.writer"' to rerun this test only.
```
