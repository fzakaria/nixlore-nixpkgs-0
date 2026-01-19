From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openblas: fix single-threaded build and drop SME SGEMM patch
Date: Mon, 19 Jan 2026 10:43:43 +0000
Message-ID: <481596.patch.3c90d19675ca@nixpkgs.nixlore.dev>
In-Reply-To: <481596@nixpkgs.nixlore.dev>
References: <481596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481596/commits/3c90d19675ca5f6d2fe8a77d6c01552d57797f1a
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were some regressions in 0.3.31 which broke compilation with
single-threaded builds. Backport a few upstream changes to fix the
single-threaded build, which is notably used by OpenCV.

Also remove the patch to disable the SME SGEMM kernel as it was fixed in
0.3.31.
---
 .../libraries/science/math/openblas/default.nix | 17 +++++++++++++++++
 .../openblas/disable-sme-sgemm-kernel.patch     | 13 -------------
 2 files changed, 17 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/openblas/disable-sme-sgemm-kernel.patch

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index e2cc262d418e..1ac360dcc84b 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   perl,
   which,
   # Most packages depending on openblas expect integer width to match
@@ -194,6 +195,22 @@ stdenv.mkDerivation rec {
     hash = "sha256-YBR81GOLnTsc0g1SZL+j31/OFucJrBRFqtOTV8lcy8U=";
   };
 
+  patches = [
+    # Fix ARMV9SME/VORTEXM4 target compilation with multithreading disabled:
+    # https://github.com/OpenMathLib/OpenBLAS/pull/5613
+    (fetchpatch {
+      url = "https://github.com/OpenMathLib/OpenBLAS/commit/d2906e8787ccc50051505f97262027bae6b55258.patch";
+      hash = "sha256-jYYMDr2rDJjM8ESO7/yPDl7Z/Y1MsrFBB4HsNOuFL9M=";
+    })
+
+    # Fix shared library compilation with multithreading disabled:
+    # https://github.com/OpenMathLib/OpenBLAS/pull/5615
+    (fetchpatch {
+      url = "https://github.com/OpenMathLib/OpenBLAS/commit/874243421298866d116e1e8bdbd7e0ed4e31e4f6.patch";
+      hash = "sha256-+L98AjuMaDdmEdF8yruvBpljQ+hGmsfNuJSLxB4quDU=";
+    })
+  ];
+
   inherit blas64;
 
   # Some hardening features are disabled due to sporadic failures in
diff --git a/pkgs/development/libraries/science/math/openblas/disable-sme-sgemm-kernel.patch b/pkgs/development/libraries/science/math/openblas/disable-sme-sgemm-kernel.patch
deleted file mode 100644
index ae85a039b254..000000000000
--- a/pkgs/development/libraries/science/math/openblas/disable-sme-sgemm-kernel.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/interface/gemm.c b/interface/gemm.c
-index c5182c266..7056422e1 100644
---- a/interface/gemm.c
-+++ b/interface/gemm.c
-@@ -436,7 +436,7 @@ void CNAME(enum CBLAS_ORDER order, enum CBLAS_TRANSPOSE TransA, enum CBLAS_TRANS
- #endif
- #if defined(ARCH_ARM64) && (defined(USE_SGEMM_KERNEL_DIRECT)||defined(DYNAMIC_ARCH))
- #if defined(DYNAMIC_ARCH)
-- if (support_sme1())
-+ if (false)
- #endif
-   if (beta == 0 && alpha == 1.0 && order == CblasRowMajor && TransA == CblasNoTrans && TransB == CblasNoTrans) {
- 	SGEMM_DIRECT(m, n, k, a, lda, b, ldb, c, ldc);
