From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] rPackages.{IntegMultiReg,Rhpc,WebGestaltR}: fix build
Date: Tue, 20 Oct 2026 12:02:57 +0000
Message-ID: <576371.patch.fc0b9dce618c@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/fc0b9dce618c13c6f9425a761caa307c2cbe2e2b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 27db9bd84141..ebf84fd1c1a3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -492,6 +492,7 @@ let
       gdal # for gdal-config
       pkg-config
     ];
+    IntegMultiReg = [ pkgs.gsl ]; # for gsl-config
     JMcmprsk = [ pkgs.gsl ]; # for gsl-config
     KSgeneral = with pkgs; [ pkg-config ];
     LCMCR = [ pkgs.gsl ]; # for gsl-config
@@ -538,16 +539,7 @@ let
       pkgs.which
       pkgs.hostname
     ];
-    Rhpc = with pkgs; [
-      mpi
-      # deps for `R CMD config --ldflags`
-      bzip2
-      icu
-      libdeflate
-      xz
-      zlib
-      zstd
-    ];
+    Rhpc = [ pkgs.mpi ];
     Rigraphlib = [ pkgs.cmake ];
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
     RmecabKo = [ pkgs.mecab ]; # for mecab-config
@@ -573,6 +565,10 @@ let
     ];
     V8 = [ pkgs.pkg-config ];
     VBLPCM = [ pkgs.gsl ]; # for gsl-config
+    WebGestaltR = with pkgs; [
+      cargo
+      rustc
+    ];
     XBRL = [ pkgs.libxml2 ]; # for xml2-config
     XML = with pkgs; [
       pkg-config
@@ -1308,6 +1304,15 @@ let
       curl
       zlib
     ];
+    Rhpc = with pkgs; [
+      # deps for `R CMD config --ldflags`
+      bzip2
+      icu
+      libdeflate
+      xz
+      zlib
+      zstd
+    ];
     Rhtslib = with pkgs; [
       bzip2
       curl
