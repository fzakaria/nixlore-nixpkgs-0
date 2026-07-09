From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/42] rPackages.terra: fix dependencies
Date: Thu, 09 Jul 2026 14:50:05 +0000
Message-ID: <540016.patch.180b00615552@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/180b00615552cd74239a032cb748a0cb14e8dba4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 087a8a6be19f..b527cd17c02b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -891,10 +891,9 @@ let
     strawr = with pkgs; [ curl.dev ];
     string2path = [ pkgs.cargo ];
     terra = with pkgs; [
-      gdal
-      proj
-      geos
-      netcdf
+      pkg-config
+      gdal # for gdal-config
+      geos # for geos-config
     ];
     tok = with pkgs; [
       cargo
@@ -1281,9 +1280,8 @@ let
       sqlite
     ];
     terra = with pkgs; [
-      pkg-config
-      sqlite.dev
-      proj.dev
+      proj
+      sqlite
     ];
     showtext = with pkgs; [
       zlib
@@ -2165,12 +2163,6 @@ let
       '';
     });
 
-    terra = old.terra.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
-      ];
-    });
-
     unsum = old.unsum.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
