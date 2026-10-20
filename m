From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] rPackages.{GeneralizedUmatrixGPU,ICESat2VegR,neuroim2}: fix build
Date: Tue, 20 Oct 2026 12:02:56 +0000
Message-ID: <576371.patch.6f73e10bbb30@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/6f73e10bbb307d8e01b8c2ee6e517e5793d17daa
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 62735436ac30..27db9bd84141 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -488,6 +488,10 @@ let
     DirichletMultinomial = [ pkgs.gsl ]; # for gsl-config
     GLAD = [ pkgs.gsl ]; # for gsl-config
     GPBayes = [ pkgs.gsl ]; # for gsl-config
+    ICESat2VegR = with pkgs; [
+      gdal # for gdal-config
+      pkg-config
+    ];
     JMcmprsk = [ pkgs.gsl ]; # for gsl-config
     KSgeneral = with pkgs; [ pkg-config ];
     LCMCR = [ pkgs.gsl ]; # for gsl-config
@@ -1195,6 +1199,10 @@ let
       bzip2
     ];
     GRAB = [ pkgs.zlib ];
+    GeneralizedUmatrixGPU = with pkgs; [
+      ocl-icd
+      opencl-headers
+    ];
     GeneralizedWendland = [ pkgs.gsl ];
     GeoFIS = with pkgs; [
       mpfr
@@ -1206,6 +1214,10 @@ let
     HiCParser = [ pkgs.zlib ];
     HiCseg = [ pkgs.gsl ];
     HiSpaR = [ pkgs.armadillo ];
+    ICESat2VegR = with pkgs; [
+      gdal
+      proj
+    ];
     KFKSDS = [ pkgs.gsl ];
     KSgeneral = [ pkgs.fftw ];
     LOMAR = [ pkgs.gmp ];
@@ -1647,6 +1659,7 @@ let
     ncdfFlow = [ pkgs.zlib ];
     ndjson = [ pkgs.zlib ];
     neojags = [ pkgs.jags ];
+    neuroim2 = [ pkgs.zlib ];
     nloptr = [ pkgs.nlopt ];
     npRmpi = [ pkgs.mpi ];
     odbc = [ pkgs.unixodbc ];
