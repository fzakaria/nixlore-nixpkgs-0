From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] rPackages.mwaved: fix dependencies
Date: Thu, 09 Jul 2026 14:50:15 +0000
Message-ID: <540016.patch.fcf907e896e1@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/fcf907e896e113891a5c967b37c31c83ca595406
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 78dcacb43427..6ea2c5f43134 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -661,7 +661,7 @@ let
     ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     mvabund = [ pkgs.gsl ];
     mcrPioda = [ pkgs.gsl ];
-    mwaved = [ pkgs.fftw.dev ];
+    mwaved = [ pkgs.pkg-config ];
     mzR = with pkgs; [
       zlib
       netcdf
@@ -1258,7 +1258,7 @@ let
     image_textlinedetector = [ pkgs.opencv ];
     lwgeom = [ pkgs.proj ];
     magick = [ pkgs.imagemagick ];
-    mwaved = [ pkgs.pkg-config ];
+    mwaved = [ pkgs.fftw ];
     nloptr = [ pkgs.nlopt ];
     odbc = [ pkgs.unixodbc ];
     otelsdk = with pkgs; [
