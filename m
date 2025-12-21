From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Sun, 21 Dec 2025 20:49:43 +0000
Message-ID: <472498.c3679461227@nixpkgs.nixlore.dev>
In-Reply-To: <472498@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#issuecomment-3679461227
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure on aarch64-linux reproduces for me. Here is some relevant log output:

```
Test suite botan-low-rng-tests: RUNNING...

systemRNGGet [✔]
system
  rngInit [✔]
  rngGet [✔]
  rngReseed [✔]
  rngReseedFromRNGCtx [✔]
  rngAddEntropy [✔]
user
  rngInit [✔]
  rngGet [✔]
  rngReseed [✔]
  rngReseedFromRNGCtx [✔]
  rngAddEntropy [✔]
user-threadsafe
  rngInit [✔]
  rngGet [✔]
  rngReseed [✔]
  rngReseedFromRNGCtx [✔]
  rngAddEntropy [✔]
rdrand
  rngInit [✘]
  rngGet [✘]
  rngReseed [✘]
  rngReseedFromRNGCtx [✘]
  rngAddEntropy [✘]

Failures:

  test/Botan/Low/RNGSpec.hs:23:9:
  1) rdrand rngInit
       uncaught exception: SomeBotanException
       NotImplementedException (-40) "" [("throwBotanIfNegative_",SrcLoc {srcLocPackage = "botan-low-0.0.2.0-Gs7dedjB0ooELoHI0ZtAi8", srcLocModule = "Botan.Low>

  To rerun use: --match "/rdrand/rngInit/" --seed 1450633695

  test/Botan/Low/RNGSpec.hs:26:9:
  2) rdrand rngGet
       uncaught exception: SomeBotanException
       NotImplementedException (-40) "" [("throwBotanIfNegative_",SrcLoc {srcLocPackage = "botan-low-0.0.2.0-Gs7dedjB0ooELoHI0ZtAi8", srcLocModule = "Botan.Low>

  To rerun use: --match "/rdrand/rngGet/" --seed 1450633695

  test/Botan/Low/RNGSpec.hs:30:9:
  3) rdrand rngReseed
       uncaught exception: SomeBotanException
       NotImplementedException (-40) "" [("throwBotanIfNegative_",SrcLoc {srcLocPackage = "botan-low-0.0.2.0-Gs7dedjB0ooELoHI0ZtAi8", srcLocModule = "Botan.Low>

  To rerun use: --match "/rdrand/rngReseed/" --seed 1450633695

  test/Botan/Low/RNGSpec.hs:34:9:
  4) rdrand rngReseedFromRNGCtx
       uncaught exception: SomeBotanException
       NotImplementedException (-40) "" [("throwBotanIfNegative_",SrcLoc {srcLocPackage = "botan-low-0.0.2.0-Gs7dedjB0ooELoHI0ZtAi8", srcLocModule = "Botan.Low>

  To rerun use: --match "/rdrand/rngReseedFromRNGCtx/" --seed 1450633695

  test/Botan/Low/RNGSpec.hs:39:9:
  5) rdrand rngAddEntropy
       uncaught exception: SomeBotanException
       NotImplementedException (-40) "" [("throwBotanIfNegative_",SrcLoc {srcLocPackage = "botan-low-0.0.2.0-Gs7dedjB0ooELoHI0ZtAi8", srcLocModule = "Botan.Low>

  To rerun use: --match "/rdrand/rngAddEntropy/" --seed 1450633695

Randomized with seed 1450633695

Finished in 0.0018 seconds
21 examples, 5 failures
Test suite botan-low-rng-tests: FAIL
```
