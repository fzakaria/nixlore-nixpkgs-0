From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] rPackages.{qio,rgph,rmoriebricklayer}: fix build
Date: Tue, 20 Oct 2026 12:02:50 +0000
Message-ID: <576371.patch.dfaad86ca836@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/dfaad86ca83696a17fbd8298cc70fb144e2e907c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d0d0a2604acb..bd4ff06a2fef 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -896,6 +896,7 @@ let
     resultant = [ pkgs.pkg-config ];
     rgdal = [ pkgs.gdal ]; # for gdal-config
     rgeos = [ pkgs.geos ]; # for geos-config
+    rgph = [ pkgs.jdk ]; # remove after https://github.com/tdaverse/rgph/issues/3 is addressed and a new version is released
     ridge = [ pkgs.gsl ]; # for gsl-config
     rip_opencv = [ pkgs.pkg-config ];
     rjags = [ pkgs.pkg-config ];
@@ -1611,6 +1612,7 @@ let
     protolite = [ pkgs.protobuf ];
     psbcGroup = [ pkgs.gsl ];
     qckitfastq = [ pkgs.zlib ];
+    qio = [ pkgs.zlib ];
     qpdf = with pkgs; [
       libjpeg
       zlib
@@ -1688,6 +1690,7 @@ let
       sqlite
     ];
     rmatio = [ pkgs.zlib ];
+    rmoriebricklayer = [ pkgs.curl ];
     rmumps = with pkgs; [ zlib ];
     rrd = [ pkgs.rrdtool ];
     rsbml = [ pkgs.libsbml ];
