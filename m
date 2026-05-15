From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jasp-desktop: 0.96.0 -> 0.97.0, add module fetcher script
Date: Fri, 15 May 2026 17:14:19 +0000
Message-ID: <520562.patch.7ef0805ed899@nixpkgs.nixlore.dev>
In-Reply-To: <520562@nixpkgs.nixlore.dev>
References: <520562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520562/commits/7ef0805ed89975bcbf0a0388d3dd6aada1de979d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/boost.patch      |    6 +-
 .../ja/jasp-desktop/generate-module-info.sh   |   39 +
 pkgs/by-name/ja/jasp-desktop/module-info.json |  218 +++
 pkgs/by-name/ja/jasp-desktop/modules.nix      | 1480 ++++++++---------
 pkgs/by-name/ja/jasp-desktop/package.nix      |   24 +-
 pkgs/by-name/ja/jasp-desktop/update.sh        |    9 +
 6 files changed, 934 insertions(+), 842 deletions(-)
 create mode 100755 pkgs/by-name/ja/jasp-desktop/generate-module-info.sh
 create mode 100644 pkgs/by-name/ja/jasp-desktop/module-info.json
 create mode 100755 pkgs/by-name/ja/jasp-desktop/update.sh

diff --git a/pkgs/by-name/ja/jasp-desktop/boost.patch b/pkgs/by-name/ja/jasp-desktop/boost.patch
index 321c96660f82..fe0811aca002 100644
--- a/pkgs/by-name/ja/jasp-desktop/boost.patch
+++ b/pkgs/by-name/ja/jasp-desktop/boost.patch
@@ -2,14 +2,12 @@ diff --git a/Tools/CMake/Libraries.cmake b/Tools/CMake/Libraries.cmake
 index 3f0fa28..6cdcfad 100644
 --- a/Tools/CMake/Libraries.cmake
 +++ b/Tools/CMake/Libraries.cmake
-@@ -67,8 +67,8 @@ if((NOT LibArchive_FOUND) AND (NOT WIN32))
+@@ -67,7 +67,7 @@ if((NOT LibArchive_FOUND) AND (NOT WIN32))
    endif()
  endif()
  
 -set(Boost_USE_STATIC_LIBS ON)
--find_package(Boost 1.78 REQUIRED COMPONENTS system)
 +add_definitions(-DBOOST_LOG_DYN_LINK)
-+find_package(Boost 1.78 REQUIRED)
+ find_package(Boost 1.78)
  find_package(Qt6 REQUIRED COMPONENTS Core)
  
