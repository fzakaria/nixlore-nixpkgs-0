From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.mathcomp-analysis: 1.18.0 -> 1.19.0
Date: Tue, 03 Nov 2026 10:11:29 +0000
Message-ID: <582625.patch.798f89b3d954@nixpkgs.nixlore.dev>
In-Reply-To: <582625@nixpkgs.nixlore.dev>
References: <582625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582625/commits/798f89b3d954a93910d4d1d87ddf953a53ab3647
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-analysis/default.nix | 6 ++++--
 pkgs/development/rocq-modules/mathcomp-infotheo/default.nix | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
index f831aaddec80..27aec72a965c 100644
--- a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
@@ -16,8 +16,9 @@ let
   repo = "analysis";
   owner = "math-comp";
 
-  release."1.18.0".sha256 = "sha256-286G/C2n6ZQC4Xn/R7UfMW7scTADYh42Bo36416PUsw=";
-  release."1.16.0".sha256 = "sha256-L0dCbxEqxI8rFv6OOEoIT/U3GKX37ageU9yw2H6hrWY=";
+  release."1.19.0".hash = "sha256-QNTvMYmjuBb4P4uTYE2ihJJgPGAcdaH/n3YVjYUhglg=";
+  release."1.18.0".hash = "sha256-286G/C2n6ZQC4Xn/R7UfMW7scTADYh42Bo36416PUsw=";
+  release."1.16.0".hash = "sha256-L0dCbxEqxI8rFv6OOEoIT/U3GKX37ageU9yw2H6hrWY=";
   release."1.14.0".hash = "sha256-FFcfxnF1wtz2e9Rdqu4Wd0rtLW0DYoXswCTji//RSCQ=";
   release."1.13.0".hash = "sha256-nn2gl6cAO93QEdMvLGlB9WAPddQiOdeRtk1pLO+gxII=";
   release."1.12.0".hash = "sha256-PF10NlZ+aqP3PX7+UsZwgJT9PEaDwzvrS/ZGzjP64Wo=";
@@ -62,6 +63,7 @@ let
     lib.switch
       [ rocq-core.rocq-version mathcomp.version ]
       [
+        (case (range "9.0" "9.3") (range "2.6.0" "2.6.0") "1.19.0")
         (case (range "9.0" "9.3") (range "2.6.0" "2.6.0") "1.18.0")
         (case (range "9.0" "9.3") (range "2.4.0" "2.6.0") "1.16.0")
         (case (range "8.20" "9.1") (range "2.4.0" "2.5.0") "1.14.0")
diff --git a/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix b/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix
index 0974cd12f8e5..3c2b7921b694 100644
--- a/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix
@@ -33,6 +33,7 @@
     lib.switch
       [ coq.coq-version mathcomp-analysis.version ]
       [
+        (case (range "9.1" "9.3") (isGe "1.19") "0.9.9")
         (case (range "9.1" "9.2") (isGe "1.18") "0.9.8")
         (case (range "9.0" "9.1") (isGe "1.12") "0.9.7")
         (case (range "8.20" "9.1") (isGe "1.12") "0.9.6")
@@ -49,6 +50,7 @@
         (case (range "8.15" "8.16") (range "0.5.4" "0.6.5") "0.5.1")
       ]
       null;
+  release."0.9.9".hash = "sha256-QyyDxzcLBZGaruXrdRJ/jk3Vio7BYJr9B5TsAIOgZ5M=";
   release."0.9.8".hash = "sha256-yo+r8RC02a8r3nDpFe5mO+q1qTrdHXKPMDxyFCf+A1k=";
   release."0.9.7".hash = "sha256-cmkBh2vw02R/UivGqaEpg89LMGR/i5Q14IEZDhjFA+Y=";
   release."0.9.6".hash = "sha256-7gwtqTzMMEhUDz2XdxamAqjSdST0HrbWJHQ/YTDRR5E=";
