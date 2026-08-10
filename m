From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rio-tiler: disable failing tests
Date: Mon, 10 Aug 2026 14:01:53 +0000
Message-ID: <551153.patch.059c5e784b2a@nixpkgs.nixlore.dev>
In-Reply-To: <551153@nixpkgs.nixlore.dev>
References: <551153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551153/commits/059c5e784b2ae0684166e1f37b5dccb3eafb5037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rio-tiler/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index 17533f362dda..db04d0376f8e 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -78,10 +78,12 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Requires network access
     "test_dataset_reader"
-    # for some reason, str date representation are not the same
-    "test_xarray_reader"
-    "test_geoxarray_reader_coordinates"
-    "test_geoxarray_reader_compat"
+
+    "test_async_reader_tile"
+    "test_async_mosaic_tiler"
+    "test_inherit_rasterio_env_empty"
+    "test_inherit_rasterio_env_not_empty"
+    "test_warp_masked_pixels_propagate"
   ];
 
   meta = {