- get_target_property(QT_TARGET_TYPE Qt6::Core TYPE)
diff --git a/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh b/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh
new file mode 100755
index 000000000000..9c888c0e5803
--- /dev/null
+++ b/pkgs/by-name/ja/jasp-desktop/generate-module-info.sh
@@ -0,0 +1,39 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq nix-prefetch-github
+#shellcheck shell=bash
+set -euo pipefail
+
+pkg_dir="$(dirname "$0")"
+repo_root="$pkg_dir/../../../.."
+jaspRev="$(nix-instantiate --eval --raw "$repo_root" -A jasp-desktop.src.rev)"
+echo "Current jasp-desktop revision: $jaspRev" >&2
+
+bundlesJsonPath="$(nix-build --no-out-link "$repo_root" -A jasp-desktop.src)/Modules/remote-bundles.json"
+echo "Loading bundles from $bundlesJsonPath" >&2
+
+# We just need to parse the pname and the tag from the filename
+# so we don't care that we're using the entries of Windows-x86_64
+jq -r '
+  ."Windows-x86_64" | map(.url) | sort | .[] |
+  split("jasp-stats-modules/")[1] | split("/") |
+  [.[0], .[3]] | @tsv
+' "$bundlesJsonPath" | while IFS=$'\t' read -r pname tag; do
+  echo "Prefetching jasp-stats-modules/$pname at rev $tag" >&2
+  prefetchData=$(nix-prefetch-github jasp-stats-modules "$pname" --rev "refs/tags/$tag")
+
+  jq -c -n \
+    --arg pname "$pname" \
+    --arg tag "$tag" \
+    --argjson prefetchData "$prefetchData" \
+    '{
+      key: $pname,
+      value: {
+        pname: $pname,
+        version: $tag | split("_R-")[0],
+        tag: $tag,
+        hash: $prefetchData.hash
+      }
+    }'
+done | jq -s 'from_entries' > "$pkg_dir/module-info.json"
+
+echo "Successfully updated module-info.json" >&2
diff --git a/pkgs/by-name/ja/jasp-desktop/module-info.json b/pkgs/by-name/ja/jasp-desktop/module-info.json
new file mode 100644
index 000000000000..800364aee9ed
--- /dev/null
+++ b/pkgs/by-name/ja/jasp-desktop/module-info.json
@@ -0,0 +1,218 @@
+{
+  "jaspAcceptanceSampling": {
+    "pname": "jaspAcceptanceSampling",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-sbLzTuGr7r/OsIMliOfvwVsmgUgZxL+6rqiq4W+BIBc="
+  },
+  "jaspAnova": {
+    "pname": "jaspAnova",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-K695RXTxzbYVF+gh8gzFTsceTTNdx976yF6WiPHm3No="
+  },
+  "jaspAudit": {
+    "pname": "jaspAudit",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-1j6Na7Ikk8XJQjbTRRuK28K3jMVdUVe0FwTzo5ywppY="
+  },
+  "jaspBFF": {
+    "pname": "jaspBFF",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-bh3uLZcjfYpwaNmEzqVW5eNdPFq/Ig3bh7+1DgXYoF8="
+  },
+  "jaspBain": {
+    "pname": "jaspBain",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-CcelkJJD/rr5BOx8MaCkHfbUKp7/tvWOSSC+Ilsopc8="
+  },
+  "jaspBfpack": {
+    "pname": "jaspBfpack",
+    "version": "0.96.1-release.0",
+    "tag": "0.96.1-release.0_R-4-5-2_Release",
+    "hash": "sha256-YkJ5Hh8cmA70sLXE73U8LQ+LFfLN/kTJTptwgvnW2jA="
+  },
+  "jaspBsts": {
+    "pname": "jaspBsts",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-sFbn0yOr7ZaaO2APYNOshBcs1zvgIZUT89BvdRrN/+4="
+  },
+  "jaspCircular": {
+    "pname": "jaspCircular",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-fqBSR/um02+BXuu7gucd7WWG/RSOeLmhXHQl2wXiVGw="
+  },
+  "jaspCochrane": {
+    "pname": "jaspCochrane",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-z6rglW4wItG9akHWplpDBzB5yzRko/ze+DcQotJmHTg="
+  },
+  "jaspDescriptives": {
+    "pname": "jaspDescriptives",
+    "version": "0.96.5-release.0",
+    "tag": "0.96.5-release.0_R-4-5-2_Release",
+    "hash": "sha256-226O52pW8GRvmtTA4pS5xWosZ4JR5ONeD1RQvx/tpVg="
+  },
+  "jaspDistributions": {
+    "pname": "jaspDistributions",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-uZWCVCOFfNkLNjJJ82x4H5rKH1m7KE3UDX1p/7dn4uY="
+  },
+  "jaspEquivalenceTTests": {
+    "pname": "jaspEquivalenceTTests",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-4XFN6ikBfOZWHMTLbNPBwgMoYiLVULQE0XyNaoPQ40k="
+  },
+  "jaspEsci": {
+    "pname": "jaspEsci",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-pH1neP1GmL3usXP5ycQKGeLNzvfMV/UBrrKF718QaGI="
+  },
+  "jaspFactor": {
+    "pname": "jaspFactor",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-AU9nTrxZNseN0Wsp3932V3N+ax5CzfJMoEB128AR5LM="
+  },
+  "jaspFrequencies": {
+    "pname": "jaspFrequencies",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-qolgiJjiODzheW04fXdtxNqAreEny7ln+GlwV4ztRik="
+  },
+  "jaspJags": {
+    "pname": "jaspJags",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-f26njMClIUWNc4fGsPgwitzKbqdU6Ld+Ys6ukWAHE/M="
+  },
+  "jaspLearnBayes": {
+    "pname": "jaspLearnBayes",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-zqMcWFML/iexmegMtGWCe/OCGqwmWW98/XZfKVs6N8w="
+  },
+  "jaspLearnStats": {
+    "pname": "jaspLearnStats",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-Yvqhv269Uvr087IjiGMBzTHZj+4Wu5A8dN/F9+8odqY="
+  },
+  "jaspMachineLearning": {
+    "pname": "jaspMachineLearning",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-Wg1C/ZJL98U8JkMfeZcc4/83DmCHRYOIn2OglsMqImw="
+  },
+  "jaspMetaAnalysis": {
+    "pname": "jaspMetaAnalysis",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-bXHlYiGEtNMqr833ve3Qrdv+TCm7G4let07McMETUv8="
+  },
+  "jaspMixedModels": {
+    "pname": "jaspMixedModels",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-F7NEyqA+vW+66l/ZmWaVvTSbG+0fxI+SsgfV6GmwJLs="
+  },
+  "jaspNetwork": {
+    "pname": "jaspNetwork",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-alF9pDjBqrJvqDaJIOf9F/SWu/wrmspSFY/chE8/U9k="
+  },
+  "jaspPower": {
+    "pname": "jaspPower",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-Q5CBXoHr6jPs/UNMpyQXzhMm5a48G8LTYr37VKfzrrc="
+  },
+  "jaspPredictiveAnalytics": {
+    "pname": "jaspPredictiveAnalytics",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-CrpozVhA+vTv15dWUH9CqK37BdO7okE8XML6BYRsoYw="
+  },
+  "jaspProcess": {
+    "pname": "jaspProcess",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-ZO3Y+3qA84s0wUdL9iRqnc4vljzg69crH34eCbGWmOo="
+  },
+  "jaspProphet": {
+    "pname": "jaspProphet",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-rEBXWEVpavXiMljtvNfKLVvI8VIaTk+yymaGx4w/li8="
+  },
+  "jaspQualityControl": {
+    "pname": "jaspQualityControl",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-5DNz827MZHfmLnFXNUTFweMmOdDftxm6S8ZJwzCCDa8="
+  },
+  "jaspRegression": {
+    "pname": "jaspRegression",
+    "version": "0.95.5-release.13",
+    "tag": "0.95.5-release.13_R-4-5-2_Release",
+    "hash": "sha256-Tte/I2ZcNG0j4s4ka/1T0E+49IzN3KW38J0NpBy+seM="
+  },
+  "jaspReliability": {
+    "pname": "jaspReliability",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-uKacghynWflNIdeKryT6dFCD8zZhAM5AOiZwHk9YmJw="
+  },
+  "jaspRobustTTests": {
+    "pname": "jaspRobustTTests",
+    "version": "0.95.0-release.12",
+    "tag": "0.95.0-release.12_R-4-5-2_Release",
+    "hash": "sha256-U6qH0tKC7lLFvnTGK9mNli7Azh/SA6pUEJdsUoOCsYo="
+  },
+  "jaspSem": {
+    "pname": "jaspSem",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-atNjOnnmkpmViw7az+JwkugepHfLcdg2jbZzJkbgXQk="
+  },
+  "jaspSummaryStatistics": {
+    "pname": "jaspSummaryStatistics",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-UuC26atGRnRHwp1xhAJtj5vkdPvYjcs2WIPgAq/0Uvg="
+  },
+  "jaspSurvival": {
+    "pname": "jaspSurvival",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-P652YSopruDje69vXfeBMSBMU/GPmYCuRp7jd2ZneEI="
+  },
+  "jaspTTests": {
+    "pname": "jaspTTests",
+    "version": "0.95.5-release.13",
+    "tag": "0.95.5-release.13_R-4-5-2_Release",
+    "hash": "sha256-K1thMejBibf8nzP07QbKyS/j3FbbrGQNPdiBpkhKf1w="
+  },
+  "jaspTimeSeries": {
+    "pname": "jaspTimeSeries",
+    "version": "0.95.0-release.12",
+    "tag": "0.95.0-release.12_R-4-5-2_Release",
+    "hash": "sha256-FZEEa1n7B9Kt74L7dw+oYWmHBGobI78wUBzQ1wsKos8="
+  },
+  "jaspVisualModeling": {
+    "pname": "jaspVisualModeling",
+    "version": "0.95.5-release.12",
+    "tag": "0.95.5-release.12_R-4-5-2_Release",
+    "hash": "sha256-lhvH69LUIzXsFQ730hqcWnkTK0aeMhal3VhSTrr4eHc="
+  }
+}
diff --git a/pkgs/by-name/ja/jasp-desktop/modules.nix b/pkgs/by-name/ja/jasp-desktop/modules.nix
index 8c5f350abe84..db20bc6c9248 100644
--- a/pkgs/by-name/ja/jasp-desktop/modules.nix
+++ b/pkgs/by-name/ja/jasp-desktop/modules.nix
@@ -1,867 +1,691 @@
 {
+  lib,
   rPackages,
   fetchFromGitHub,
   jasp-src,
   jasp-version,
 }:
 
-with rPackages;
 let
