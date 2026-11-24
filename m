From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] suitesparse: do not build GraphBLAS, LAGraph and Mongoose
Date: Tue, 24 Nov 2026 13:06:13 +0000
Message-ID: <592560.patch.8f4a89eef685@nixpkgs.nixlore.dev>
In-Reply-To: <592560@nixpkgs.nixlore.dev>
References: <592560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592560/commits/8f4a89eef685ea2cf23b6542e7a5382bc5abc198
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md    |  2 ++
 pkgs/by-name/su/suitesparse/package.nix | 32 ++++++++++++++++++-------
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e6f4325f9fe8..61716ebe95f3 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,8 @@
 
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
+- `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index e1aa038cf786..025d51b3510b 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -72,21 +72,33 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cudaPackages.cuda_nvrtc
     ];
 
-  preConfigure = ''
-    export GRAPHBLAS_CACHE_PATH="$(mktemp -d)"
-  '';
-
   cmakeFlags = [
+    # GraphBLAS, LAGraph and Mongoose are packaged separately as
+    # suitesparse-graphblas, suitesparse-lagraph and mongoose.
+    (lib.cmakeFeature "SUITESPARSE_ENABLE_PROJECTS" (
+      lib.concatStringsSep ";" [
+        "suitesparse_config"
+        "amd"
+        "btf"
+        "camd"
+        "ccolamd"
+        "colamd"
+        "cholmod"
+        "cxsparse"
+        "ldl"
+        "klu"
+        "umfpack"
+        "paru"
+        "rbio"
+        "spqr"
+        "spex"
+      ]
+    ))
     (lib.cmakeBool "SUITESPARSE_USE_PYTHON" false)
     (lib.cmakeFeature "BLAS_LIBRARIES" "${lib.getLib blas}/lib/libblas${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
     (lib.cmakeFeature "LAPACK_LIBRARIES" "${lib.getLib lapack}/lib/liblapack${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
     (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
   ]
-  ++ lib.optionals (effectiveStdenv.hostPlatform != effectiveStdenv.buildPlatform) [
-    # GraphBLAS JIT builds a native helper binary (grb_jitpackage) but uses
-    # the cross compiler, so it can't execute on the build host.
-    (lib.cmakeBool "GRAPHBLAS_USE_JIT" false)
-  ]
   ++ lib.optionals enableCuda [
     (lib.cmakeFeature "SUITESPARSE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
@@ -115,6 +127,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     for f in $src/*/README.txt $src/*/README.md $src/*/LICENSE $src/*/LICENSE.txt $src/*/ChangeLog; do
       [ -f "$f" ] || continue
       component=$(basename $(dirname "$f"))
+      case "$component" in GraphBLAS|LAGraph|Mongoose) continue ;; esac
       cp "$f" "$docdir/''${component}_$(basename "$f")"
     done
 
@@ -122,6 +135,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     for dir in $src/*/Doc; do
       [ -d "$dir" ] || continue
       component=$(basename $(dirname "$dir"))
+      case "$component" in GraphBLAS|LAGraph|Mongoose) continue ;; esac
       find "$dir" -name '*.pdf' -exec cp {} "$docdir/" \;
     done
   '';
