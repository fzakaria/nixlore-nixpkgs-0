From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 06 Oct 2026 00:01:21 +0000
Message-ID: <541612.c6005987064@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-6005987064
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the x86_64-linux failure on GHA seems to be

```
2026-10-05T23:29:22.3504027Z whisparr> 23:29:17.1 Info: --- Start: NzbDrone.Core.Test.MediaCoverTests.MediaCoverServiceFixture.should_release_all_blocked_overflow_producers_when_shutdown_starts ---
2026-10-05T23:29:22.3505618Z whisparr> 23:29:17.1 Info: Starting 2 media cover workers with a queue capacity of 100
2026-10-05T23:29:22.3508168Z whisparr> 23:29:22.3 Warn: Media cover shutdown deadline elapsed with 2 worker(s) still running
2026-10-05T23:29:22.3515733Z whisparr> 23:29:22.3 Info: --- End: NzbDrone.Core.Test.MediaCoverTests.MediaCoverServiceFixture.should_release_all_blocked_overflow_producers_when_shutdown_starts ---
2026-10-05T23:29:22.3516690Z whisparr>
2026-10-05T23:29:22.3517276Z whisparr>   Failed should_release_all_blocked_overflow_producers_when_shutdown_starts [5 s]
2026-10-05T23:29:22.3517834Z whisparr>   Error Message:
2026-10-05T23:29:22.3518283Z whisparr>    Expected boolean to be True, but found False.
2026-10-05T23:29:22.3518714Z whisparr>   Stack Trace:
2026-10-05T23:29:22.3519161Z whisparr>      at FluentAssertions.Primitives.BooleanAssertions`1.BeTrue(String because, Object[] becauseArgs)
2026-10-05T23:29:22.3519948Z whisparr>    at NzbDrone.Core.Test.MediaCoverTests.MediaCoverServiceFixture.should_release_all_blocked_overflow_producers_when_shutdown_starts() in ./NzbDrone.Core.Test/MediaCoverTests/MediaCoverServiceFixture.cs:line 1191
2026-10-05T23:29:22.3520546Z whisparr>
2026-10-05T23:29:22.3520680Z whisparr>
2026-10-05T23:29:22.3520830Z whisparr>   Standard Output Messages:
2026-10-05T23:29:22.3521302Z whisparr>  23:29:17.1 Info: --- Start: NzbDrone.Core.Test.MediaCoverTests.MediaCoverServiceFixture.should_release_all_blocked_overflow_producers_when_shutdown_starts ---
2026-10-05T23:29:22.3521858Z whisparr>  23:29:17.1 Info: Starting 2 media cover workers with a queue capacity of 100
2026-10-05T23:29:22.3522397Z whisparr>  23:29:22.3 Warn: Media cover shutdown deadline elapsed with 2 worker(s) still running
2026-10-05T23:29:22.3523020Z whisparr>  23:29:22.3 Info: --- End: NzbDrone.Core.Test.MediaCoverTests.MediaCoverServiceFixture.should_release_all_blocked_overflow_producers_when_shutdown_starts ---
[...]
2026-10-05T23:29:31.4451526Z whisparr> Test Run Failed.
2026-10-05T23:29:31.4451797Z whisparr> Total tests: 4615
2026-10-05T23:29:31.4451982Z whisparr>      Passed: 4588
2026-10-05T23:29:31.4452252Z whisparr>      Failed: 1
2026-10-05T23:29:31.4452469Z whisparr>     Skipped: 26
2026-10-05T23:29:31.4452952Z whisparr>  Total time: 34.8901 Seconds
```

I couldn't reproduce this locally.

The darwin failure is:

```
2026-10-05T23:34:34.4182450Z error: Cannot build '/nix/store/q4nq9qbra43pkflc952dlfks5yabfrdi-whisparr-3.6.2-release.1727.drv'.
2026-10-05T23:34:34.4183000Z        Reason: builder failed with exit code 1.
2026-10-05T23:34:34.4183340Z        Output paths:
2026-10-05T23:34:34.4184030Z          /nix/store/6dkkgy6hacnj6dwdzr0xyhdsh9kifmzl-whisparr-3.6.2-release.1727
2026-10-05T23:34:34.4184460Z        Last 25 log lines:
2026-10-05T23:34:34.4185160Z        > Time Elapsed 00:00:02.48
2026-10-05T23:34:34.4185970Z        > ==  Whisparr.Common -> /nix/build/nix-5628-3532980668/source/_output/net10.0/osx-arm64/Whisparr.Common.dll
2026-10-05T23:34:34.4186810Z        >   Whisparr.Update -> /nix/build/nix-5628-3532980668/source/_output/Whisparr.Update/net10.0/osx-arm64/Whisparr.Update.dll
2026-10-05T23:34:34.4188030Z        >   Whisparr.Core -> /nix/build/nix-5628-3532980668/source/_output/net10.0/osx-arm64/Whisparr.Core.dll
2026-10-05T23:34:34.4189180Z        >   Whisparr.Test.Common -> /nix/build/nix-5628-3532980668/source/_tests/net10.0/osx-arm64/Whisparr.Test.Common.dll
2026-10-05T23:34:34.4190360Z        >   Whisparr.Update.Test -> /nix/build/nix-5628-3532980668/source/_tests/net10.0/osx-arm64/Whisparr.Update.Test.dll
2026-10-05T23:34:34.4190850Z        > 
2026-10-05T23:34:34.4191490Z        > Build succeeded.
2026-10-05T23:34:34.4191700Z        >     0 Warning(s)
2026-10-05T23:34:34.4191950Z        >     0 Error(s)
2026-10-05T23:34:34.4192150Z        > 
2026-10-05T23:34:34.4192690Z        > Time Elapsed 00:00:01.77
2026-10-05T23:34:34.4192980Z        > Finished dotnetBuildHook
2026-10-05T23:34:34.4194050Z        > buildPhase completed in 56 seconds
2026-10-05T23:34:34.4194370Z        > Running phase: checkPhase
2026-10-05T23:34:34.4206220Z        > Executing dotnetCheckHook
2026-10-05T23:34:34.4207360Z        > ==Test run for /nix/build/nix-5628-3532980668/source/_tests/net10.0/osx-arm64/Whisparr.Api.Test.dll (.NETCoreApp,Version=v10.0)
2026-10-05T23:34:34.4208250Z        > =VSTest version 18.0.2 (arm64)
2026-10-05T23:34:34.4208610Z        >
2026-10-05T23:34:34.4208850Z        > Starting test execution, please wait...
2026-10-05T23:34:34.4209710Z        > A total of 1 test files matched the specified pattern.
2026-10-05T23:34:34.4210550Z        > vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
2026-10-05T23:34:34.4211900Z        > =
2026-10-05T23:34:34.4212210Z        > Test Run Aborted.
2026-10-05T23:34:34.4212890Z        > =
2026-10-05T23:34:34.4213230Z        For full logs, run:
2026-10-05T23:34:34.4213800Z          nix log /nix/store/q4nq9qbra43pkflc952dlfks5yabfrdi-whisparr-3.6.2-release.1727.drv
2026-10-05T23:34:34.4216130Z error: Cannot build '/nix/store/k7vfp8b2xnzbnzwc36a70mlbcfxcv7ns-vm-test-run-whisparr_3.drv'.
2026-10-05T23:34:34.4217500Z        Reason: 1 dependency failed.
2026-10-05T23:34:34.4218120Z        Output paths:
2026-10-05T23:34:34.4219270Z          /nix/store/pcah9iy3nzvq6d5pn9pm9ggzvi1bwwmp-vm-test-run-whisparr_3
2026-10-05T23:34:34.4249910Z error: build of '/nix/store/i48ahr723f884gbxg9l400x16ranivmv-vm-test-run-whisparr_2.drv^*', '/nix/store/k7vfp8b2xnzbnzwc36a70mlbcfxcv7ns-vm-test-run-whisparr_3.drv^*', '/nix/store/q4nq9qbra43pkflc952dlfks5yabfrdi-whisparr-3.6.2-release.1727.drv^*' failed
```

That one sounds kinda like what I was looking into in #491217, and a fix like #554900 might work.  It might also be sandbox-specific.

I'm not sure if either of these are worth blocking the PR.  They may not happen in hydra.
