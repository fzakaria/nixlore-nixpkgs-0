From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/42] rPackages.lwgeom: fix dependencies
Date: Thu, 09 Jul 2026 14:50:00 +0000
Message-ID: <540016.patch.329e46164c11@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/329e46164c112ed6b11082e7c6657f15374574f8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5116e6da2468..ade82f8e634b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -642,9 +642,8 @@ let
       gettext
     ];
     lwgeom = with pkgs; [
-      proj
-      geos
-      gdal
+      pkg-config
+      geos # for geos-config
     ];
     otelsdk = with pkgs; [
       cmake
@@ -1258,11 +1257,7 @@ let
       pkg-config
       opencv
     ];
-    lwgeom = with pkgs; [
-      pkg-config
-      proj.dev
-      sqlite.dev
-    ];
+    lwgeom = [ pkgs.proj ];
     magick = [ pkgs.pkg-config ];
     mwaved = [ pkgs.pkg-config ];
     nloptr = [ pkgs.nlopt ];
@@ -2174,12 +2169,6 @@ let
       '';
     });
 
-    lwgeom = old.lwgeom.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
-      ];
-    });
-
     sf = old.sf.overrideAttrs (attrs: {
       configureFlags = [
         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