-  jaspGraphs = buildRPackage rec {
-    pname = "jaspGraphs";
-    version = "0.95.3";
+  inherit (rPackages) buildRPackage;
+  customRPackages =
+    rPackages
+    // jaspModules
+    // {
+      jaspGraphs = buildRPackage rec {
+        pname = "jaspGraphs";
+        version = "0.96.0";
 
-    src = fetchFromGitHub {
-      owner = "jasp-stats";
-      repo = "jaspGraphs";
-      tag = "v${version}";
-      hash = "sha256-h2jYFtMFGbaIO1Ed75I2Q0+ut0bR8zBaZ3RZWcTpxMs=";
-    };
+        src = fetchFromGitHub {
+          owner = "jasp-stats";
+          repo = "jaspGraphs";
+          tag = "v${version}";
+          hash = "sha256-aTemaJA3ZitDeYob3QbE4qtjyd5JN0i65OtrpoaopNg=";
+        };
 
-    propagatedBuildInputs = [
-      ggplot2
-      gridExtra
-      gtable
-      lifecycle
-      jsonlite
-      R6
-      RColorBrewer
-      rlang
-      scales
-      viridisLite
-    ];
-  };
+        propagatedBuildInputs = with customRPackages; [
+          ggplot2
+          gridExtra
+          gtable
+          htmlwidgets
+          lifecycle
+          jsonlite
+          plotly
+          R6
+          RColorBrewer
+          rlang
+          scales
+          viridisLite
+        ];
+      };
 
-  jaspBase = buildRPackage {
-    pname = "jaspBase";
-    version = jasp-version;
+      jaspBase = buildRPackage {
+        pname = "jaspBase";
+        version = jasp-version;
 
-    src = jasp-src;
-    sourceRoot = "${jasp-src.name}/Engine/jaspBase";
+        src = jasp-src;
+        sourceRoot = "${jasp-src.name}/Engine/jaspBase";
 
-    preConfigure = ''
-      mkdir -p ./inst/include/
-      cp -r --no-preserve=all ../../Common ./inst/include/Common
-      export INCLUDE_DIR=$(pwd)/inst/include/Common/
-    '';
+        preConfigure = ''
+          mkdir -p ./inst/include/
+          cp -r --no-preserve=all ../../Common ./inst/include/Common
+          export INCLUDE_DIR=$(pwd)/inst/include/Common/
+        '';
 
-    propagatedBuildInputs = [
-      cli
-      codetools
-      ggplot2
-      gridExtra
-      gridGraphics
-      jaspGraphs
-      jsonlite
-      lifecycle
-      modules
-      officer
-      pkgbuild
-      plyr
-      qgraph
-      ragg
-      R6
-      Rcpp
-      renv
-      remotes
-      rjson
-      rvg
-      svglite
-      systemfonts
-      withr
-    ];
-  };
+        propagatedBuildInputs = with customRPackages; [
+          cli
+          codetools
+          ggplot2
+          gridExtra
+          gridGraphics
+          jaspGraphs
+          jsonlite
+          lifecycle
+          modules
+          officer
+          pkgbuild
+          plyr
+          qgraph
+          ragg
+          R6
+          Rcpp
+          renv
+          remotes
+          rjson
+          rvg
+          svglite
+          systemfonts
+          withr
+        ];
+      };
 
-  stanova = buildRPackage {
-    pname = "stanova";
-    version = "0.3-unstable-2021-06-06";
+      stanova = buildRPackage {
+        pname = "stanova";
+        version = "0.3-unstable-2021-06-06";
 
-    src = fetchFromGitHub {
-      owner = "bayesstuff";
-      repo = "stanova";
-      rev = "988ad8e07cda1674b881570a85502be7795fbd4e";
-      hash = "sha256-tAeHqTHao2KVRNFBDWmuF++H31aNN6O1ss1Io500QBY=";
-    };
+        src = fetchFromGitHub {
+          owner = "bayesstuff";
+          repo = "stanova";
+          rev = "988ad8e07cda1674b881570a85502be7795fbd4e";
+          hash = "sha256-tAeHqTHao2KVRNFBDWmuF++H31aNN6O1ss1Io500QBY=";
+        };
 
-    propagatedBuildInputs = [
-      emmeans
-      lme4
-      coda
-      rstan
-      MASS
-    ];
-  };
+        propagatedBuildInputs = with customRPackages; [
+          emmeans
+          lme4
+          coda
+          rstan
+          MASS
+        ];
+      };
 
-  bstats = buildRPackage {
-    pname = "bstats";
-    version = "0.0.0.9004-unstable-2023-09-08";
+      bstats = buildRPackage {
+        pname = "bstats";
+        version = "0.0.0.9004-unstable-2023-09-08";
 
-    src = fetchFromGitHub {
-      owner = "AlexanderLyNL";
-      repo = "bstats";
-      rev = "42d34c18df08d233825bae34fdc0dfa0cd70ce8c";
-      hash = "sha256-N2KmbTPbyvzsZTWBRE2x7bteccnzokUWDOB4mOWUdJk=";
-    };
+        src = fetchFromGitHub {
+          owner = "AlexanderLyNL";
+          repo = "bstats";
+          rev = "42d34c18df08d233825bae34fdc0dfa0cd70ce8c";
+          hash = "sha256-N2KmbTPbyvzsZTWBRE2x7bteccnzokUWDOB4mOWUdJk=";
+        };
 
-    propagatedBuildInputs = [
-      hypergeo
-      purrr
-      SuppDists
-    ];
-  };
+        propagatedBuildInputs = with customRPackages; [
+          hypergeo
+          purrr
+          SuppDists
+        ];
+      };
 
-  flexplot = buildRPackage {
-    pname = "flexplot";
-    version = "0.26.3";
+      flexplot = buildRPackage {
+        pname = "flexplot";
+        version = "0.26.3";
 
-    src = fetchFromGitHub {
-      owner = "dustinfife";
-      repo = "flexplot";
-      rev = "cae36ba45502ce1794ad35cfeaf0155275db3056";
-      hash = "sha256-aOCYy21EQ/lGDWQvkGAspTSZiJif8mlS2lCwS180dUA=";
-    };
+        src = fetchFromGitHub {
+          owner = "dustinfife";
+          repo = "flexplot";
+          rev = "cae36ba45502ce1794ad35cfeaf0155275db3056";
+          hash = "sha256-aOCYy21EQ/lGDWQvkGAspTSZiJif8mlS2lCwS180dUA=";
+        };
 
-    propagatedBuildInputs = [
-      cowplot
-      MASS
-      tibble
-      withr
-      dplyr
-      magrittr
-      forcats
-      purrr
-      plyr
-      R6
-      ggplot2
-      patchwork
-      ggsci
-      lme4
-      party
-      mgcv
-      rlang
-    ];
-  };
+        propagatedBuildInputs = with customRPackages; [
+          cowplot
+          MASS
+          tibble
+          withr
+          dplyr
+          magrittr
+          forcats
+          purrr
+          plyr
+          R6
+          ggplot2
+          patchwork
+          ggsci
+          lme4
+          party
+          mgcv
+          rlang
+        ];
+      };
 
