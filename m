From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/42] rPackages.tesseract: fix dependencies
Date: Thu, 09 Jul 2026 14:49:38 +0000
Message-ID: <540016.patch.de4c9502014e@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/de4c9502014e2bb38b6da5389ca19ca6b2bdda2a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 096e9dc21bae..fe157e64f922 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -971,10 +971,7 @@ let
     rlas = [ pkgs.pkg-config ];
     TAQMNGR = [ pkgs.zlib.dev ];
     TDA = [ pkgs.gmp ];
-    tesseract = with pkgs; [
-      tesseract
-      leptonica
-    ];
+    tesseract = [ pkgs.pkg-config ];
     tiff = [ pkgs.libtiff.dev ];
     tkrplot = with pkgs; [
       libx11
@@ -1322,7 +1319,10 @@ let
     SynExtend = [ pkgs.zlib.dev ];
     sysfonts = [ pkgs.pkg-config ];
     systemfonts = [ pkgs.pkg-config ];
-    tesseract = [ pkgs.pkg-config ];
+    tesseract = with pkgs; [
+      tesseract
+      leptonica
+    ];
     Cairo = [ pkgs.cairo ];
     CLVTools = [ pkgs.gsl ];
     excursions = [ pkgs.gsl ];
