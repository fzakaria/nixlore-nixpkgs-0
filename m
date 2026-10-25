From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jasp-desktop: automate deps calculation
Date: Sun, 25 Oct 2026 11:45:56 +0000
Message-ID: <578764.patch.b44fc77a1543@nixpkgs.nixlore.dev>
In-Reply-To: <578764@nixpkgs.nixlore.dev>
References: <578764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578764/commits/b44fc77a154388290d379aed6390471f5625309e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ja/jasp-desktop/generate-module-info.sh   |  17 +-
 pkgs/by-name/ja/jasp-desktop/module-info.json | 602 ++++++++++++++++--
 pkgs/by-name/ja/jasp-desktop/modules.nix      | 534 +---------------
 .../ja/jasp-desktop/parse-desc-for-deps.R     |  22 +
 4 files changed, 600 insertions(+), 575 deletions(-)
 create mode 100755 pkgs/by-name/ja/jasp-desktop/parse-desc-for-deps.R

diff --git a/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh b/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh
index 9c888c0e5803..ead8a793e2bb 100755
--- a/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh
+++ b/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq nix-prefetch-github
+#!nix-shell -i bash -p jq nix-prefetch-github R rPackages.desc
 #shellcheck shell=bash
 set -euo pipefail
 
@@ -19,19 +19,28 @@ jq -r '
   [.[0], .[3]] | @tsv
 ' "$bundlesJsonPath" | while IFS=$'\t' read -r pname tag; do
   echo "Prefetching jasp-stats-modules/$pname at rev $tag" >&2
-  prefetchData=$(nix-prefetch-github jasp-stats-modules "$pname" --rev "refs/tags/$tag")
+  prefetchDataJson=$(nix-prefetch-github jasp-stats-modules "$pname" --rev "refs/tags/$tag")
+
+  # sadly nix-prefetch-github doesn't emit the store path as of writing this
+  # so we'll fetch our DESCRIPTION file separately again
+  desc_path=$(mktemp)
+  curl -fsSL "https://raw.githubusercontent.com/jasp-stats-modules/$pname/refs/tags/$tag/DESCRIPTION" -o "$desc_path"
+  depsJson=$("$pkg_dir/parse-desc-for-deps.R" "$desc_path")
+  rm "$desc_path"
 
   jq -c -n \
     --arg pname "$pname" \
     --arg tag "$tag" \
-    --argjson prefetchData "$prefetchData" \
+    --argjson prefetchData "$prefetchDataJson" \
+    --argjson deps "$depsJson" \
     '{
       key: $pname,
       value: {
         pname: $pname,
         version: $tag | split("_R-")[0],
         tag: $tag,
-        hash: $prefetchData.hash
+        hash: $prefetchData.hash,
+        deps: $deps
       }
     }'
 done | jq -s 'from_entries' > "$pkg_dir/module-info.json"
diff --git a/pkgs/by-name/ja/jasp-desktop/module-info.json b/pkgs/by-name/ja/jasp-desktop/module-info.json
index 9fc7bad8ee22..7fe01daa33b4 100644
--- a/pkgs/by-name/ja/jasp-desktop/module-info.json
+++ b/pkgs/by-name/ja/jasp-desktop/module-info.json
@@ -3,228 +3,754 @@
     "pname": "jaspAcceptanceSampling",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-mgchSnqPJ6gjRAnZ85QZc1d/enIIhxJVj9cnq7FNnGY="
