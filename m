From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xgboost: 3.0.5 -> 3.4.2
Date: Tue, 17 Nov 2026 23:11:10 +0000
Message-ID: <589675.patch.3ce165df9958@nixpkgs.nixlore.dev>
In-Reply-To: <589675@nixpkgs.nixlore.dev>
References: <589675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589675/commits/3ce165df9958608b997116dd4c39ca9343e1894a
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: [3.1.0](https://xgboost.readthedocs.io/en/stable/changes/v3.1.0.html), [3.2.0](https://xgboost.readthedocs.io/en/stable/changes/v3.2.0.html), [3.3.0](https://xgboost.readthedocs.io/en/stable/changes/v3.3.0.html), [3.4.0](https://xgboost.readthedocs.io/en/stable/changes/v3.4.0.html)

3.0.5 does not build with CCCL 3.5 (CUDA 13.5): [`device_helpers.cuh` uses `thrust::pair` and `thrust::make_reverse_iterator` without including their headers](https://github.com/dmlc/xgboost/blob/94bd7550a8a7ae92251ad897e682b04b39636573/src/common/device_helpers.cuh#L513-L609). Upstream moved to CCCL 3 in 3.2.0.

3.4.2 still fails in `src/common/quantile.cu`, so we apply the two fixes from upstream's `release_3.4.0` branch: dmlc/xgboost#12578 and dmlc/xgboost#12582.

[The Python package now builds with scikit-build-core](https://github.com/dmlc/xgboost/blob/fdf0888bedddbd444d72994d845c59b3ca182c5b/python-package/pyproject.toml#L2-L4) instead of hatchling.

We also skip the new tests that need a network socket or `/sys/devices/system/node`, which the sandbox does not have.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 pkgs/by-name/xg/xgboost/package.nix           | 32 +++++++++++++++++--
 .../python-modules/xgboost/default.nix        | 12 ++++---
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index a7ad4b644c32..7be79d86c0ae 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   gtest,
   doCheck ? true,
@@ -46,7 +47,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + "xgboost";
-  version = "3.0.5";
+  version = "3.4.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,9 +58,23 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     repo = "xgboost";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-khaD9gvKfUyWhkrIZXzGzKw/nfgeTcp9akCi5X3IORo=";
+    hash = "sha256-xdukBs4Y+JgQIKxXuY1Gh7gjYH+RbVpGrfjyljdytRk=";
   };
 
+  # Fix the build with CCCL 3.5 (CUDA 13.5). Both are on upstream's release_3.4.0 branch, after v3.4.2.
+  patches = [
+    (fetchpatch2 {
+      name = "device-lambda-return-type.patch";
+      url = "https://github.com/dmlc/xgboost/commit/8419866a248a3d2c18d794844dbdf4b9a62b13f9.patch";
+      hash = "sha256-BK4o//or5F75lhEXquWI2/F6yUiUXzLZSwdmLPDM+G4=";
+    })
+    (fetchpatch2 {
+      name = "scan-input-reverse-iterator.patch";
+      url = "https://github.com/dmlc/xgboost/commit/6abe39953954f23fd8b9408283294bf630f1ec7b.patch";
+      hash = "sha256-aov7Xb6sLpTJi4fHl3DRR+/SAuWACae0C+kDa3ZpE1M=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
   ]
@@ -126,17 +141,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
           "ThreadGroup.TimerThread"
           "ThreadGroup.TimerThreadSimple"
         ];
+        # The sandbox has no /sys/devices/system/node
+        numaTests = [
+          "Numa.GetHasCpuNodes"
+          "Numa.GetHasNormalMemoryNodes"
+          "Numa.GetNumNodes"
+        ];
         networkingTest = [
+          "AUC.MultiLabelEmptyWorker"
           "AllgatherTest.Basic"
           "AllgatherTest.VAlgo"
           "AllgatherTest.VBasic"
           "AllgatherTest.VRing"
           "AllreduceGlobal.Basic"
           "AllreduceGlobal.Small"
+          "AllreduceTest.AllreduceV"
           "AllreduceTest.Basic"
           "AllreduceTest.BitOr"
           "AllreduceTest.Restricted"
           "AllreduceTest.Sum"
+          "Anchors/QuantileDistributedContainerTest.*"
           "Approx.PartitionerColumnSplit"
           "BroadcastTest.Basic"
           "CPUHistogram.BuildHistColSplit"
@@ -169,7 +193,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
           "QuantileHist.MultiPartitionerColumnSplit"
           "QuantileHist.PartitionerColumnSplit"
           "Stats.SampleMean"
+          "Stats.SampleMeanDist"
           "Stats.WeightedSampleMean"
+          "Stats.WeightedSampleMeanDist"
           "SimpleDMatrix.ColumnSplit"
           "TrackerAPITest.CAPI"
           "TrackerTest.AfterShutdown"
@@ -178,7 +204,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
           "TrackerTest.Print"
           "VectorAllgatherV.Basic"
         ];
-        excludedTests = xsimdTests ++ networkingTest;
+        excludedTests = xsimdTests ++ numaTests ++ networkingTest;
       in
       "-${builtins.concatStringsSep ":" excludedTests}";
   };
diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
index 150b7fb45f06..c40aa4bafb8b 100644
--- a/pkgs/development/python-modules/xgboost/default.nix
+++ b/pkgs/development/python-modules/xgboost/default.nix
@@ -1,9 +1,10 @@
 {
   buildPythonPackage,
   cmake,
+  ninja,
   numpy,
   scipy,
-  hatchling,
+  scikit-build-core,
   python,
   stdenv,
   xgboost,
@@ -19,18 +20,19 @@ buildPythonPackage {
   pyproject = true;
   inherit (xgboost) version src meta;
 
-  nativeBuildInputs = [
+  build-system = [
     cmake
-    hatchling
+    ninja
+    scikit-build-core
   ];
   buildInputs = [ xgboost ];
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
   ];
 
   pythonRemoveDeps = [
-    "nvidia-nccl-cu12"
+    "nvidia-nccl-cu13"
   ];
 
   # Place libxgboost.so where the build will look for it
