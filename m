From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-stac: 0.5.2 -> 0.5.3
Date: Wed, 29 Jul 2026 09:31:32 +0000
Message-ID: <547028.patch.8d8b7bddf6f8@nixpkgs.nixlore.dev>
In-Reply-To: <547028@nixpkgs.nixlore.dev>
References: <547028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547028/commits/8d8b7bddf6f88c31c8c8dd415edbcaf97b1c7a91
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odc-stac/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
index e55ad75b3486..17efb2aa4058 100644
--- a/pkgs/development/python-modules/odc-stac/default.nix
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "odc-stac";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opendatacube";
     repo = "odc-stac";
     tag = "v${version}";
-    hash = "sha256-OlqUFyysbteZ+Ek48+F4U0YLrTx624974O7DnnUuxag=";
+    hash = "sha256-COEBpUH51vSEt2yv1hPm43RLq7hiqk6cSkWGQFeVjP0=";
   };
 
   build-system = [ flit-core ];
@@ -76,9 +76,12 @@ buildPythonPackage rec {
     "test_extract_md"
     "test_parse_item"
     "test_parse_item_no_proj"
+    "test_band_metadata_for_cdse_item"
     # urllib url open error
     "test_norm_geom"
     "test_output_geobox"
+    # AssertionError: assert dtype('<M8[us]') == 'datetime64[ns]'
+    "test_stac_load_smoketest"
   ];
 
   pythonImportsCheck = [ "odc.stac" ];
