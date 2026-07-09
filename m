From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/42] rPackages.showtext: fix dependencies
Date: Thu, 09 Jul 2026 14:49:51 +0000
Message-ID: <540016.patch.acd63db5084a@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/acd63db5084afeeeb08333f2e54f78d7bf3a3cf9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 99551977ccb1..f3b2af27ee25 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -936,12 +936,7 @@ let
     ];
     apcf = with pkgs; [ geos ];
     SemiCompRisks = [ pkgs.gsl ];
-    showtext = with pkgs; [
-      zlib
-      libpng
-      icu
-      freetype.dev
-    ];
+    showtext = [ pkgs.pkg-config ];
     simplexreg = [ pkgs.gsl ];
     spate = [ pkgs.pkg-config ];
     ssanv = [ pkgs.proj ];
@@ -1304,7 +1299,11 @@ let
       sqlite.dev
       proj.dev
     ];
-    showtext = [ pkgs.pkg-config ];
+    showtext = with pkgs; [
+      zlib
+      libpng
+      freetype
+    ];
     spate = [ pkgs.fftw ];
     stringi = [ pkgs.icu74 ];
     SynExtend = [ pkgs.zlib.dev ];
