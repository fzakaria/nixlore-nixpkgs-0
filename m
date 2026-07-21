From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: fix more builds
Date: Tue, 21 Jul 2026 11:02:16 +0000
Message-ID: <544148.patch.b440cb409baa@nixpkgs.nixlore.dev>
In-Reply-To: <544148@nixpkgs.nixlore.dev>
References: <544148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544148/commits/b440cb409baa0f21f0141ccfe440cac7598f4ae7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 58 ++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7c093f2200c..5043b8dbc243 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -516,11 +516,19 @@ let
       pkg-config
       libxml2 # for xml2-config
     ];
+    a5R = with pkgs; [
+      cargo
+      rustc
+    ];
     abn = with pkgs; [
       gsl # for gsl-config
       jags
     ];
     adimpro = [ pkgs.imagemagick ];
+    ahocorasick = with pkgs; [
+      cargo
+      rustc
+    ];
     alcyon = with pkgs; [
       cmake
       which
@@ -628,6 +636,10 @@ let
       cargo
       rustc
     ];
+    eulerr = with pkgs; [
+      cargo
+      rustc
+    ];
     exactextractr = [ pkgs.geos ]; # for geos-config
     excursions = [ pkgs.gsl ]; # for gsl-config
     fRLR = [ pkgs.gsl ]; # for gsl-config
@@ -653,6 +665,10 @@ let
     flan = [ pkgs.gsl ]; # for gsl-config
     flint = [ pkgs.pkg-config ];
     flowPeaks = [ pkgs.gsl ]; # for gsl-config
+    fozziejoin = with pkgs; [
+      cargo
+      rustc
+    ];
     frailtyMMpen = [ pkgs.gsl ]; # for gsl-config
     fraq = [ pkgs.pkg-config ];
     fru = with pkgs; [
@@ -684,6 +700,10 @@ let
     gridmicrotex = [ pkgs.pkg-config ];
     gsl = [ pkgs.gsl ]; # for gsl-config
     gslnls = [ pkgs.gsl ]; # for gsl-config
+    gtfsrealtime = with pkgs; [
+      cargo
+      rustc
+    ];
     h3o = with pkgs; [
       cargo
       rustc
@@ -718,10 +738,15 @@ let
       cmake
       pkg-config
     ];
+    libimath = [ pkgs.cmake ];
     libipldr = with pkgs; [
       cargo
       rustc
     ];
+    llmjson = with pkgs; [
+      cargo
+      rustc
+    ];
     lnmixsurv = [ pkgs.gsl ]; # for gsl-config
     lpsymphony = with pkgs; [
       pkg-config
@@ -758,6 +783,10 @@ let
       cargo
       rustc
     ];
+    osmnxr = with pkgs; [
+      cargo
+      rustc
+    ];
     otelsdk = with pkgs; [
       cmake
       which
@@ -770,6 +799,10 @@ let
     pbdPROF = [ pkgs.mpi ];
     pbdZMQ = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.which ];
     pcaL1 = [ pkgs.pkg-config ];
+    pdfsigner = with pkgs; [
+      cargo
+      rustc
+    ];
     pdftools = [ pkgs.pkg-config ];
     pexm = [ pkgs.jags ];
     phytools = [ pkgs.which ];
@@ -803,12 +836,14 @@ let
     rgdal = [ pkgs.gdal ]; # for gdal-config
     rgeos = [ pkgs.geos ]; # for geos-config
     ridge = [ pkgs.gsl ]; # for gsl-config
+    rip_opencv = [ pkgs.pkg-config ];
     rjags = [ pkgs.pkg-config ];
     rlas = with pkgs; [
       pkg-config
       gdal # for gdal-config
       geos # for geos-config
     ];
+    rlibkriging = [ pkgs.cmake ];
     rmatio = [ pkgs.pkg-config ];
     rnetcarto = [ pkgs.gsl ]; # for gsl-config
     roxigraph = with pkgs; [
@@ -848,6 +883,10 @@ let
       rustc
     ];
     sbrl = [ pkgs.gsl ]; # for gsl-config
+    sceua = with pkgs; [
+      cargo
+      rustc
+    ];
     scip = with pkgs; [
       cmake
       which
@@ -866,6 +905,10 @@ let
       rustc
       which
     ];
+    smoothbp = with pkgs; [
+      cargo
+      rustc
+    ];
     socratadata = with pkgs; [
       cargo
       rustc
@@ -873,6 +916,10 @@ let
     sodium = [ pkgs.pkg-config ];
     spate = [ pkgs.pkg-config ];
     sphereTessellation = [ pkgs.pkg-config ];
+    spopt = with pkgs; [
+      cargo
+      rustc
+    ];
     stpphawkes = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     string2path = [ pkgs.cargo ];
     stringfish = [ pkgs.pkg-config ];
@@ -913,6 +960,10 @@ let
       cargo
       rustc
     ];
+    uuidx = with pkgs; [
+      cargo
+      rustc
+    ];
     vapour = with pkgs; [
       pkg-config
       gdal # for gdal-config
@@ -1529,6 +1580,7 @@ let
       bzip2
     ];
     ridge = [ pkgs.gsl ];
+    rip_opencv = [ pkgs.opencv ];
     rjags = [ pkgs.jags ];
     rlas = with pkgs; [
       proj
@@ -2698,6 +2750,12 @@ let
       patches = [ ./patches/rhdf5filters.patch ];
     });
 
+    rlibkriging = old.rlibkriging.overrideAttrs (attrs: {
+      preConfigure = ''
+        patchShebangs tools/ src/libK/tools/
+      '';
+    });
+
     rmarkdown = old.rmarkdown.overrideAttrs (_: {
       preConfigure = ''
         substituteInPlace R/pandoc.R \
