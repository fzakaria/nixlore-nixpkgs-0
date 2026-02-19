From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] xgboost: move env variable(s) into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:08:44 +0000
Message-ID: <492178.patch.2dc859b36649@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/2dc859b366493f8e92f5e688e1590076529e3b56
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 136 ++++++++++++++--------------
 1 file changed, 69 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 486801e20524..134da018efd4 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -90,9 +90,6 @@ effectiveStdenv.mkDerivation rec {
     ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
     ++ lib.optionals rLibrary [ "-DR_LIB=ON" ];
 
-  # on Darwin, cmake uses find_library to locate R instead of using the PATH
-  env.NIX_LDFLAGS = "-L${R}/lib/R/lib";
-
   preConfigure = lib.optionals rLibrary ''
     substituteInPlace cmake/RPackageInstall.cmake.in --replace "CMD INSTALL" "CMD INSTALL -l $out/library"
     export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
@@ -106,70 +103,75 @@ effectiveStdenv.mkDerivation rec {
     ctest --force-new-ctest-process ${lib.optionalString cudaSupport "-E TestXGBoostLib"}
   '';
 
-  # Disable finicky tests from dmlc core that fail in Hydra. XGboost team
-  # confirmed xgboost itself does not use this part of the dmlc code.
-  GTEST_FILTER =
-    let
-      # Upstream Issue: https://github.com/xtensor-stack/xsimd/issues/456
-      xsimdTests = lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-        "ThreadGroup.TimerThread"
-        "ThreadGroup.TimerThreadSimple"
-      ];
-      networkingTest = [
-        "AllgatherTest.Basic"
-        "AllgatherTest.VAlgo"
-        "AllgatherTest.VBasic"
-        "AllgatherTest.VRing"
-        "AllreduceGlobal.Basic"
-        "AllreduceGlobal.Small"
-        "AllreduceTest.Basic"
-        "AllreduceTest.BitOr"
-        "AllreduceTest.Restricted"
-        "AllreduceTest.Sum"
-        "Approx.PartitionerColumnSplit"
-        "BroadcastTest.Basic"
-        "CPUHistogram.BuildHistColSplit"
-        "CPUHistogram.BuildHistColumnSplit"
-        "CPUPredictor.CategoricalPredictLeafColumnSplit"
-        "CPUPredictor.CategoricalPredictionColumnSplit"
-        "ColumnSplit/ColumnSplitTrainingTest*"
-        "ColumnSplit/TestApproxColumnSplit*"
-        "ColumnSplit/TestHistColumnSplit*"
-        "ColumnSplitObjective/TestColumnSplit*"
-        "Cpu/ColumnSplitTrainingTest*"
-        "CommGroupTest.Basic"
-        "CommTest.Channel"
-        "CpuPredictor.BasicColumnSplit"
-        "CpuPredictor.IterationRangeColmnSplit"
-        "CpuPredictor.LesserFeaturesColumnSplit"
-        "CpuPredictor.SparseColumnSplit"
-        "DistributedMetric/TestDistributedMetric.BinaryAUCRowSplit/Dist_*"
-        "InitEstimation.FitStumpColumnSplit"
-        "MetaInfo.GetSetFeatureColumnSplit"
-        "Quantile.ColumnSplit"
-        "Quantile.ColumnSplitBasic"
-        "Quantile.ColumnSplitSorted"
-        "Quantile.ColumnSplitSortedBasic"
-        "Quantile.Distributed"
-        "Quantile.DistributedBasic"
-        "Quantile.SameOnAllWorkers"
-        "Quantile.SortedDistributed"
-        "Quantile.SortedDistributedBasic"
-        "QuantileHist.MultiPartitionerColumnSplit"
-        "QuantileHist.PartitionerColumnSplit"
-        "Stats.SampleMean"
-        "Stats.WeightedSampleMean"
-        "SimpleDMatrix.ColumnSplit"
-        "TrackerAPITest.CAPI"
-        "TrackerTest.AfterShutdown"
-        "TrackerTest.Bootstrap"
-        "TrackerTest.GetHostAddress"
-        "TrackerTest.Print"
-        "VectorAllgatherV.Basic"
-      ];
-      excludedTests = xsimdTests ++ networkingTest;
-    in
-    "-${builtins.concatStringsSep ":" excludedTests}";
+  env = {
+    # on Darwin, cmake uses find_library to locate R instead of using the PATH
+    NIX_LDFLAGS = "-L${R}/lib/R/lib";
+
+    # Disable finicky tests from dmlc core that fail in Hydra. XGboost team
+    # confirmed xgboost itself does not use this part of the dmlc code.
+    GTEST_FILTER =
+      let
+        # Upstream Issue: https://github.com/xtensor-stack/xsimd/issues/456
+        xsimdTests = lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+          "ThreadGroup.TimerThread"
+          "ThreadGroup.TimerThreadSimple"
+        ];
+        networkingTest = [
+          "AllgatherTest.Basic"
+          "AllgatherTest.VAlgo"
+          "AllgatherTest.VBasic"
+          "AllgatherTest.VRing"
+          "AllreduceGlobal.Basic"
+          "AllreduceGlobal.Small"
+          "AllreduceTest.Basic"
+          "AllreduceTest.BitOr"
+          "AllreduceTest.Restricted"
+          "AllreduceTest.Sum"
+          "Approx.PartitionerColumnSplit"
+          "BroadcastTest.Basic"
+          "CPUHistogram.BuildHistColSplit"
+          "CPUHistogram.BuildHistColumnSplit"
+          "CPUPredictor.CategoricalPredictLeafColumnSplit"
+          "CPUPredictor.CategoricalPredictionColumnSplit"
+          "ColumnSplit/ColumnSplitTrainingTest*"
+          "ColumnSplit/TestApproxColumnSplit*"
+          "ColumnSplit/TestHistColumnSplit*"
+          "ColumnSplitObjective/TestColumnSplit*"
+          "Cpu/ColumnSplitTrainingTest*"
+          "CommGroupTest.Basic"
+          "CommTest.Channel"
+          "CpuPredictor.BasicColumnSplit"
+          "CpuPredictor.IterationRangeColmnSplit"
+          "CpuPredictor.LesserFeaturesColumnSplit"
+          "CpuPredictor.SparseColumnSplit"
+          "DistributedMetric/TestDistributedMetric.BinaryAUCRowSplit/Dist_*"
+          "InitEstimation.FitStumpColumnSplit"
+          "MetaInfo.GetSetFeatureColumnSplit"
+          "Quantile.ColumnSplit"
+          "Quantile.ColumnSplitBasic"
+          "Quantile.ColumnSplitSorted"
+          "Quantile.ColumnSplitSortedBasic"
+          "Quantile.Distributed"
+          "Quantile.DistributedBasic"
+          "Quantile.SameOnAllWorkers"
+          "Quantile.SortedDistributed"
+          "Quantile.SortedDistributedBasic"
+          "QuantileHist.MultiPartitionerColumnSplit"
+          "QuantileHist.PartitionerColumnSplit"
+          "Stats.SampleMean"
+          "Stats.WeightedSampleMean"
+          "SimpleDMatrix.ColumnSplit"
+          "TrackerAPITest.CAPI"
+          "TrackerTest.AfterShutdown"
+          "TrackerTest.Bootstrap"
+          "TrackerTest.GetHostAddress"
+          "TrackerTest.Print"
+          "VectorAllgatherV.Basic"
+        ];
+        excludedTests = xsimdTests ++ networkingTest;
+      in
+      "-${builtins.concatStringsSep ":" excludedTests}";
+  };
 
   installPhase = ''
     runHook preInstall
