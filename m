From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] haskell.compiler.ghcHEAD: 10.1.20260514 -> 10.1.20260810
Date: Sun, 17 May 2026 14:03:01 +0000
Message-ID: <521260.patch.b519de25a301@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/b519de25a301255aa5bc27bff7a24ed59847ddc0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix                   | 6 +++---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +----
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 5cbf0f1f2d55..628dc4f4c117 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "10.1.20260513";
-  rev = "38b76b2f1d918f10d2f9d3e57bd0459dfe671d4f";
-  sha256 = "sha256-b0AZsWVmGi6EaWEtPWPOQAxvTlxG2aBwegw5l5HBPDo=";
+  version = "10.1.20260810";
+  rev = "556db2f32f59ec2d3b1c225d24d677c60a695e3f";
+  sha256 = "sha256-lB4udTc9hQZEnldmvpllDkCtUVte65/ZMhZd7rf5xOY=";
 }
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cfcc8837f858..4d5a6c69a317 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -95,10 +95,7 @@ with haskellLib;
             lib.versionAtLeast self.ghc.version "9.12.4.20260606" # 9.12.5-rc1
             && lib.versionOlder self.ghc.version "9.14"
           )
-          || (
-            lib.versionAtLeast self.ghc.version "9.14.1.20260728" # 9.14.1-rc1
-            && lib.versionOlder self.ghc.version "9.15"
-          );
+          || lib.versionAtLeast self.ghc.version "9.14.1.20260728"; # 9.14.1-rc1
 
         # !!! Use cself/csuper inside for the actual overrides
         cabalInstallOverlay =
