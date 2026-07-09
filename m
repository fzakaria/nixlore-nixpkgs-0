From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/42] rPackages.sf: fix dependencies
Date: Thu, 09 Jul 2026 14:50:04 +0000
Message-ID: <540016.patch.864e51092d68@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/864e51092d6841183d89974d9b439a2f73f1acc2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8a9902741a68..087a8a6be19f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -872,11 +872,9 @@ let
       bzip2
     ];
     sf = with pkgs; [
-      gdal
-      proj
-      geos
-      libtiff
-      curl
+      pkg-config
+      gdal # for gdal-config
+      geos # for geos-config
     ];
     fio = with pkgs; [
       cargo
@@ -1279,9 +1277,8 @@ let
     ];
     saeMSPE = [ pkgs.gsl.dev ];
     sf = with pkgs; [
-      pkg-config
-      sqlite.dev
-      proj.dev
+      proj
+      sqlite
     ];
     terra = with pkgs; [
       pkg-config
@@ -2168,12 +2165,6 @@ let
       '';
     });
 
-    sf = old.sf.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
-      ];
-    });
-
     terra = old.terra.overrideAttrs (attrs: {
       configureFlags = [
         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
