From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.geoarrow-pyarrow: point to correct commit according to advertised version
Date: Wed, 25 Nov 2026 16:40:10 +0000
Message-ID: <593151.patch.df5b0a0a1ca6@nixpkgs.nixlore.dev>
In-Reply-To: <593151@nixpkgs.nixlore.dev>
References: <593151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593151/commits/df5b0a0a1ca61421d1b944dd7f6ed5d92136a944
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geoarrow-pyarrow/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
index 678f6640c5d5..468bc39447bc 100644
--- a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
@@ -29,8 +29,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     repo = "geoarrow-python";
     owner = "geoarrow";
-    tag = "geoarrow-types-${finalAttrs.version}";
-    hash = "sha256-ciElwh94ukFyFdOBuQWyOUVpn4jBM1RKfxiBCcM+nmE=";
+    tag = "geoarrow-pyarrow-${finalAttrs.version}";
+    hash = "sha256-b9nFl866x7PGPYihiYYJoIO8dJ+DgI7gxDbsaJTN6Lc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/geoarrow-pyarrow";
@@ -71,6 +71,9 @@ buildPythonPackage (finalAttrs: {
     "test_interleaved_multipolygon_with_offset"
     "test_readpyogrio_table_gpkg"
     "test_geometry_type_basic"
+
+    # seems to fail with newer pyarrow
+    "test_pyarrow"
   ];
 
   meta = {
