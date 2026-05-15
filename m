From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jasp-desktop: 0.97.0 -> 0.97.1
Date: Fri, 15 May 2026 17:14:20 +0000
Message-ID: <520562.patch.ab4375f3082c@nixpkgs.nixlore.dev>
In-Reply-To: <520562@nixpkgs.nixlore.dev>
References: <520562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520562/commits/ab4375f3082c898b689ee8c4d4e36a6b14d085d6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/module-info.json | 18 +++++-----
 pkgs/by-name/ja/jasp-desktop/modules.nix      | 34 +++++++++++++++++++
 pkgs/by-name/ja/jasp-desktop/package.nix      |  4 +--
 3 files changed, 45 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ja/jasp-desktop/module-info.json b/pkgs/by-name/ja/jasp-desktop/module-info.json
index 800364aee9ed..345fe5ed49f0 100644
--- a/pkgs/by-name/ja/jasp-desktop/module-info.json
+++ b/pkgs/by-name/ja/jasp-desktop/module-info.json
@@ -31,9 +31,9 @@
   },
   "jaspBfpack": {
     "pname": "jaspBfpack",
-    "version": "0.96.1-release.0",
-    "tag": "0.96.1-release.0_R-4-5-2_Release",
-    "hash": "sha256-YkJ5Hh8cmA70sLXE73U8LQ+LFfLN/kTJTptwgvnW2jA="
+    "version": "0.97.2-release.0",
+    "tag": "0.97.2-release.0_R-4-5-2_Release",
+    "hash": "sha256-jIlA4qaummkbx696UJkKTGRQQviUeuqYJX6V5AFuiTA="
   },
   "jaspBsts": {
     "pname": "jaspBsts",
@@ -61,9 +61,9 @@
   },
   "jaspDistributions": {
     "pname": "jaspDistributions",
-    "version": "0.95.5-release.12",
-    "tag": "0.95.5-release.12_R-4-5-2_Release",
-    "hash": "sha256-uZWCVCOFfNkLNjJJ82x4H5rKH1m7KE3UDX1p/7dn4uY="
+    "version": "0.96.5-release.0",
+    "tag": "0.96.5-release.0_R-4-5-2_Release",
+    "hash": "sha256-zwk2CuW2gUhtnOX8LdmMlxUKCk974BjvR3zYlZAT+W8="
   },
   "jaspEquivalenceTTests": {
     "pname": "jaspEquivalenceTTests",
@@ -127,9 +127,9 @@
   },
   "jaspNetwork": {
     "pname": "jaspNetwork",
-    "version": "0.95.5-release.12",
-    "tag": "0.95.5-release.12_R-4-5-2_Release",
-    "hash": "sha256-alF9pDjBqrJvqDaJIOf9F/SWu/wrmspSFY/chE8/U9k="
+    "version": "0.96.3-release.0",
+    "tag": "0.96.3-release.0_R-4-5-2_Release",
+    "hash": "sha256-Gh4GuvNKK17Lfwncx0TNTsHOjY4g85q/yhnvoCppAxQ="
   },
   "jaspPower": {
     "pname": "jaspPower",
diff --git a/pkgs/by-name/ja/jasp-desktop/modules.nix b/pkgs/by-name/ja/jasp-desktop/modules.nix
index db20bc6c9248..c301816dd9ec 100644
--- a/pkgs/by-name/ja/jasp-desktop/modules.nix
+++ b/pkgs/by-name/ja/jasp-desktop/modules.nix
@@ -168,6 +168,39 @@ let
           coda
         ];
       };
+
+      DistributionS7 = buildRPackage {
+        pname = "DistributionS7";
+        version = "0.1.1";
+
+        src = fetchFromGitHub {
+          owner = "Kucharssim";
+          repo = "DistributionS7";
+          rev = "8c5a709c120abc0f26697c6009769e4c2d889b9b";
+          hash = "sha256-9kxo38CpbEMRmeXbrngSZrQ8M9iL9SzV+WDYQitXDvU=";
+        };
+
+        postPatch = ''
+          rm -f .Rprofile
+        '';
+
+        propagatedBuildInputs = with customRPackages; [
+          S7
+          assertthat
+          rlang
+          goftest
+          nortest
+          ggplot2
+          ggrepel
+          jaspGraphs
+          patchwork
+          sn
+          gnorm
+          sgt
+          generics
+        ];
+
+      };
     };
 
   moduleInfo = lib.importJSON ./module-info.json;
@@ -315,6 +348,7 @@ let
       nortest
       sgt
       sn
+      DistributionS7
     ];
     jaspEquivalenceTTests = [
       BayesFactor
diff --git a/pkgs/by-name/ja/jasp-desktop/package.nix b/pkgs/by-name/ja/jasp-desktop/package.nix
index f18c7a84fafa..788de539ffd8 100644
--- a/pkgs/by-name/ja/jasp-desktop/package.nix
+++ b/pkgs/by-name/ja/jasp-desktop/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasp-desktop";
-  version = "0.97.0";
+  version = "0.97.1";
   src = fetchFromGitHub {
     owner = "jasp-stats";
     repo = "jasp-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-e2ZtjxQvoeQ1e+0JbGWO2mQsFhux+vybpNJm5+EgaQw=";
+    hash = "sha256-4K6ReOJJF8Pt/RdNSp2ZVH/d64ZMCFlX1RIXDAWWWBE=";
   };
 
   patches = [
