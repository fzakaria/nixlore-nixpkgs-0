From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/42] rPackages.vapour: fix dependencies
Date: Thu, 09 Jul 2026 14:50:06 +0000
Message-ID: <540016.patch.f49fb9ed457e@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/f49fb9ed457e59c8f525b454a174c5aedbb6c523
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index b527cd17c02b..28d5d5aa889d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1069,7 +1069,10 @@ let
     ];
     symbolicQspray = [ pkgs.pkg-config ];
     sphereTessellation = [ pkgs.pkg-config ];
-    vapour = [ pkgs.pkg-config ];
+    vapour = with pkgs; [
+      pkg-config
+      gdal # for gdal-config
+    ];
     xdvir = [ pkgs.freetype.dev ];
   };
 
@@ -1624,10 +1627,7 @@ let
       gmp.dev
       mpfr.dev
     ];
-    vapour = with pkgs; [
-      proj.dev
-      gdal
-    ];
+    vapour = [ pkgs.proj ];
     MedianaDesigner = [ pkgs.zlib.dev ];
     ChemmineOB = with pkgs; [
       eigen
@@ -2167,12 +2167,6 @@ let
       postPatch = "patchShebangs configure";
     });
 
-    vapour = old.vapour.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
-      ];
-    });
-
     rzmq = old.rzmq.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
     });
