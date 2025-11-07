From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis-ltr: 3.40.11 -> 3.40.12
Date: Fri, 07 Nov 2025 22:55:07 +0000
Message-ID: <459606.patch.685d1e79f7e2@nixpkgs.nixlore.dev>
In-Reply-To: <459606@nixpkgs.nixlore.dev>
References: <459606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459606/commits/685d1e79f7e2c79c140a4ca6443b7c792bb65b5c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index 0e7ebfe59e9a..5586d18fa4b7 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -22,7 +22,6 @@
   gsl,
   hdf5,
   libpq,
-  libspatialindex,
   libspatialite,
   libzip,
   netcdf,
@@ -82,14 +81,14 @@ let
   ];
 in
 mkDerivation rec {
-  version = "3.40.11";
+  version = "3.40.12";
   pname = "qgis-ltr-unwrapped";
 
   src = fetchFromGitHub {
     owner = "qgis";
     repo = "QGIS";
     rev = "final-${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-HjdOLG/x8qXTDlMKW6+jBuwi+36rBkBFM1OCe3BcjWY=";
+    hash = "sha256-QsAiE3HC71lGsdUKW9QZ5gCLCRsOCCM2IR3MKJlJ0vk=";
   };
 
   passthru = {
@@ -116,7 +115,6 @@ mkDerivation rec {
     gsl
     hdf5
     libpq
-    libspatialindex
     libspatialite
     libzip
     netcdf
@@ -163,6 +161,9 @@ mkDerivation rec {
     # Remove for QGIS 3.42
     "-DCMAKE_POLICY_DEFAULT_CMP0175=OLD"
     "-DCMAKE_POLICY_DEFAULT_CMP0177=OLD"
+
+    # See https://github.com/libspatialindex/libspatialindex/issues/276
+    "-DWITH_INTERNAL_SPATIALINDEX=True"
   ]
   ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
   ++ lib.optional withServer [