+    "hash": "sha256-mgchSnqPJ6gjRAnZ85QZc1d/enIIhxJVj9cnq7FNnGY=",
+    "deps": [
+      "abtest",
+      "AcceptanceSampling",
+      "BayesFactor",
+      "conting",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "plyr",
+      "Rcpp",
+      "RcppParallel",
+      "rlang",
+      "rstan",
+      "rstantools",
+      "stringr",
+      "vcd",
+      "vcdExtra",
+      "BH",
+      "RcppEigen",
+      "StanHeaders"
+    ]
   },
   "jaspAnova": {
     "pname": "jaspAnova",
     "version": "0.96.6-release.803",
     "tag": "0.96.6-release.803_R-4-5-2_Release",
-    "hash": "sha256-tWgekORjfbhNbgmqmkWtUhgj7JUafkH9TgTSJe8p/xg="
+    "hash": "sha256-tWgekORjfbhNbgmqmkWtUhgj7JUafkH9TgTSJe8p/xg=",
+    "deps": [
+      "afex",
+      "BayesFactor",
+      "boot",
+      "car",
+      "colorspace",
+      "emmeans",
+      "effectsize",
+      "ggplot2",
+      "jaspBase",
+      "jaspDescriptives",
+      "jaspGraphs",
+      "jaspTTests",
+      "KernSmooth",
+      "matrixStats",
+      "multcomp",
+      "multcompView",
+      "mvShapiroTest",
+      "onewaytests",
+      "plyr",
+      "stringi",
+      "stringr",
+      "restriktor"
+    ]
   },
   "jaspAudit": {
     "pname": "jaspAudit",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-7VDzKWmkKBFdMTvz9QEQV5R6sV8JpZFhCROaMmc8Nys="
+    "hash": "sha256-7VDzKWmkKBFdMTvz9QEQV5R6sV8JpZFhCROaMmc8Nys=",
+    "deps": [
+      "bstats",
+      "extraDistr",
+      "ggplot2",
+      "ggrepel",
+      "jaspBase",
+      "jaspGraphs",
+      "jfa"
+    ]
   },
   "jaspBFF": {
     "pname": "jaspBFF",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-Uq4mTM1+boeAknXFF9LXxlaTckTAiZTvqiV8ixI1mj8="
+    "hash": "sha256-Uq4mTM1+boeAknXFF9LXxlaTckTAiZTvqiV8ixI1mj8=",
+    "deps": [
+      "BFF",
+      "jaspBase",
+      "jaspGraphs"
+    ]
   },
   "jaspBain": {
     "pname": "jaspBain",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-sFEPHn9O38YWE3YNStLQM+g2neYmFeAs+D0Mdb7JGUA="
+    "hash": "sha256-sFEPHn9O38YWE3YNStLQM+g2neYmFeAs+D0Mdb7JGUA=",
+    "deps": [
+      "bain",
+      "lavaan",
+      "ggplot2",
+      "semPlot",
+      "stringr",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspSem"
+    ]
   },
   "jaspBfpack": {
     "pname": "jaspBfpack",
     "version": "0.97.2-release.803",
     "tag": "0.97.2-release.803_R-4-5-2_Release",
-    "hash": "sha256-++L0wUmX1ZYC9fc+aizKzYdTVlEWnHMKr6jVXaQ1HOU="
+    "hash": "sha256-++L0wUmX1ZYC9fc+aizKzYdTVlEWnHMKr6jVXaQ1HOU=",
+    "deps": [
+      "BFpack",
+      "bain",
+      "ggplot2",
+      "stringr",
+      "coda",
+      "jaspBase",
+      "jaspGraphs"
+    ]
   },
   "jaspBsts": {
     "pname": "jaspBsts",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-CX3E8Bo/ahdZ8aBlJ53qppg+pdasMSktCXL/BcuZ9Ig="
+    "hash": "sha256-CX3E8Bo/ahdZ8aBlJ53qppg+pdasMSktCXL/BcuZ9Ig=",
+    "deps": [
+      "Boom",
+      "bsts",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "matrixStats",
+      "reshape2"
+    ]
   },
   "jaspCircular": {
     "pname": "jaspCircular",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-uKHVTEd5NeBxo9Zg/8QjVOLVCmD4viyJz90yZEi8sXM="
+    "hash": "sha256-uKHVTEd5NeBxo9Zg/8QjVOLVCmD4viyJz90yZEi8sXM=",
+    "deps": [
+      "jaspBase",
+      "jaspGraphs",
+      "circular",
+      "ggplot2"
+    ]
   },
   "jaspClassicalTests": {
     "pname": "jaspClassicalTests",
     "version": "0.1.1-release.803",
     "tag": "0.1.1-release.803_R-4-5-2_Release",
-    "hash": "sha256-MnHHClc+ju6MknLyJXhgtTBiYvfoR2n7EzvDFF6n0A8="
+    "hash": "sha256-MnHHClc+ju6MknLyJXhgtTBiYvfoR2n7EzvDFF6n0A8=",
+    "deps": [
+      "DescTools",
+      "jaspBase",
+      "jaspFrequencies",
+      "jaspRegression",
+      "jaspGraphs",
+      "jaspTTests"
+    ]
   },
   "jaspCochrane": {
     "pname": "jaspCochrane",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-k1cIofZ1w10lvTuU3JuQz0hJhxeIgF57yKv56DokxV4="
+    "hash": "sha256-k1cIofZ1w10lvTuU3JuQz0hJhxeIgF57yKv56DokxV4=",
+    "deps": [
+      "jaspBase",
+      "jaspGraphs",
+      "jaspDescriptives",
+      "metafor",
+      "metaBMA"
+    ]
   },
   "jaspDescriptives": {
     "pname": "jaspDescriptives",
     "version": "0.98.1-release.803",
     "tag": "0.98.1-release.803_R-4-5-2_Release",
-    "hash": "sha256-q3fKi6kvFH1ugI2MIAEN3k+W6dzWy/+Ep80eE7BPh8c="
+    "hash": "sha256-q3fKi6kvFH1ugI2MIAEN3k+W6dzWy/+Ep80eE7BPh8c=",
+    "deps": [
+      "ggplot2",
+      "ggrepel",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspTTests",
+      "forecast",
+      "flexplot",
+      "ggrain",
+      "ggh4x",
+      "ggpp",
+      "ggtext",
+      "dplyr",
+      "tidyplots",
+      "ggpubr",
+      "forcats",
+      "patchwork"
+    ]
   },
   "jaspDistributions": {
     "pname": "jaspDistributions",
     "version": "0.97.2-release.803",
     "tag": "0.97.2-release.803_R-4-5-2_Release",
-    "hash": "sha256-ivZuu1thQsM5TMkwZJwzlTcTgQPndxXiuumHJJR4xfw="
+    "hash": "sha256-ivZuu1thQsM5TMkwZJwzlTcTgQPndxXiuumHJJR4xfw=",
+    "deps": [
+      "car",
+      "fitdistrplus",
+      "ggplot2",
+      "goftest",
+      "gnorm",
+      "jaspBase",
+      "jaspGraphs",
+      "MASS",
+      "nortest",
+      "sgt",
+      "sn",
+      "DistributionS7"
+    ]
   },
   "jaspEquivalenceTTests": {
     "pname": "jaspEquivalenceTTests",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-J1Jic+eaShEwrPlPM1Dfe6STbce+x/PzU1iK6b7sTcw="
+    "hash": "sha256-J1Jic+eaShEwrPlPM1Dfe6STbce+x/PzU1iK6b7sTcw=",
+    "deps": [
+      "BayesFactor",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "metaBMA",
+      "TOSTER",
+      "knitr",
+      "jaspTTests"
+    ]
   },
   "jaspEsci": {
     "pname": "jaspEsci",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-HWV9oJKmJuRCyr6sPMjE18zmwmdA6dqVIGCZ7MqNo8o="
+    "hash": "sha256-HWV9oJKmJuRCyr6sPMjE18zmwmdA6dqVIGCZ7MqNo8o=",
+    "deps": [
+      "jaspBase",
+      "jaspGraphs",
+      "esci",
+      "glue",
+      "vdiffr",
+      "legendry"
+    ]
   },
   "jaspFactor": {
     "pname": "jaspFactor",
     "version": "0.97.1-release.803",
     "tag": "0.97.1-release.803_R-4-5-2_Release",
-    "hash": "sha256-GEVkmo6KB/fha/7ff0LtAMSWOJLwHy1dg7V8+FOhvoA="
+    "hash": "sha256-GEVkmo6KB/fha/7ff0LtAMSWOJLwHy1dg7V8+FOhvoA=",
+    "deps": [
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspSem",
+      "lavaan",
+      "poLCA",
+      "psych",
+      "qgraph",
+      "reshape2",
+      "semPlot",
+      "GPArotation",
+      "Rcsdp",
+      "semTools"
+    ]
   },
   "jaspFrequencies": {
     "pname": "jaspFrequencies",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-82f1q7bLnz0x5qmaU/ySKPFFQyJqxLv7K30iA88jkB4="
+    "hash": "sha256-82f1q7bLnz0x5qmaU/ySKPFFQyJqxLv7K30iA88jkB4=",
+    "deps": [
+      "abtest",
+      "BayesFactor",
+      "bridgesampling",
+      "conting",
+      "multibridge",
+      "ggplot2",
+      "interp",
+      "jaspBase",
+      "jaspGraphs",
+      "plyr",
+      "stringr",
+      "vcd"
+    ]
   },
   "jaspJags": {
     "pname": "jaspJags",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-soMAtCLst1qchqhobVIzbD0YU6zq6Ixb3uLuTp18kB0="
+    "hash": "sha256-soMAtCLst1qchqhobVIzbD0YU6zq6Ixb3uLuTp18kB0=",
+    "deps": [
+      "coda",
+      "ggplot2",
+      "ggtext",
+      "hexbin",
+      "jaspBase",
+      "jaspGraphs",
+      "rjags",
+      "runjags",
+      "scales",
+      "stringr"
+    ]
   },
   "jaspLearnBayes": {
     "pname": "jaspLearnBayes",
     "version": "0.96.5-release.803",
     "tag": "0.96.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-zbJ9DomMm2BcWaf58Hs5S9Yl/s6owYQVGmD3HPDXXJo="
+    "hash": "sha256-zbJ9DomMm2BcWaf58Hs5S9Yl/s6owYQVGmD3HPDXXJo=",
+    "deps": [
+      "extraDistr",
+      "ggplot2",
+      "HDInterval",
+      "jaspBase",
+      "jaspGraphs",
+      "MASS",
+      "MCMCpack",
+      "MGLM",
+      "scales",
+      "ggalluvial",
+      "ragg",
+      "rjags",
+      "runjags",
+      "ggdist",
+      "png",
+      "posterior"
+    ]
   },
   "jaspLearnStats": {
     "pname": "jaspLearnStats",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-t9zB6sHb3bkflTVpKcqSZUSjq2HoTF1bOGXy+Mf2IjQ="
+    "hash": "sha256-t9zB6sHb3bkflTVpKcqSZUSjq2HoTF1bOGXy+Mf2IjQ=",
+    "deps": [
+      "extraDistr",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspDistributions",
+      "jaspDescriptives",
+      "jaspTTests",
+      "ggforce",
+      "tidyr",
+      "igraph",
+      "HDInterval",
+      "metafor",
+      "psych"
+    ]
   },
   "jaspMachineLearning": {
     "pname": "jaspMachineLearning",
     "version": "0.96.5-release.803",
     "tag": "0.96.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-H3fYTrcE2BqhgofC+JsbmuDUp8AKGSE1R7PYQWgWswQ="
+    "hash": "sha256-H3fYTrcE2BqhgofC+JsbmuDUp8AKGSE1R7PYQWgWswQ=",
+    "deps": [
+      "kknn",
+      "AUC",
+      "cluster",
+      "colorspace",
+      "DALEX",
+      "dbscan",
+      "e1071",
+      "fpc",
+      "gbm",
+      "Gmedian",
+      "ggparty",
+      "ggdendro",
+      "ggnetwork",
+      "ggplot2",
+      "ggrepel",
+      "ggridges",
+      "glmnet",
+      "jaspBase",
+      "jaspGraphs",
+      "MASS",
+      "mclust",
+      "mvnormalTest",
+      "neuralnet",
+      "network",
+      "partykit",
+      "plyr",
+      "randomForest",
+      "rpart",
+      "ROCR",
+      "Rtsne",
+      "signal",
+      "VGAM"
+    ]
   },
   "jaspMetaAnalysis": {
     "pname": "jaspMetaAnalysis",
     "version": "0.97.5-release.803",
     "tag": "0.97.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-HMLov9eEPtM9qEJzuWrJEc9xzwNLTzcZkECojEkdSUY="
+    "hash": "sha256-HMLov9eEPtM9qEJzuWrJEc9xzwNLTzcZkECojEkdSUY=",
+    "deps": [
+      "dplyr",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspSem",
+      "MASS",
+      "metaBMA",
+      "metafor",
+      "metaSEM",
+      "lme4",
+      "psych",
+      "purrr",
+      "rstan",
+      "stringr",
+      "tibble",
+      "tidyr",
+      "weightr",
+      "BayesTools",
+      "RoBMA",
+      "metamisc",
+      "ggmcmc",
+      "pema",
+      "robvis",
+      "clubSandwich",
+      "CompQuadForm",
+      "sp",
+      "BiasedUrn",
+      "dfoptim",
+      "minqa",
+      "nloptr",
+      "nleqslv",
+      "patchwork"
+    ]
   },
   "jaspMixedModels": {
     "pname": "jaspMixedModels",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-ycXYx5G6nPxNo3wbfOynzS30A506qZhcBDhfuDxrdqA="
+    "hash": "sha256-ycXYx5G6nPxNo3wbfOynzS30A506qZhcBDhfuDxrdqA=",
+    "deps": [
+      "afex",
+      "emmeans",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "lme4",
+      "loo",
+      "mgcv",
+      "rstan",
+      "rstanarm",
+      "stanova",
+      "withr"
+    ]
   },
   "jaspNetwork": {
     "pname": "jaspNetwork",
     "version": "0.96.3-release.803",
     "tag": "0.96.3-release.803_R-4-5-2_Release",
-    "hash": "sha256-73RdmQZzSaRVT4imHp4D3njqlrIMnPqV6AtUUMY8D2k="
+    "hash": "sha256-73RdmQZzSaRVT4imHp4D3njqlrIMnPqV6AtUUMY8D2k=",
+    "deps": [
+      "bootnet",
+      "corpcor",
+      "dplyr",
+      "bgms",
+      "easybgm",
+      "foreach",
+      "ggplot2",
+      "gtools",
+      "HDInterval",
+      "huge",
+      "IsingSampler",
+      "jaspBase",
+      "jaspGraphs",
+      "mvtnorm",
+      "qgraph",
+      "reshape2",
+      "snow",
+      "stringr"
+    ]
   },
   "jaspPower": {
     "pname": "jaspPower",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-HaiQl2R8r2pkA4W9IzCLZKBjLT6By7LeICZAGtYyjxA="
+    "hash": "sha256-HaiQl2R8r2pkA4W9IzCLZKBjLT6By7LeICZAGtYyjxA=",
+    "deps": [
+      "bfpwr",
+      "ggplot2",
+      "gsDesign",
+      "pwr",
+      "viridis",
+      "jaspBase",
+      "jaspGraphs"
+    ]
   },
   "jaspPredictiveAnalytics": {
     "pname": "jaspPredictiveAnalytics",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-7xuZ+V9NOFSihzfKkikjFrZOG1Z/jWuFeXQoMWVnBB4="
+    "hash": "sha256-7xuZ+V9NOFSihzfKkikjFrZOG1Z/jWuFeXQoMWVnBB4=",
+    "deps": [
+      "jaspBase",
+      "jaspGraphs",
+      "bsts",
+      "bssm",
+      "precrec",
+      "reshape2",
+      "Boom",
+      "lubridate",
+      "prophet",
+      "BART",
+      "EBMAforecast",
+      "imputeTS",
+      "scoringRules",
+      "scoringutils"
+    ]
   },
   "jaspProcess": {
     "pname": "jaspProcess",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-3TWzSd3m5ugwLdom0ZIU1t7Pl2zHE9MqnR907cwBYs4="
+    "hash": "sha256-3TWzSd3m5ugwLdom0ZIU1t7Pl2zHE9MqnR907cwBYs4=",
+    "deps": [
+      "blavaan",
+      "dagitty",
+      "ggplot2",
+      "ggraph",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspJags",
+      "runjags"
+    ]
   },
   "jaspProphet": {
     "pname": "jaspProphet",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-uVJNn2T2K+/on8HXQ0Sd4n6jSjq2tJvUczpyJdKrdqE="
+    "hash": "sha256-uVJNn2T2K+/on8HXQ0Sd4n6jSjq2tJvUczpyJdKrdqE=",
+    "deps": [
+      "rstan",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "prophet",
+      "scales"
+    ]
   },
   "jaspQualityControl": {
     "pname": "jaspQualityControl",
     "version": "0.97.1-release.803",
     "tag": "0.97.1-release.803_R-4-5-2_Release",
-    "hash": "sha256-xTI11JrSANM1b+j1uw8GoOk8lP6n/mFQQ+yBz8OkDK8="
+    "hash": "sha256-xTI11JrSANM1b+j1uw8GoOk8lP6n/mFQQ+yBz8OkDK8=",
+    "deps": [
+      "car",
+      "cowplot",
+      "daewr",
+      "desirability",
+      "DoE_base",
+      "EnvStats",
+      "FAdist",
+      "fitdistrplus",
+      "FrF2",
+      "ggplot2",
+      "ggrepel",
+      "goftest",
+      "ggpp",
+      "irr",
+      "jaspBase",
+      "jaspDescriptives",
+      "jaspGraphs",
+      "lubridate",
+      "psych",
+      "qcc",
+      "rsm",
+      "Rspc",
+      "tidyr",
+      "tibble",
+      "vipor",
+      "weibullness",
+      "flexsurv"
+    ]
   },
   "jaspRegression": {
     "pname": "jaspRegression",
     "version": "0.96.5-release.803",
     "tag": "0.96.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-7/J1iEu9iDflxpdZqCH+PfJan9C0CucYT0iaITr0bP8="
+    "hash": "sha256-7/J1iEu9iDflxpdZqCH+PfJan9C0CucYT0iaITr0bP8=",
+    "deps": [
+      "BAS",
+      "boot",
+      "bstats",
+      "combinat",
+      "emmeans",
+      "ggplot2",
+      "ggrepel",
+      "jaspAnova",
+      "jaspBase",
+      "jaspDescriptives",
+      "jaspGraphs",
+      "jaspTTests",
+      "lmtest",
+      "logistf",
+      "MASS",
+      "matrixStats",
+      "mdscore",
+      "ppcor",
+      "purrr",
+      "Rcpp",
+      "statmod",
+      "VGAM"
+    ]
   },
   "jaspReliability": {
     "pname": "jaspReliability",
     "version": "0.98.1-release.803",
     "tag": "0.98.1-release.803_R-4-5-2_Release",
-    "hash": "sha256-B1f5LOXpP21eduZ1gUjRkBjFxE5gkFAcD+wVzDue8xc="
+    "hash": "sha256-B1f5LOXpP21eduZ1gUjRkBjFxE5gkFAcD+wVzDue8xc=",
+    "deps": [
+      "Bayesrel",
+      "coda",
+      "ggplot2",
+      "ggridges",
+      "irr",
+      "jaspBase",
+      "jaspGraphs",
+      "LaplacesDemon",
+      "lme4",
+      "MASS",
+      "psych",
+      "mirt"
+    ]
   },
   "jaspRobust": {
     "pname": "jaspRobust",
     "version": "0.1.0-release.803",
     "tag": "0.1.0-release.803_R-4-5-2_Release",
-    "hash": "sha256-FGUKutEIhfyVFy1yjQ5GIkShdFuUGO6PsVmn1yuV9mM="
+    "hash": "sha256-FGUKutEIhfyVFy1yjQ5GIkShdFuUGO6PsVmn1yuV9mM=",
+    "deps": [
+      "boot",
+      "car",
+      "ggplot2",
+      "jaspBase",
+      "jaspDescriptives",
+      "jaspGraphs",
+      "jaspTTests",
+      "lmtest",
+      "MASS",
+      "matrixStats",
+      "statmod",
+      "WRS2"
+    ]
   },
   "jaspRobustTTests": {
     "pname": "jaspRobustTTests",
     "version": "0.95.0-release.803",
     "tag": "0.95.0-release.803_R-4-5-2_Release",
-    "hash": "sha256-gvOnRSwcuercvYL6cMGptX+cR1YG1HsWFXOb3mJqLB0="
+    "hash": "sha256-gvOnRSwcuercvYL6cMGptX+cR1YG1HsWFXOb3mJqLB0=",
+    "deps": [
+      "RoBTT",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs"
+    ]
   },
   "jaspSem": {
     "pname": "jaspSem",
     "version": "0.97.1-release.803",
     "tag": "0.97.1-release.803_R-4-5-2_Release",
-    "hash": "sha256-0G0fZ0CN0OCZ1o1/I6Wctj7IeCrRgrfFSGHbVy86DDQ="
+    "hash": "sha256-0G0fZ0CN0OCZ1o1/I6Wctj7IeCrRgrfFSGHbVy86DDQ=",
+    "deps": [
+      "forcats",
+      "ggplot2",
+      "lavaan",
+      "cSEM",
+      "reshape2",
+      "jaspBase",
+      "jaspGraphs",
+      "semPlot",
+      "semTools",
+      "stringr",
+      "tibble",
+      "tidyr",
+      "SEMsens",
+      "mxsem",
+      "OpenMx"
+    ]
   },
   "jaspSummaryStatistics": {
     "pname": "jaspSummaryStatistics",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-u24Kehqrw7XEkJpAugTMwlipVTxpi4b0WsQ0e3o4L7I="
+    "hash": "sha256-u24Kehqrw7XEkJpAugTMwlipVTxpi4b0WsQ0e3o4L7I=",
+    "deps": [
+      "BayesFactor",
+      "bstats",
+      "jaspBase",
+      "jaspFrequencies",
+      "jaspGraphs",
+      "jaspRegression",
+      "jaspTTests",
+      "jaspAnova",
+      "jaspDescriptives",
+      "SuppDists",
+      "bayesplay"
+    ]
   },
   "jaspSurvival": {
     "pname": "jaspSurvival",
     "version": "0.96.6-release.803",
     "tag": "0.96.6-release.803_R-4-5-2_Release",
-    "hash": "sha256-aKpBKVoT1iLUudllf4imlNv9tBT0TbX60wmOJfMx73k="
+    "hash": "sha256-aKpBKVoT1iLUudllf4imlNv9tBT0TbX60wmOJfMx73k=",
+    "deps": [
+      "survival",
+      "ggplot2",
+      "ggsurvfit",
+      "flexsurv",
+      "jaspBase",
+      "jaspGraphs",
+      "scales"
+    ]
   },
   "jaspTTests": {
     "pname": "jaspTTests",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-T7K0hmZkUXQVIA3WdpcFhiT9IHhpK8Sg7e8+245ZqFU="
+    "hash": "sha256-T7K0hmZkUXQVIA3WdpcFhiT9IHhpK8Sg7e8+245ZqFU=",
+    "deps": [
+      "BayesFactor",
+      "car",
+      "ggplot2",
+      "jaspBase",
+      "jaspGraphs",
+      "logspline",
+      "plotrix",
+      "plyr"
+    ]
   },
   "jaspTimeSeries": {
     "pname": "jaspTimeSeries",
     "version": "0.95.0-release.803",
     "tag": "0.95.0-release.803_R-4-5-2_Release",
-    "hash": "sha256-DSLZUGaExESKLZ2wSwY/jOf8AuXYVaLPFo2FW7Z/itw="
+    "hash": "sha256-DSLZUGaExESKLZ2wSwY/jOf8AuXYVaLPFo2FW7Z/itw=",
+    "deps": [
+      "jaspBase",
+      "jaspGraphs",
+      "jaspDescriptives",
+      "forecast",
+      "lubridate"
+    ]
   },
   "jaspVisualModeling": {
     "pname": "jaspVisualModeling",
     "version": "0.95.5-release.803",
     "tag": "0.95.5-release.803_R-4-5-2_Release",
-    "hash": "sha256-aDyrHOBfYtVBlgracX0Mq8MrGxAbnod6RxlkOk7sjDE="
+    "hash": "sha256-aDyrHOBfYtVBlgracX0Mq8MrGxAbnod6RxlkOk7sjDE=",
+    "deps": [
+      "flexplot",
+      "jaspBase",
+      "jaspGraphs",
+      "jaspDescriptives"
+    ]
   }
 }
