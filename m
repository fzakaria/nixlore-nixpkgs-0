From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: eval and build
Date: Tue, 26 Aug 2025 17:21:15 +0000
Message-ID: <437199.patch.159f95b8bdeb@nixpkgs.nixlore.dev>
In-Reply-To: <437199@nixpkgs.nixlore.dev>
References: <437199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437199/commits/159f95b8bdebf87e5acc57dea63e664f3e628542
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 2 +-
 pkgs/top-level/packages-config.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a6dc406c57f..5d83053bac73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9563,7 +9563,7 @@ with pkgs;
 
   rstudioServerWrapper = rstudioWrapper.override { rstudio = rstudio-server; };
 
-  rPackages = dontRecurseIntoAttrs (
+  rPackages = recurseIntoAttrs (
     callPackage ../development/r-modules {
       overrides = (config.rPackageOverrides or (_: { })) pkgs;
     }
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index ccff7dba3fd0..5a7c14e3d4d6 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -11,7 +11,6 @@
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
       inherit (super)
-        rPackages
         sourceHanPackages
         ;
 
