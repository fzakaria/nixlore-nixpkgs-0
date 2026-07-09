From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/42] rPackages.Cairo: fix dependencies
Date: Thu, 09 Jul 2026 14:49:35 +0000
Message-ID: <540016.patch.845cc6eb7392@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/845cc6eb73924abc6ea0c998f24b6b28c10eb674
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5dc056588198..43f786061003 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -484,13 +484,7 @@ let
       rustc
     ];
     cairoDevice = [ pkgs.gtk2.dev ];
-    Cairo = with pkgs; [
-      libtiff
-      libjpeg
-      cairo.dev
-      libxt.dev
-      fontconfig.lib
-    ];
+    Cairo = [ pkgs.pkg-config ];
     Cardinal = [ pkgs.which ];
     chebpol = [ pkgs.fftw.dev ];
     ChemmineOB = [ pkgs.pkg-config ];
@@ -1329,7 +1323,7 @@ let
     sysfonts = [ pkgs.pkg-config ];
     systemfonts = [ pkgs.pkg-config ];
     tesseract = [ pkgs.pkg-config ];
-    Cairo = [ pkgs.pkg-config ];
+    Cairo = [ pkgs.cairo ];
     CLVTools = [ pkgs.gsl ];
     excursions = [ pkgs.gsl ];
     OpenCL = with pkgs; [
@@ -2236,12 +2230,6 @@ let
       preConfigure = "patchShebangs configure";
     });
 
-    Cairo = old.Cairo.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        NIX_LDFLAGS = "-lfontconfig";
-      };
-    });
-
     curl = old.curl.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
     });