diff --git a/pkgs/by-name/ja/jasp-desktop/modules.nix b/pkgs/by-name/ja/jasp-desktop/modules.nix
index c16594edcb20..19e67eaa7748 100644
--- a/pkgs/by-name/ja/jasp-desktop/modules.nix
+++ b/pkgs/by-name/ja/jasp-desktop/modules.nix
@@ -216,7 +216,7 @@ let
         tag = info.tag;
         hash = info.hash;
       };
-      propagatedBuildInputs = moduleDeps.${info.pname};
+      propagatedBuildInputs = lib.map (dep_name: customRPackages.${dep_name}) info.deps;
 
       # some packages have a .Rprofile that tries to activate renv
       # we disable this by removing .Rprofile
@@ -225,539 +225,7 @@ let
       '';
     }
   ) moduleInfo;
-
-  moduleDeps = with customRPackages; {
-    jaspAcceptanceSampling = [
-      abtest
-      AcceptanceSampling
-      BayesFactor
-      conting
-      ggplot2
-      jaspBase
-      jaspGraphs
-      plyr
-      Rcpp
-      RcppParallel
-      rlang
-      rstan
-      rstantools
-      stringr
-      vcd
-      vcdExtra
-      BH
-      RcppEigen
-      StanHeaders
-    ];
-    jaspAnova = [
-      afex
-      BayesFactor
-      boot
-      car
-      colorspace
-      emmeans
-      effectsize
-      ggplot2
-      jaspBase
-      jaspDescriptives
-      jaspGraphs
-      jaspTTests
-      KernSmooth
-      matrixStats
-      multcomp
-      multcompView
-      mvShapiroTest
-      onewaytests
-      plyr
-      stringi
-      stringr
-      restriktor
-    ];
-    jaspAudit = [
-      bstats
-      extraDistr
-      ggplot2
-      ggrepel
-      jaspBase
-      jaspGraphs
-      jfa
-    ];
-    jaspBain = [
-      bain
-      lavaan
-      ggplot2
-      semPlot
-      stringr
-      jaspBase
-      jaspGraphs
-      jaspSem
-    ];
-    jaspBFF = [
-      BFF
-      jaspBase
-      jaspGraphs
-    ];
-    jaspBfpack = [
-      BFpack
-      bain
-      ggplot2
-      stringr
-      coda
-      jaspBase
-      jaspGraphs
-    ];
-    jaspBsts = [
-      Boom
-      bsts
-      ggplot2
-      jaspBase
-      jaspGraphs
-      matrixStats
-      reshape2
-    ];
-    jaspCircular = [
-      jaspBase
-      jaspGraphs
-      circular
-      ggplot2
-    ];
-    jaspClassicalTests = [
-      DescTools
-      jaspBase
-      jaspFrequencies
-      jaspRegression
-      jaspGraphs
-      jaspTTests
-    ];
-    jaspCochrane = [
-      jaspBase
-      jaspGraphs
-      jaspDescriptives
-      metafor
-      metaBMA
-    ];
-    jaspDescriptives = [
-      ggplot2
-      ggrepel
-      jaspBase
-      jaspGraphs
-      jaspTTests
-      forecast
-      flexplot
-      ggrain
-      ggh4x
-      ggpp
-      ggtext
-      dplyr
-      tidyplots
-      ggpubr
-      forcats
-      patchwork
-    ];
-    jaspDistributions = [
-      car
-      fitdistrplus
-      ggplot2
-      goftest
-      gnorm
-      jaspBase
-      jaspGraphs
-      MASS
-      nortest
-      sgt
-      sn
-      DistributionS7
-    ];
-    jaspEquivalenceTTests = [
-      BayesFactor
-      ggplot2
-      jaspBase
-      jaspGraphs
-      metaBMA
-      TOSTER
-      knitr
-      jaspTTests
-    ];
-    jaspEsci = [
-      jaspBase
-      jaspGraphs
-      esci
-      glue
-      vdiffr
-      legendry
-    ];
-    jaspFactor = [
-      ggplot2
-      jaspBase
-      jaspGraphs
-      jaspSem
-      lavaan
-      poLCA
-      psych
-      qgraph
-      reshape2
-      semPlot
-      GPArotation
-      Rcsdp
-      semTools
-    ];
-    jaspFrequencies = [
-      abtest
-      BayesFactor
-      bridgesampling
-      conting
-      multibridge
-      ggplot2
-      interp
-      jaspBase
-      jaspGraphs
-      plyr
-      stringr
-      vcd
-    ];
-    jaspJags = [
-      coda
-      ggplot2
-      ggtext
-      hexbin
-      jaspBase
-      jaspGraphs
-      rjags
-      runjags
-      scales
-      stringr
-    ];
-    jaspLearnBayes = [
-      extraDistr
-      ggplot2
-      HDInterval
-      jaspBase
-      jaspGraphs
-      MASS
-      MCMCpack
-      MGLM
-      scales
-      ggalluvial
-      ragg
-      rjags
-      runjags
-      ggdist
-      png
-      posterior
-    ];
-    jaspLearnStats = [
-      extraDistr
-      ggplot2
-      jaspBase
-      jaspGraphs
-      jaspDistributions
-      jaspDescriptives
-      jaspTTests
-      ggforce
-      tidyr
-      igraph
-      HDInterval
-      metafor
-      psych
-    ];
-    jaspMachineLearning = [
-      kknn
-      AUC
-      cluster
-      colorspace
-      DALEX
-      dbscan
-      e1071
-      fpc
-      gbm
-      Gmedian
-      ggparty
-      ggdendro
-      ggnetwork
-      ggplot2
-      ggrepel
-      ggridges
-      glmnet
-      jaspBase
-      jaspGraphs
-      MASS
-      mclust
-      mvnormalTest
-      neuralnet
-      network
-      partykit
-      plyr
-      randomForest
-      rpart
-      ROCR
-      Rtsne
-      signal
-      VGAM
-    ];
-    jaspMetaAnalysis = [
-      dplyr
-      ggplot2
-      jaspBase
-      jaspGraphs
-      jaspSem
-      MASS
-      metaBMA
-      metafor
-      metaSEM
-      lme4
-      psych
-      purrr
-      rstan
-      stringr
-      tibble
-      tidyr
-      weightr
-      BayesTools
-      RoBMA
-      metamisc
-      ggmcmc
-      pema
-      robvis
-      clubSandwich
-      CompQuadForm
-      sp
-      BiasedUrn
-      dfoptim
-      minqa
-      nloptr
-      nleqslv
-      patchwork
-    ];
-    jaspMixedModels = [
-      afex
-      emmeans
-      ggplot2
-      jaspBase
-      jaspGraphs
-      lme4
-      loo
-      mgcv
-      rstan
-      rstanarm
-      stanova
-      withr
-    ];
-    jaspNetwork = [
-      bootnet
-      corpcor
-      dplyr
-      bgms
-      easybgm
-      foreach
-      ggplot2
-      gtools
-      HDInterval
-      huge
-      IsingSampler
-      jaspBase
-      jaspGraphs
-      mvtnorm
-      qgraph
-      reshape2
-      snow
-      stringr
-    ];
-    jaspPower = [
-      bfpwr
-      ggplot2
-      gsDesign
-      pwr
-      viridis
-      jaspBase
-      jaspGraphs
-    ];
-    jaspPredictiveAnalytics = [
-      jaspBase
-      jaspGraphs
-      bsts
-      bssm
-      precrec
-      reshape2
-      Boom
-      lubridate
-      prophet
-      BART
-      EBMAforecast
-      imputeTS
-      scoringRules
-      scoringutils
-    ];
-    jaspProcess = [
-      blavaan
-      dagitty
-      ggplot2
-      ggraph
-      jaspBase
-      jaspGraphs
-      jaspJags
-      runjags
-    ];
-    jaspProphet = [
-      rstan
-      ggplot2
-      jaspBase
-      jaspGraphs
-      prophet
-      scales
-    ];
-    jaspQualityControl = [
-      car
-      cowplot
-      daewr
-      desirability
-      DoE_base
-      EnvStats
-      FAdist
-      fitdistrplus
-      FrF2
-      ggplot2
-      ggrepel
-      goftest
-      ggpp
-      irr
-      jaspBase
-      jaspDescriptives
-      jaspGraphs
-      lubridate
-      psych
-      qcc
-      rsm
-      Rspc
-      tidyr
-      tibble
-      vipor
-      weibullness
-      flexsurv
-    ];
-    jaspRegression = [
-      BAS
-      boot
-      bstats
-      combinat
-      emmeans
-      ggplot2
-      ggrepel
-      jaspAnova
-      jaspBase
-      jaspDescriptives
-      jaspGraphs
-      jaspTTests
-      lmtest
-      logistf
-      MASS
-      matrixStats
-      mdscore
-      ppcor
-      purrr
-      Rcpp
-      statmod
-      VGAM
-    ];
-    jaspReliability = [
-      Bayesrel
-      coda
-      ggplot2
-      ggridges
-      irr
-      jaspBase
-      jaspGraphs
-      LaplacesDemon
-      lme4
-      MASS
-      psych
-      mirt
-    ];
-    jaspRobust = [
-      boot
-      car
-      ggplot2
-      jaspBase
-      jaspDescriptives
-      jaspGraphs
-      jaspTTests
-      lmtest
-      MASS
-      matrixStats
-      statmod
-      WRS2
-    ];
-    jaspRobustTTests = [
-      RoBTT
-      ggplot2
-      jaspBase
-      jaspGraphs
-    ];
-    jaspSem = [
-      forcats
-      ggplot2
-      lavaan
-      cSEM
-      reshape2
-      jaspBase
-      jaspGraphs
-      semPlot
-      semTools
-      stringr
-      tibble
-      tidyr
-      SEMsens
-      mxsem
-      OpenMx
-    ];
-    jaspSummaryStatistics = [
-      BayesFactor
-      bstats
-      jaspBase
-      jaspFrequencies
-      jaspGraphs
-      jaspRegression
-      jaspTTests
-      jaspAnova
-      jaspDescriptives
-      SuppDists
-      bayesplay
-    ];
-    jaspSurvival = [
-      survival
-      ggplot2
-      ggsurvfit
-      flexsurv
-      jaspBase
-      jaspGraphs
-      scales
-    ];
-    jaspTTests = [
-      BayesFactor
-      car
-      ggplot2
-      jaspBase
-      jaspGraphs
-      logspline
-      plotrix
-      plyr
-    ];
-    jaspTimeSeries = [
-      jaspBase
-      jaspGraphs
-      jaspDescriptives
-      forecast
-      lubridate
-    ];
-    jaspVisualModeling = [
-      flexplot
-      jaspBase
-      jaspGraphs
-      jaspDescriptives
-    ];
-  };
 in
