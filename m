From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvs: move to by-name, cleanup
Date: Mon, 06 Oct 2025 22:51:51 +0000
Message-ID: <449277.c3374553938@nixpkgs.nixlore.dev>
In-Reply-To: <449277@nixpkgs.nixlore.dev>
References: <449277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449277#issuecomment-3374553938
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash VERBOSE=y test
Running tests...
/nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/ctest
Test project /build/source/build
    Start 1: UnitTests
    Start 2: PipelineTest
1/2 Test #1: UnitTests ........................   Passed    0.07 sec
2/2 Test #2: PipelineTest .....................Subprocess aborted***Exception:   2.02 sec
22:47:55 [App     ] Camera model loaded: platform 0; camera  0; f 1.051x1.051; poses 4
22:47:55 [App     ] Scene loaded from interface format (1ms):
        4 images (4 calibrated) with a total of 1.17 MPixels (0.29 MPixels/image)
        2663 points, 0 vertices, 0 faces
22:47:55 [App     ] Preparing images for dense reconstruction completed: 4 images (13ms)
22:47:55 [App     ] Selecting images for dense reconstruction completed: 4 images (0ms)
^MEstimated depth-maps 1 (25.00%, 526ms, ETA 1s)...^MEstimated depth-maps 2 (50.00%, 966ms, ETA 966ms)...^MEstimated depth-maps 3 (75.00%, 1s, ETA 480ms)...   ^MEstimated depth-maps 4 (100.00%, 1s, ETA 0ms)... *** buffer overflow detected ***: terminated


50% tests passed, 1 tests failed out of 2

Total Test time (real) =   2.02 sec

The following tests FAILED:
          2 - PipelineTest (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```
