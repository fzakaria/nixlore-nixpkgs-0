From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.rio-tiler: 9.4.7 -> 9.4.12
Date: Sun, 18 Oct 2026 20:20:39 +0000
Message-ID: <575738.patch.8064afa30c02@nixpkgs.nixlore.dev>
In-Reply-To: <575738@nixpkgs.nixlore.dev>
References: <575738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575738/commits/8064afa30c0286936b364c6ffba771500a90df19
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rio-tiler/default.nix           | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index 3b80ed78f1ed..2308f23e1b96 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -12,6 +12,7 @@
   h5netcdf,
   hatchling,
   httpx2,
+  isochron,
   morecantile,
   numexpr,
   numpy,
@@ -22,19 +23,20 @@
   rasterio,
   rioxarray,
   typing-extensions,
+  xarray,
   zarr,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "rio-tiler";
-  version = "9.4.7";
+  version = "9.4.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cogeotiff";
     repo = "rio-tiler";
     tag = finalAttrs.version;
-    hash = "sha256-Me5RMVB5ZHokrT5tNROZmXhN16f30f+Y0vPvpj5H4zM=";
+    hash = "sha256-mrTFhZ/1I50Coh3ziOXolwhTm0mEd/7CSdheOxvPqbs=";
   };
 
   build-system = [ hatchling ];
@@ -55,11 +57,17 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     s3 = [ boto3 ];
-    xarray = [ rioxarray ];
+    xarray = [ xarray rioxarray ];
     zarr = [
+      isochron
       obstore
       zarr
     ];
+    geoarray = [
+      isochron
+      rioxarray
+      xarray
+    ];
     geotiff = [
       async-geotiff
       obstore
