From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: add patch to support ROCm gfx906 target
Date: Tue, 10 Mar 2026 15:11:27 +0000
Message-ID: <497412.c4032172976@nixpkgs.nixlore.dev>
In-Reply-To: <497412@nixpkgs.nixlore.dev>
References: <497412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497412#issuecomment-4032172976
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on gfx908, gfx1036, gfx90a and gfx908 impersonating gfx906. Before: all works but 906-like, After: all works.
```sh
$ HSA_OVERRIDE_GFX_VERSION=9.0.6 nix run github:LunNova/ml-testcases#torch-triton-tests --override-input nixpkgs github:nixos/nixpkgs/master -L
=== triton-dot ===
INFO: GPU: AMD Instinct MI100 (arch: gfx906:sramecc+:xnack-)
INFO: Testing tl.dot 64x64x64 (blocks 64x64x64)...
/nix/store/apsbkg1dbivcsjrwhbkihw1pcq41qkfl-torch-triton/triton-dot.py:45:0: error: unsupported target: 'gfx906'
#blocked = #ttg.blocked<{sizePerThread = [4, 4], threadsPerWarp = [4, 16], warpsPerCTA = [4, 1], order = [1, 0]}>
#blocked1 = #ttg.blocked<{sizePerThread = [1, 4], threadsPerWarp = [4, 16], warpsPerCTA = [4, 1], order = [1, 0]}>
#shared = #ttg.swizzled_shared<{vec = 1, perPhase = 1, maxPhase = 1, order = [1, 0]}>
#smem = #ttg.shared_memory
module attributes {"ttg.num-ctas" = 1 : i32, "ttg.num-warps" = 4 : i32, ttg.target = "hip:gfx906", "ttg.threads-per-warp" = 64 : i32} {
…
```
```sh
$ HSA_OVERRIDE_GFX_VERSION=9.0.6 nix run github:LunNova/ml-testcases#torch-triton-tests --override-input nixpkgs github:nixos/nixpkgs/pull/497412/head
=== triton-dot ===
INFO: GPU: AMD Instinct MI100 (arch: gfx906:sramecc+:xnack-)
INFO: Testing tl.dot 64x64x64 (blocks 64x64x64)...
  PASS: 64x64x64 (blocks 64x64x64)
INFO: Testing tl.dot 128x128x64 (blocks 64x64x64)...
  PASS: 128x128x64 (blocks 64x64x64)
INFO: Testing tl.dot 128x128x128 (blocks 64x64x64)...
  PASS: 128x128x128 (blocks 64x64x64)
PASS: all tl.dot tests match numpy

=== torch-triton-tests summary ===
PASS: 1  FAIL: 0  N/A: 0
```
