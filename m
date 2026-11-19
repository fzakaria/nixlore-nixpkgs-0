From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: 1.22.0 -> 1.23.2
Date: Thu, 19 Nov 2026 22:17:18 +0000
Message-ID: <590632.patch.b663f6ba4d7e@nixpkgs.nixlore.dev>
In-Reply-To: <590632@nixpkgs.nixlore.dev>
References: <590632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590632/commits/b663f6ba4d7e58db49d9a53b173c6a580a187cb6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openucx/ucx/compare/v1.22.0...v1.23.2

Changelog: https://github.com/openucx/ucx/releases/tag/v1.23.2
---
 .../uc/ucx/deprecated-openmp-pragma.patch     | 17 ------------
 pkgs/by-name/uc/ucx/package.nix               | 27 ++++++++++++-------
 2 files changed, 17 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch

diff --git a/pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch b/pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch
deleted file mode 100644
index 09a0c8d07642..000000000000
--- a/pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/tools/perf/perftest.c b/src/tools/perf/perftest.c
-index 52a1682f85..87e0511807 100644
---- a/src/tools/perf/perftest.c
-+++ b/src/tools/perf/perftest.c
-@@ -243,7 +243,11 @@
- {
- #if _OPENMP
- #  pragma omp barrier
--#  pragma omp master
-+#  if _OPENMP >= 202011
-+#    pragma omp masked
-+#  else
-+#    pragma omp master
-+#  endif
- #endif
-   {
-     sock_rte_group_t *group = rte_group;
diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index 14f7f50babb8..2acaaf3a3dca 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -12,6 +12,7 @@
   zlib,
   symlinkJoin,
   pkg-config,
+  removeReferencesTo,
   config,
   autoAddDriverRunpath,
   enableCuda ? config.cudaSupport,
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "ucx";
-  version = "1.22.0";
+  version = "1.23.2";
 
   src = fetchFromGitHub {
     owner = "openucx";
@@ -53,17 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Otherwise compilation fails with:
     #   fatal error: gpunetio/common/doca_gpunetio_verbs_def.h: No such file or directory
     fetchSubmodules = true;
-    hash = "sha256-R/uUjkYLPtY9c3vZWrkzKaSgK9Z/cppJCwQ1V1cuwPc=";
+    hash = "sha256-eQFUoVtcLRRnNn5Zyp0FcLTWOLWx5m+fU93YxURg+b0=";
   };
 
-  # UCX uses the `#pragma omp master` declaration which is deprecated since
-  # OpenMP 5.1. Since UCX builds with -Werror by default, this causes build
-  # failures in GCC 16 which introduced the `deprecated-openmp` warning.
-  # Accordingly, we replace it with the new `#pragma omp masked` version in
-  # compilers which support OpenMP 5.1.
-  # https://github.com/openucx/ucx/pull/11697
-  patches = [ ./deprecated-openmp-pragma.patch ];
-
   postPatch = ''
     patchShebangs config/nvcc_wrap.sh
   '';
@@ -78,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     doxygen
     pkg-config
+    removeReferencesTo
   ]
   ++ lib.optionals enableCuda [
     cudaPackages.cuda_nvcc
@@ -137,6 +131,19 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput bin/ucx_info $dev
 
     moveToOutput share/ucx/examples $doc
+  ''
+  # libucp embeds the configure flags (for a debug log message) since
+  # https://github.com/openucx/ucx/pull/11758
+  # This creates an out -> dev cycle and leaks build-time paths into the runtime closure.
+  + ''
+    remove-references-to -t $dev ${
+      lib.concatMapStringsSep " " (p: "-t ${p}") (
+        [ (lib.getDev rdma-core) ]
+        ++ lib.optionals enableCuda [ cudaPackages.cuda_nvcc ]
+        ++ lib.optionals withGdrcopy [ (lib.getDev cudaPackages.gdrcopy) ]
+        ++ lib.optionals enableRocm [ rocm ]
+      )
+    } $out/lib/libucp.so.*.*.*
   '';
 
   enableParallelBuilding = true;