-assert (
-  lib.sort lib.lessThan (lib.attrNames moduleDeps) == lib.sort lib.lessThan (lib.attrNames moduleInfo)
-);
 {
   inherit customRPackages jaspModules;
 }
diff --git a/pkgs/by-name/ja/jasp-desktop/parse-desc-for-deps.R b/pkgs/by-name/ja/jasp-desktop/parse-desc-for-deps.R
new file mode 100755
index 000000000000..368c6c3b490f
--- /dev/null
+++ b/pkgs/by-name/ja/jasp-desktop/parse-desc-for-deps.R
@@ -0,0 +1,22 @@
+#!/usr/bin/env Rscript
+library(desc)
+
+# Taken from the `generate-r-packages.R` script
+escapeName <- function(name) {
+    gsub(".", "_", switch(name, "import" = "r_import", "assert" = "r_assert", name), fixed=TRUE)
+}
+
+
+desc_path <- commandArgs(trailingOnly=TRUE)[1]
+parsed_desc <- desc(desc_path)
+deps <- parsed_desc$get_deps()
+deps <- deps[deps$type %in% c("Depends", "Imports", "LinkingTo"), ]
+dep_names <- deps$package
+
+# Filter out the default packages coming from the R installation (and R itself)
+default_pkg_names <- rownames(installed.packages(priority = "base"))
+dep_names <- setdiff(dep_names, c(default_pkg_names, "R"))
+
+cat('["')
+cat(sapply(dep_names, escapeName), sep = '", "')
+cat('"]')