-  # conting has been removed from CRAN
-  conting' = buildRPackage {
-    pname = "conting";
-    version = "1.7.9999";
+      # conting has been removed from CRAN
+      conting = buildRPackage {
+        pname = "conting";
+        version = "1.7.9999";
 
-    src = fetchFromGitHub {
-      owner = "vandenman";
-      repo = "conting";
-      rev = "03a4eb9a687e015d602022a01d4e638324c110c8";
-      hash = "sha256-Sp09YZz1WGyefn31Zy1qGufoKjtuEEZHO+wJvoLArf0=";
+        src = fetchFromGitHub {
+          owner = "vandenman";
+          repo = "conting";
+          rev = "03a4eb9a687e015d602022a01d4e638324c110c8";
+          hash = "sha256-Sp09YZz1WGyefn31Zy1qGufoKjtuEEZHO+wJvoLArf0=";
+        };
+
+        propagatedBuildInputs = with customRPackages; [
+          mvtnorm
+          gtools
+          tseries
+          coda
+        ];
+      };
     };
 
-    propagatedBuildInputs = [
-      mvtnorm
-      gtools
-      tseries
-      coda
-    ];
-  };
+  moduleInfo = lib.importJSON ./module-info.json;
 
-  buildJaspModule =
-    {
-      pname,
-      version,
-      rev ? "refs/tags/v${version}",
-      hash,
-      deps,
-    }:
+  jaspModules = lib.mapAttrs (
+    name: info:
     buildRPackage {
-      inherit pname version;
+      inherit (info) pname version;
       src = fetchFromGitHub {
-        name = "${pname}-${version}-source";
-        owner = "jasp-stats";
-        repo = pname;
-        inherit rev hash;
+        name = "${info.pname}-${info.version}-source";
+        owner = "jasp-stats-modules";
+        repo = info.pname;
+        tag = info.tag;
+        hash = info.hash;
       };
-      propagatedBuildInputs = deps;
+      propagatedBuildInputs = moduleDeps.${info.pname};
+
       # some packages have a .Rprofile that tries to activate renv
       # we disable this by removing .Rprofile
       postPatch = ''
         rm -f .Rprofile
       '';
-    };
-in
-{
-  inherit jaspBase;
-
-  modules = rec {
-    jaspAcceptanceSampling = buildJaspModule {
-      pname = "jaspAcceptanceSampling";
-      version = "0.96.0";
-      hash = "sha256-sbLzTuGr7r/OsIMliOfvwVsmgUgZxL+6rqiq4W+BIBc=";
-      deps = [
-        abtest
-        BayesFactor
-        conting'
-        ggplot2
-        jaspBase
-        jaspGraphs
-        plyr
-        stringr
-        vcd
-        vcdExtra
-        AcceptanceSampling
-      ];
-    };
-    jaspAnova = buildJaspModule {
-      pname = "jaspAnova";
-      version = "0.96.0";
-      hash = "sha256-K695RXTxzbYVF+gh8gzFTsceTTNdx976yF6WiPHm3No=";
-      deps = [
-        afex
-        BayesFactor
-        boot
-        car
-        colorspace
-        emmeans
-        effectsize
-        ggplot2
-        jaspBase
-        jaspDescriptives
-        jaspGraphs
-        jaspTTests
-        KernSmooth
-        matrixStats
-        multcomp
-        multcompView
-        mvShapiroTest
-        onewaytests
-        plyr
-        stringi
-        stringr
-        restriktor
-      ];
-    };
-    jaspAudit = buildJaspModule {
-      pname = "jaspAudit";
-      version = "0.96.0";
-      hash = "sha256-1j6Na7Ikk8XJQjbTRRuK28K3jMVdUVe0FwTzo5ywppY=";
-      deps = [
-        bstats
-        extraDistr
-        ggplot2
-        ggrepel
-        jaspBase
-        jaspGraphs
-        jfa
-      ];
-    };
-    jaspBain = buildJaspModule {
-      pname = "jaspBain";
-      version = "0.96.0";
-      hash = "sha256-CcelkJJD/rr5BOx8MaCkHfbUKp7/tvWOSSC+Ilsopc8=";
-      deps = [
-        bain
-        lavaan
-        ggplot2
-        semPlot
-        stringr
-        jaspBase
-        jaspGraphs
-        jaspSem
-      ];
-    };
-    jaspBFF = buildJaspModule {
-      pname = "jaspBFF";
-      version = "0.96.0";
-      hash = "sha256-bh3uLZcjfYpwaNmEzqVW5eNdPFq/Ig3bh7+1DgXYoF8=";
-      deps = [
-        BFF
-        jaspBase
-        jaspGraphs
-      ];
-    };
-    jaspBfpack = buildJaspModule {
-      pname = "jaspBfpack";
-      version = "0.96.0";
-      hash = "sha256-S1lKrMC6BG6cjJWuxVYVtUciZIeePX0Nx/IvwCjixHY=";
-      deps = [
-        BFpack
-        bain
-        ggplot2
-        stringr
-        coda
-        jaspBase
-        jaspGraphs
-      ];
-    };
-    jaspBsts = buildJaspModule {
-      pname = "jaspBsts";
-      version = "0.96.0";
-      hash = "sha256-sFbn0yOr7ZaaO2APYNOshBcs1zvgIZUT89BvdRrN/+4=";
-      deps = [
-        Boom
-        bsts
-        ggplot2
-        jaspBase
-        jaspGraphs
-        matrixStats
-        reshape2
-      ];
-    };
-    jaspCircular = buildJaspModule {
-      pname = "jaspCircular";
-      version = "0.96.0";
-      hash = "sha256-fqBSR/um02+BXuu7gucd7WWG/RSOeLmhXHQl2wXiVGw=";
-      deps = [
-        jaspBase
-        jaspGraphs
-        circular
-        ggplot2
-      ];
-    };
-    jaspCochrane = buildJaspModule {
-      pname = "jaspCochrane";
-      version = "0.96.0";
-      hash = "sha256-z6rglW4wItG9akHWplpDBzB5yzRko/ze+DcQotJmHTg=";
-      deps = [
-        jaspBase
-        jaspGraphs
-        jaspDescriptives
-        jaspMetaAnalysis
-      ];
-    };
-    jaspDescriptives = buildJaspModule {
-      pname = "jaspDescriptives";
-      version = "0.96.0";
-      hash = "sha256-cJCTglQhU5fCH7henOKA0h39VuA07zVVfATtuct8tqY=";
-      deps = [
-        ggplot2
-        ggrepel
-        jaspBase
-        jaspGraphs
-        jaspTTests
-        forecast
-        flexplot
-        ggrain
-        ggh4x
-        ggpp
-        ggtext
-        dplyr
-        tidyplots
-        ggpubr
-        forcats
-        patchwork
-      ];
-    };
+    }
+  ) moduleInfo;
 
-    jaspDistributions = buildJaspModule {
-      pname = "jaspDistributions";
-      version = "0.96.0";
-      hash = "sha256-uZWCVCOFfNkLNjJJ82x4H5rKH1m7KE3UDX1p/7dn4uY=";
-      deps = [
-        car
-        fitdistrplus
-        ggplot2
-        goftest
-        gnorm
-        jaspBase
-        jaspGraphs
-        MASS
-        nortest
-        sgt
-        sn
-      ];
-    };
-    jaspEquivalenceTTests = buildJaspModule {
-      pname = "jaspEquivalenceTTests";
-      version = "0.96.0";
-      hash = "sha256-4XFN6ikBfOZWHMTLbNPBwgMoYiLVULQE0XyNaoPQ40k=";
-      deps = [
-        BayesFactor
-        ggplot2
-        jaspBase
-        jaspGraphs
-        metaBMA
-        TOSTER
-        jaspTTests
-      ];
-    };
-    jaspEsci = buildJaspModule {
-      pname = "jaspEsci";
-      version = "0.96.0";
-      hash = "sha256-pH1neP1GmL3usXP5ycQKGeLNzvfMV/UBrrKF718QaGI=";
-      deps = [
-        jaspBase
-        jaspGraphs
-        esci
-        glue
-        vdiffr
-        legendry
-      ];
-    };
-    jaspFactor = buildJaspModule {
-      pname = "jaspFactor";
-      version = "0.96.0";
-      hash = "sha256-AU9nTrxZNseN0Wsp3932V3N+ax5CzfJMoEB128AR5LM=";
-      deps = [
-        ggplot2
-        jaspBase
-        jaspGraphs
-        jaspSem
-        lavaan
-        psych
-        qgraph
-        reshape2
-        semPlot
-        GPArotation
-        Rcsdp
-        semTools
-      ];
-    };
-    jaspFrequencies = buildJaspModule {
-      pname = "jaspFrequencies";
-      version = "0.96.0";
-      hash = "sha256-qolgiJjiODzheW04fXdtxNqAreEny7ln+GlwV4ztRik=";
-      deps = [
-        abtest
-        BayesFactor
-        bridgesampling
-        conting'
-        multibridge
-        ggplot2
-        interp
-        jaspBase
-        jaspGraphs
-        plyr
-        stringr
-        vcd
-        vcdExtra
-      ];
-    };
-    jaspJags = buildJaspModule {
-      pname = "jaspJags";
-      version = "0.96.0";
-      hash = "sha256-f26njMClIUWNc4fGsPgwitzKbqdU6Ld+Ys6ukWAHE/M=";
-      deps = [
-        coda
-        ggplot2
-        ggtext
-        hexbin
-        jaspBase
-        jaspGraphs
-        rjags
-        runjags
-        scales
-        stringr
-      ];
-    };
-    jaspLearnBayes = buildJaspModule {
-      pname = "jaspLearnBayes";
-      version = "0.96.0";
-      hash = "sha256-zqMcWFML/iexmegMtGWCe/OCGqwmWW98/XZfKVs6N8w=";
-      deps = [
-        extraDistr
-        ggplot2
-        HDInterval
-        jaspBase
-        jaspGraphs
-        MASS
-        MCMCpack
-        MGLM
-        scales
-        ggalluvial
-        ragg
-        rjags
-        runjags
-        ggdist
-        png
-        posterior
-      ];
-    };
-    jaspLearnStats = buildJaspModule {
-      pname = "jaspLearnStats";
-      version = "0.96.0";
-      hash = "sha256-Yvqhv269Uvr087IjiGMBzTHZj+4Wu5A8dN/F9+8odqY=";
-      deps = [
-        extraDistr
-        ggplot2
-        jaspBase
-        jaspGraphs
-        jaspDistributions
-        jaspDescriptives
-        jaspTTests
-        ggforce
-        tidyr
-        igraph
-        HDInterval
-        metafor
-      ];
-    };
-    jaspMachineLearning = buildJaspModule {
-      pname = "jaspMachineLearning";
-      version = "0.96.0";
-      hash = "sha256-Wg1C/ZJL98U8JkMfeZcc4/83DmCHRYOIn2OglsMqImw=";
-      deps = [
-        kknn
-        AUC
-        cluster
-        colorspace
-        DALEX
-        dbscan
-        e1071
-        fpc
-        gbm
-        Gmedian
-        ggparty
-        ggdendro
-        ggnetwork
-        ggplot2
-        ggrepel
-        ggridges
-        glmnet
-        jaspBase
-        jaspGraphs
-        MASS
-        mclust
-        mvnormalTest
-        neuralnet
-        network
-        partykit
-        plyr
-        randomForest
-        rpart
-        ROCR
-        Rtsne
-        signal
-        VGAM
-      ];
-    };
-    jaspMetaAnalysis = buildJaspModule {
-      pname = "jaspMetaAnalysis";
-      version = "0.96.0";
-      hash = "sha256-bXHlYiGEtNMqr833ve3Qrdv+TCm7G4let07McMETUv8=";
-      deps = [
-        dplyr
-        ggplot2
-        jaspBase
-        jaspGraphs
-        jaspSem
-        MASS
-        metaBMA
-        metafor
-        metaSEM
-        psych
-        purrr
-        rstan
-        stringr
-        tibble
-        tidyr
-        weightr
-        BayesTools
-        RoBMA
-        metamisc
-        ggmcmc
-        pema
-        clubSandwich
-        CompQuadForm
-        sp
-        dfoptim
-        nleqslv
-        patchwork
-      ];
-    };
-    jaspMixedModels = buildJaspModule {
-      pname = "jaspMixedModels";
-      version = "0.96.0";
-      hash = "sha256-F7NEyqA+vW+66l/ZmWaVvTSbG+0fxI+SsgfV6GmwJLs=";
-      deps = [
-        afex
-        emmeans
-        ggplot2
-        jaspBase
-        jaspGraphs
-        lme4
-        loo
-        mgcv
-        rstan
-        rstanarm
-        stanova
-        withr
-      ];
-    };
-    jaspNetwork = buildJaspModule {
-      pname = "jaspNetwork";
-      version = "0.96.0";
-      hash = "sha256-alF9pDjBqrJvqDaJIOf9F/SWu/wrmspSFY/chE8/U9k=";
-      deps = [
-        bootnet
-        easybgm
-        corpcor
-        dplyr
-        foreach
-        ggplot2
-        gtools
-        HDInterval
-        huge
-        IsingSampler
-        jaspBase
-        jaspGraphs
-        mvtnorm
-        qgraph
-        reshape2
-        snow
-        stringr
-      ];
-    };
-    jaspPower = buildJaspModule {
-      pname = "jaspPower";
-      version = "0.96.0";
-      hash = "sha256-Q5CBXoHr6jPs/UNMpyQXzhMm5a48G8LTYr37VKfzrrc=";
-      deps = [
-        pwr
-        jaspBase
-        jaspGraphs
-        viridis
-      ];
-    };
-    jaspPredictiveAnalytics = buildJaspModule {
-      pname = "jaspPredictiveAnalytics";
-      version = "0.96.0";
-      hash = "sha256-CrpozVhA+vTv15dWUH9CqK37BdO7okE8XML6BYRsoYw=";
-      deps = [
-        jaspBase
-        jaspGraphs
-        bsts
-        bssm
-        precrec
-        reshape2
-        Boom
-        lubridate
-        prophet
-        BART
-        EBMAforecast
-        imputeTS
-        scoringRules
-        scoringutils
-      ];
-    };
-    jaspProcess = buildJaspModule {
-      pname = "jaspProcess";
-      version = "0.96.0";
-      hash = "sha256-ZO3Y+3qA84s0wUdL9iRqnc4vljzg69crH34eCbGWmOo=";
-      deps = [
-        blavaan
-        dagitty
-        ggplot2
-        ggraph
-        jaspBase
-        jaspGraphs
-        jaspJags
-        runjags
-      ];
-    };
-    jaspProphet = buildJaspModule {
-      pname = "jaspProphet";
-      version = "0.96.0";
-      hash = "sha256-rEBXWEVpavXiMljtvNfKLVvI8VIaTk+yymaGx4w/li8=";
-      deps = [
-        rstan
-        ggplot2
-        jaspBase
-        jaspGraphs
-        prophet
-        scales
-      ];
-    };
-    jaspQualityControl = buildJaspModule {
-      pname = "jaspQualityControl";
-      version = "0.96.0";
-      hash = "sha256-5DNz827MZHfmLnFXNUTFweMmOdDftxm6S8ZJwzCCDa8=";
-      deps = [
-        car
-        cowplot
-        daewr
-        desirability
-        DoE_base
-        EnvStats
-        FAdist
-        fitdistrplus
-        FrF2
-        ggplot2
-        ggrepel
-        goftest
-        ggpp
-        irr
-        jaspBase
-        jaspDescriptives
-        jaspGraphs
-        mle_tools
-        psych
-        qcc
-        rsm
-        Rspc
-        tidyr
-        tibble
-        vipor
-        weibullness
-        flexsurv
-      ];
-    };
-    jaspRegression = buildJaspModule {
-      pname = "jaspRegression";
-      version = "0.96.0";
-      rev = "b0ecad26bb248964e778ee6d4486d671b83930b2";
-      hash = "sha256-wm/Fz/wA7B96bzj8UylZjFgrrZgwOTdGnCsmfaCPGp0=";
-      deps = [
-        BAS
-        boot
-        bstats
-        combinat
-        emmeans
-        ggplot2
-        ggrepel
-        jaspAnova
-        jaspBase
-        jaspDescriptives
-        jaspGraphs
-        jaspTTests
-        lmtest
-        logistf
-        MASS
-        matrixStats
-        mdscore
-        ppcor
-        purrr
-        Rcpp
-        statmod
-        VGAM
-      ];
-    };
-    jaspReliability = buildJaspModule {
-      pname = "jaspReliability";
-      version = "0.96.0";
-      hash = "sha256-WZW9CAAKdEYUTwGC1zmtChvntgRTkLL6xwrpukDoqSo=";
-      deps = [
-        Bayesrel
-        coda
-        ggplot2
-        ggridges
-        irr
-        jaspBase
-        jaspGraphs
-        LaplacesDemon
-        lme4
-        MASS
-        psych
-        mirt
-      ];
-    };
-    jaspRobustTTests = buildJaspModule {
-      pname = "jaspRobustTTests";
-      version = "0.96.0";
-      hash = "sha256-U6qH0tKC7lLFvnTGK9mNli7Azh/SA6pUEJdsUoOCsYo=";
-      deps = [
-        RoBTT
-        ggplot2
-        jaspBase
-        jaspGraphs
-      ];
-    };
-    jaspSem = buildJaspModule {
-      pname = "jaspSem";
-      version = "0.96.0";
-      hash = "sha256-acSH/0IbqDxSOZi30zBjDgU3I6jxUYCgVG9B7dbkAh8=";
-      deps = [
-        forcats
-        ggplot2
-        lavaan
-        cSEM
-        reshape2
-        jaspBase
-        jaspGraphs
-        semPlot
-        semTools
-        stringr
-        tibble
-        tidyr
-        SEMsens
-        mxsem
-        OpenMx
-      ];
-    };
-    jaspSummaryStatistics = buildJaspModule {
-      pname = "jaspSummaryStatistics";
-      version = "0.96.0";
-      hash = "sha256-UuC26atGRnRHwp1xhAJtj5vkdPvYjcs2WIPgAq/0Uvg=";
-      deps = [
-        BayesFactor
-        bstats
-        jaspBase
-        jaspFrequencies
-        jaspGraphs
-        jaspRegression
-        jaspTTests
-        jaspAnova
-        jaspDescriptives
-        SuppDists
-        bayesplay
-      ];
-    };
-    jaspSurvival = buildJaspModule {
-      pname = "jaspSurvival";
-      version = "0.96.0";
-      hash = "sha256-P652YSopruDje69vXfeBMSBMU/GPmYCuRp7jd2ZneEI=";
-      deps = [
-        survival
-        ggsurvfit
-        flexsurv
-        jaspBase
-        jaspGraphs
-      ];
-    };
-    jaspTTests = buildJaspModule {
-      pname = "jaspTTests";
-      version = "0.96.0";
-      hash = "sha256-K1thMejBibf8nzP07QbKyS/j3FbbrGQNPdiBpkhKf1w=";
-      deps = [
-        BayesFactor
-        car
-        ggplot2
-        jaspBase
-        jaspGraphs
-        logspline
-        plotrix
-        plyr
-      ];
-    };
-    jaspTestModule = buildJaspModule {
-      pname = "jaspTestModule";
-      version = "0.95.3";
-      hash = "sha256-kzwGm4hHkO1+mzmCl792oDQimJrsw4xIhd+e91PrOMg=";
-      deps = [
-        jaspBase
-        jaspGraphs
-        svglite
-        stringi
-      ];
-    };
-    jaspTimeSeries = buildJaspModule {
-      pname = "jaspTimeSeries";
-      version = "0.96.0";
-      hash = "sha256-FZEEa1n7B9Kt74L7dw+oYWmHBGobI78wUBzQ1wsKos8=";
-      deps = [
-        jaspBase
-        jaspGraphs
-        jaspDescriptives
-        forecast
-      ];
-    };
-    jaspVisualModeling = buildJaspModule {
-      pname = "jaspVisualModeling";
-      version = "0.96.0";
-      hash = "sha256-lhvH69LUIzXsFQ730hqcWnkTK0aeMhal3VhSTrr4eHc=";
-      deps = [
-        flexplot
-        jaspBase
-        jaspGraphs
-        jaspDescriptives
-      ];
-    };
+  moduleDeps = with customRPackages; {
+    jaspAcceptanceSampling = [
+      abtest
+      BayesFactor
+      conting
+      ggplot2
+      jaspBase
+      jaspGraphs
+      plyr
+      stringr
+      vcd
+      vcdExtra
+      AcceptanceSampling
+    ];
+    jaspAnova = [
+      afex
+      BayesFactor
+      boot
+      car
+      colorspace
+      emmeans
+      effectsize
+      ggplot2
+      jaspBase
+      jaspDescriptives
+      jaspGraphs
+      jaspTTests
+      KernSmooth
+      matrixStats
+      multcomp
+      multcompView
+      mvShapiroTest
+      onewaytests
+      plyr
+      stringi
+      stringr
+      restriktor
+    ];
+    jaspAudit = [
+      bstats
+      extraDistr
+      ggplot2
+      ggrepel
+      jaspBase
+      jaspGraphs
+      jfa
+    ];
+    jaspBain = [
+      bain
+      lavaan
+      ggplot2
+      semPlot
+      stringr
+      jaspBase
+      jaspGraphs
+      jaspSem
+    ];
+    jaspBFF = [
+      BFF
+      jaspBase
+      jaspGraphs
+    ];
+    jaspBfpack = [
+      BFpack
+      bain
+      ggplot2
+      stringr
+      coda
+      jaspBase
+      jaspGraphs
+    ];
+    jaspBsts = [
+      Boom
+      bsts
+      ggplot2
+      jaspBase
+      jaspGraphs
+      matrixStats
+      reshape2
+    ];
+    jaspCircular = [
+      jaspBase
+      jaspGraphs
+      circular
+      ggplot2
+    ];
+    jaspCochrane = [
+      jaspBase
+      jaspGraphs
+      jaspDescriptives
+      jaspMetaAnalysis
+    ];
+    jaspDescriptives = [
+      ggplot2
+      ggrepel
+      jaspBase
+      jaspGraphs
+      jaspTTests
+      forecast
+      flexplot
+      ggrain
+      ggh4x
+      ggpp
+      ggtext
+      dplyr
+      tidyplots
+      ggpubr
+      forcats
+      patchwork
+    ];
+    jaspDistributions = [
+      car
+      fitdistrplus
+      ggplot2
+      goftest
+      gnorm
+      jaspBase
+      jaspGraphs
+      MASS
+      nortest
+      sgt
+      sn
+    ];
+    jaspEquivalenceTTests = [
+      BayesFactor
+      ggplot2
+      jaspBase
+      jaspGraphs
+      metaBMA
+      TOSTER
+      jaspTTests
+    ];
+    jaspEsci = [
+      jaspBase
+      jaspGraphs
+      esci
+      glue
+      vdiffr
+      legendry
+    ];
+    jaspFactor = [
+      ggplot2
+      jaspBase
+      jaspGraphs
+      jaspSem
+      lavaan
+      psych
+      qgraph
+      reshape2
+      semPlot
+      GPArotation
+      Rcsdp
+      semTools
+    ];
+    jaspFrequencies = [
+      abtest
+      BayesFactor
+      bridgesampling
+      conting
+      multibridge
+      ggplot2
+      interp
+      jaspBase
+      jaspGraphs
+      plyr
+      stringr
+      vcd
+      vcdExtra
+    ];
+    jaspJags = [
+      coda
+      ggplot2
+      ggtext
+      hexbin
+      jaspBase
+      jaspGraphs
+      rjags
+      runjags
+      scales
+      stringr
+    ];
+    jaspLearnBayes = [
+      extraDistr
+      ggplot2
+      HDInterval
+      jaspBase
+      jaspGraphs
+      MASS
+      MCMCpack
+      MGLM
+      scales
+      ggalluvial
+      ragg
+      rjags
+      runjags
+      ggdist
+      png
+      posterior
+    ];
+    jaspLearnStats = [
+      extraDistr
+      ggplot2
+      jaspBase
+      jaspGraphs
+      jaspDistributions
+      jaspDescriptives
+      jaspTTests
+      ggforce
+      tidyr
+      igraph
+      HDInterval
+      metafor
+    ];
+    jaspMachineLearning = [
+      kknn
+      AUC
+      cluster
+      colorspace
+      DALEX
+      dbscan
+      e1071
+      fpc
+      gbm
+      Gmedian
+      ggparty
+      ggdendro
+      ggnetwork
+      ggplot2
+      ggrepel
+      ggridges
+      glmnet
+      jaspBase
+      jaspGraphs
+      MASS
+      mclust
+      mvnormalTest
+      neuralnet
+      network
+      partykit
+      plyr
+      randomForest
+      rpart
+      ROCR
+      Rtsne
+      signal
+      VGAM
+    ];
+    jaspMetaAnalysis = [
+      dplyr
+      ggplot2
+      jaspBase
+      jaspGraphs
+      jaspSem
+      MASS
+      metaBMA
+      metafor
+      metaSEM
+      psych
+      purrr
+      rstan
+      stringr
+      tibble
+      tidyr
+      weightr
+      BayesTools
+      RoBMA
+      metamisc
+      ggmcmc
+      pema
+      clubSandwich
+      CompQuadForm
+      sp
+      dfoptim
+      nleqslv
+      patchwork
+    ];
+    jaspMixedModels = [
+      afex
+      emmeans
+      ggplot2
+      jaspBase
+      jaspGraphs
+      lme4
+      loo
+      mgcv
+      rstan
+      rstanarm
+      stanova
+      withr
+    ];
+    jaspNetwork = [
+      bootnet
+      easybgm
+      corpcor
+      dplyr
+      foreach
+      ggplot2
+      gtools
+      HDInterval
+      huge
+      IsingSampler
+      jaspBase
+      jaspGraphs
+      mvtnorm
+      qgraph
+      reshape2
+      snow
+      stringr
+    ];
+    jaspPower = [
+      pwr
+      jaspBase
+      jaspGraphs
+      viridis
+    ];
+    jaspPredictiveAnalytics = [
+      jaspBase
+      jaspGraphs
+      bsts
+      bssm
+      precrec
+      reshape2
+      Boom
+      lubridate
+      prophet
+      BART
+      EBMAforecast
+      imputeTS
+      scoringRules
+      scoringutils
+    ];
+    jaspProcess = [
+      blavaan
+      dagitty
+      ggplot2
+      ggraph
+      jaspBase
+      jaspGraphs
+      jaspJags
+      runjags
+    ];
+    jaspProphet = [
+      rstan
+      ggplot2
+      jaspBase
+      jaspGraphs
+      prophet
+      scales
+    ];
+    jaspQualityControl = [
+      car
+      cowplot
+      daewr
+      desirability
+      DoE_base
+      EnvStats
+      FAdist
+      fitdistrplus
+      FrF2
+      ggplot2
+      ggrepel
+      goftest
+      ggpp
+      irr
+      jaspBase
+      jaspDescriptives
+      jaspGraphs
+      mle_tools
+      psych
+      qcc
+      rsm
+      Rspc
+      tidyr
+      tibble
+      vipor
+      weibullness
+      flexsurv
+    ];
+    jaspRegression = [
+      BAS
+      boot
+      bstats
+      combinat
+      emmeans
+      ggplot2
+      ggrepel
+      jaspAnova
+      jaspBase
+      jaspDescriptives
+      jaspGraphs
+      jaspTTests
+      lmtest
+      logistf
+      MASS
+      matrixStats
+      mdscore
+      ppcor
+      purrr
+      Rcpp
+      statmod
+      VGAM
+    ];
+    jaspReliability = [
+      Bayesrel
+      coda
+      ggplot2
+      ggridges
+      irr
+      jaspBase
+      jaspGraphs
+      LaplacesDemon
+      lme4
+      MASS
+      psych
+      mirt
+    ];
+    jaspRobustTTests = [
+      RoBTT
+      ggplot2
+      jaspBase
+      jaspGraphs
+    ];
+    jaspSem = [
+      forcats
+      ggplot2
+      lavaan
+      cSEM
+      reshape2
+      jaspBase
+      jaspGraphs
+      semPlot
+      semTools
+      stringr
+      tibble
+      tidyr
+      SEMsens
+      mxsem
+      OpenMx
+    ];
+    jaspSummaryStatistics = [
+      BayesFactor
+      bstats
+      jaspBase
+      jaspFrequencies
+      jaspGraphs
+      jaspRegression
+      jaspTTests
+      jaspAnova
+      jaspDescriptives
+      SuppDists
+      bayesplay
+    ];
+    jaspSurvival = [
+      survival
+      ggsurvfit
+      flexsurv
+      jaspBase
+      jaspGraphs
+    ];
+    jaspTTests = [
+      BayesFactor
+      car
+      ggplot2
+      jaspBase
+      jaspGraphs
+      logspline
+      plotrix
+      plyr
+    ];
+    jaspTestModule = [
+      jaspBase
+      jaspGraphs
+      svglite
+      stringi
+    ];
+    jaspTimeSeries = [
+      jaspBase
+      jaspGraphs
+      jaspDescriptives
+      forecast
+    ];
+    jaspVisualModeling = [
+      flexplot
+      jaspBase
+      jaspGraphs
+      jaspDescriptives
+    ];
   };
+in
+assert (
+  lib.sort lib.lessThan (lib.attrNames jaspModules)
+  == lib.sort lib.lessThan (lib.attrNames moduleInfo)
+);
+{
+  inherit customRPackages jaspModules;
 }
diff --git a/pkgs/by-name/ja/jasp-desktop/package.nix b/pkgs/by-name/ja/jasp-desktop/package.nix
index 86cb7b932e15..f18c7a84fafa 100644
--- a/pkgs/by-name/ja/jasp-desktop/package.nix
+++ b/pkgs/by-name/ja/jasp-desktop/package.nix
@@ -16,6 +16,7 @@
   freexl,
   libarchive,
   librdata,
+  libsodium,
   qt6,
   R,
   readstat,
@@ -24,17 +25,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasp-desktop";
-  version = "0.96.0";
+  version = "0.97.0";
   src = fetchFromGitHub {
     owner = "jasp-stats";
     repo = "jasp-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-5yvnlhPHssWfO9xxgBRULAMe6e5EyAWr8JVY0BQxKog=";
+    hash = "sha256-e2ZtjxQvoeQ1e+0JbGWO2mQsFhux+vybpNJm5+EgaQw=";
   };
 
   patches = [
-    ./boost.patch # link boost dynamically, don't try to find removed system stub library
+    ./boost.patch # link boost dynamically
     ./disable-module-install-logic.patch # don't try to install modules via cmake
     ./disable-renv-logic.patch
     ./dont-check-for-module-deps.patch # dont't check for dependencies required for building modules
@@ -61,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     freexl
     libarchive
     librdata
+    libsodium
     readstat
 
     qt6.qtbase
@@ -87,12 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit
       (import ./modules.nix {
-        inherit fetchFromGitHub rPackages;
+        inherit lib fetchFromGitHub rPackages;
         jasp-src = finalAttrs.src;
         jasp-version = finalAttrs.version;
       })
-      jaspBase
-      modules
+      customRPackages
+      jaspModules
       ;
 
     # Merges ${R}/lib/R with all used R packages (even propagated ones)
@@ -101,16 +103,16 @@ stdenv.mkDerivation (finalAttrs: {
       paths = [
         "${R}/lib/R"
         rPackages.RInside
-        finalAttrs.passthru.jaspBase # Should already be propagated from modules, but include it again, just in case
+        finalAttrs.passthru.customRPackages.jaspBase # Should already be propagated from modules, but include it again, just in case
       ]
-      ++ lib.attrValues finalAttrs.passthru.modules;
+      ++ lib.attrValues finalAttrs.passthru.jaspModules;
     };
 
     moduleLibs = linkFarm "jasp-desktop-${finalAttrs.version}-module-libs" (
       lib.mapAttrsToList (name: drv: {
         name = name;
         path = "${drv}/library";
-      }) finalAttrs.passthru.modules
+      }) finalAttrs.passthru.jaspModules
     );
 
     moduleManifests = linkFarm "jasp-desktop-${finalAttrs.version}-module-manifests" (
@@ -120,8 +122,10 @@ stdenv.mkDerivation (finalAttrs: {
           name = name;
           version = drv.version;
         };
-      }) finalAttrs.passthru.modules
+      }) finalAttrs.passthru.jaspModules
     );
+
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/ja/jasp-desktop/update.sh b/pkgs/by-name/ja/jasp-desktop/update.sh
new file mode 100755
index 000000000000..2b879d8f7bef
--- /dev/null
+++ b/pkgs/by-name/ja/jasp-desktop/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+#shellcheck shell=bash
+set -euo pipefail
+
+pkg_dir="$(dirname "$0")"
+
+nix-update jasp-desktop
+"$pkg_dir/generate-module-info.sh"
