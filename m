From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.geoarrow-pyarrow: 0.1.2 -> 0.2.0
Date: Mon, 29 Sep 2025 14:09:09 +0000
Message-ID: <447186.patch.fdfc7a33cff0@nixpkgs.nixlore.dev>
In-Reply-To: <447186@nixpkgs.nixlore.dev>
References: <447186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447186/commits/fdfc7a33cff0883922a9fc32ad959268a32f3b89
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geoarrow-pyarrow/default.nix          | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
index 371c6b2614e1..87ac659eeacb 100644
--- a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
@@ -9,6 +9,7 @@
   pyarrow-hotfix,
   numpy,
   pandas,
+  geoarrow-types,
   geopandas,
   pyogrio,
   pyproj,
@@ -16,7 +17,7 @@
 }:
 buildPythonPackage rec {
   pname = "geoarrow-pyarrow";
-  version = "0.1.2";
+  version = "0.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +26,7 @@ buildPythonPackage rec {
     repo = "geoarrow-python";
     owner = "geoarrow";
     tag = "geoarrow-pyarrow-${version}";
-    hash = "sha256-Ni+GKTRhRDRHip1us3OZPuUhHQCNU7Nap865T/+CU8Y=";
+    hash = "sha256-tgeWrVpGIyRqRGk1y9OdS/eYMJjt80sXHt6VCx8RWys=";
   };
 
   sourceRoot = "${src.name}/geoarrow-pyarrow";
@@ -57,6 +58,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+  ];
+
+  checkInputs = [
+    geoarrow-types
     numpy
     pandas
     geopandas
