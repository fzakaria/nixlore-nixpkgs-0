From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Tue, 17 Nov 2026 20:16:45 +0000
Message-ID: <589629.patch.ce71e9daad3f@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629/commits/ce71e9daad3f784ec24e7cc7a9fd8ba20cc245fd
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triton 3.9 rejects indexing rank-0 tensors with [None, :]. aotriton's
composed_offs_1d returns scalar 0 for zero-sized head-dimension slices,
so common head_dim=128 kernels fail with "too many indices for tensor
of rank 0".

Upgrading aotriton instead is not currently practical:

* 0.13b still has the broken composed_offs_1d;
* 0.14.x adds a hard requirement on FlyDSL while still having the bug;
* 0.15b, the first release with the fix, requires a FlyDSL compiler wheel built
  against a pinned ROCm LLVM fork plus a FlyDSL kernel checkout.

There are two ways to satisfy the FlyDSL dependency, and both are closed:

1. **Use the published FlyDSL wheel.** This does not require FlyDSL in Nixpkgs.
   But, upstream says that the wheel at the version aotriton pins was built with
   a bad LLVM and can miscompile kernels. [1]
2. **Build FlyDSL ourselves against the pinned ROCm LLVM.** But this requires
   someone to package FlyDSL in Nixpkgs, including its LLVM/MLIR dependency.

[1]: https://github.com/ROCm/aotriton/blob/ebcd732348ed216d98e71a18c0ae341c7742a935/CMakeLists.txt#L225-L254

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 pkgs/development/rocm-modules/aotriton/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
index ac125e568a69..45537833c8b5 100644
--- a/pkgs/development/rocm-modules/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/aotriton/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   rocm-cmake,
   clr,
@@ -67,6 +68,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./aiter-no-git-checkout.patch
+    # Backport of "flash: make empty composed offsets one-element tensors for
+    # Triton 3.9" (merged upstream as part of fb3d390, the 0.15b release).
+    # 0.12b predates the tritonsrc -> modules/flash/kernel move, so the path in
+    # the upstream commit has to be rewritten to the one 0.12b actually has.
+    (fetchpatch2 {
+      name = "triton-3.9-composed-tensors.patch";
+      url = "https://github.com/ROCm/aotriton/commit/ab24ced82e999dfaf05dfee46f6da50ca2c0561f.patch?full_index=1";
+      hash = "sha256-t4wwbEuuM0RPpyIvY3QaQAXHkCbSXA41tx0SxVgjn9o=";
+      postFetch = ''
+        substituteInPlace $out \
+          --replace-fail 'modules/flash/kernel/composed_tensors.py' 'tritonsrc/composed_tensors.py'
+      '';
+    })
   ];
 
   cmakeBuildType = "RelWithDebInfo";
