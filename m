From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] xgboost: 3.0.5 -> 3.3.0
Date: Thu, 09 Jul 2026 18:39:08 +0000
Message-ID: <540082.patch.6612f3b528c4@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/6612f3b528c4803b44846331aae4371a42b006d2
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable tests that requires network and reading /sys/devices/system/node/has*
---
 pkgs/by-name/xg/xgboost/package.nix | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index a7ad4b644c32..488f5da548de 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -46,7 +46,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + "xgboost";
-  version = "3.0.5";
+  version = "3.3.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     repo = "xgboost";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-khaD9gvKfUyWhkrIZXzGzKw/nfgeTcp9akCi5X3IORo=";
+    hash = "sha256-rQ8mEU3OmGf17owxnsWzTBaUeXke/0bQRAXC9/LQM1I=";
   };
 
   nativeBuildInputs = [
@@ -126,17 +126,25 @@ effectiveStdenv.mkDerivation (finalAttrs: {
           "ThreadGroup.TimerThread"
           "ThreadGroup.TimerThreadSimple"
         ];
-        networkingTest = [
+        networkingTests = [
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
+          "Anchors/QuantileDistributedContainerTest.Invariants/empty_numeric_bins16"
+          "Anchors/QuantileDistributedContainerTest.Invariants/dense_numeric_unweighted_bins2"
+          "Anchors/QuantileDistributedContainerTest.Invariants/dense_numeric_unweighted_bins16"
+          "Anchors/QuantileDistributedContainerTest.Invariants/dense_numeric_weighted_bins256"
+          "Anchors/QuantileDistributedContainerTest.Invariants/sparse_numeric_weighted_bins32"
+          "Anchors/QuantileDistributedContainerTest.Invariants/dense_mixed_unweighted_bins16"
+          "Anchors/QuantileDistributedContainerTest.Invariants/sparse_mixed_weighted_bins64"
           "Approx.PartitionerColumnSplit"
           "BroadcastTest.Basic"
           "CPUHistogram.BuildHistColSplit"
@@ -169,7 +177,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
           "QuantileHist.MultiPartitionerColumnSplit"
           "QuantileHist.PartitionerColumnSplit"
           "Stats.SampleMean"
+          "Stats.SampleMeanDist"
           "Stats.WeightedSampleMean"
+          "Stats.WeightedSampleMeanDist"
           "SimpleDMatrix.ColumnSplit"
           "TrackerAPITest.CAPI"
           "TrackerTest.AfterShutdown"
@@ -177,8 +187,19 @@ effectiveStdenv.mkDerivation (finalAttrs: {
           "TrackerTest.GetHostAddress"
           "TrackerTest.Print"
           "VectorAllgatherV.Basic"
+          # belows only being tested on `aarch64-macos`
+          "LoopTest.Timeout"
+          "LoopTest.Op"
+          "LoopTest.Block"
+          "SocketTest.Basic"
+          "SocketTest.Bind"
         ];
-        excludedTests = xsimdTests ++ networkingTest;
+        numaTests = [
+          "Numa.GetNumNodes"
+          "Numa.GetHasCpuNodes" # https://github.com/dmlc/xgboost/blob/ec5977f38e0cb7853848c4269b77f9c9183dc63b/src/common/numa_topo.cc#L205
+          "Numa.GetHasNormalMemoryNodes" # https://github.com/dmlc/xgboost/blob/ec5977f38e0cb7853848c4269b77f9c9183dc63b/src/common/numa_topo.cc#L194
+        ];
+        excludedTests = xsimdTests ++ networkingTests ++ numaTests;
       in
       "-${builtins.concatStringsSep ":" excludedTests}";
   };
