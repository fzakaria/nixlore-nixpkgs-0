From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jasp-desktop: fix module deps
Date: Sun, 25 Oct 2026 11:45:55 +0000
Message-ID: <578764.patch.4a1d1bdee62f@nixpkgs.nixlore.dev>
In-Reply-To: <578764@nixpkgs.nixlore.dev>
References: <578764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578764/commits/4a1d1bdee62f1db27fda4a3db8cc8ee13ff042d3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/modules.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ja/jasp-desktop/modules.nix b/pkgs/by-name/ja/jasp-desktop/modules.nix
index 1c422552d98f..c16594edcb20 100644
--- a/pkgs/by-name/ja/jasp-desktop/modules.nix
+++ b/pkgs/by-name/ja/jasp-desktop/modules.nix
@@ -332,7 +332,8 @@ let
       jaspBase
       jaspGraphs
       jaspDescriptives
-      jaspMetaAnalysis
+      metafor
+      metaBMA
     ];
     jaspDescriptives = [
       ggplot2
@@ -373,6 +374,7 @@ let
       jaspGraphs
       metaBMA
       TOSTER
+      knitr
       jaspTTests
     ];
     jaspEsci = [
@@ -411,7 +413,6 @@ let
       plyr
       stringr
       vcd
-      vcdExtra
     ];
     jaspJags = [
       coda
@@ -456,6 +457,7 @@ let
       igraph
       HDInterval
       metafor
+      psych
     ];
     jaspMachineLearning = [
       kknn
@@ -541,9 +543,10 @@ let
     ];
     jaspNetwork = [
       bootnet
-      easybgm
       corpcor
       dplyr
+      bgms
+      easybgm
       foreach
       ggplot2
       gtools
@@ -619,7 +622,7 @@ let
       jaspBase
       jaspDescriptives
       jaspGraphs
-      mle_tools
+      lubridate
       psych
       qcc
       rsm
@@ -720,10 +723,12 @@ let
     ];
     jaspSurvival = [
       survival
+      ggplot2
       ggsurvfit
       flexsurv
       jaspBase
       jaspGraphs
+      scales
     ];
     jaspTTests = [
       BayesFactor
@@ -735,17 +740,12 @@ let
       plotrix
       plyr
     ];
-    jaspTestModule = [
-      jaspBase
-      jaspGraphs
-      svglite
-      stringi
-    ];
     jaspTimeSeries = [
       jaspBase
       jaspGraphs
       jaspDescriptives
       forecast
+      lubridate
     ];
     jaspVisualModeling = [
       flexplot
@@ -756,8 +756,7 @@ let
   };
 in
 assert (
-  lib.sort lib.lessThan (lib.attrNames jaspModules)
-  == lib.sort lib.lessThan (lib.attrNames moduleInfo)
+  lib.sort lib.lessThan (lib.attrNames moduleDeps) == lib.sort lib.lessThan (lib.attrNames moduleInfo)
 );
 {
   inherit customRPackages jaspModules;
