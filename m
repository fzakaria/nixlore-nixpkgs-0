From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python313Packages.geoarrow-{c,pandas,pyarrow}: add myself in maintainers
Date: Sun, 21 Jul 2024 04:47:11 +0000
Message-ID: <328819.patch.c15712b1a76e@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/c15712b1a76e820522e67c1af85d1f67fb4d548d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theses packages were orginally defined in this pr, so it makes sense for
me to also maintain them
---
 .../python-modules/geoarrow-c/default.nix            | 12 ++++++++----
 .../python-modules/geoarrow-pandas/default.nix       |  7 ++++---
 .../python-modules/geoarrow-pyarrow/default.nix      |  7 ++++---
 3 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-c/default.nix b/pkgs/development/python-modules/geoarrow-c/default.nix
index d7b0eb34909b..8f1b01ccd285 100644
--- a/pkgs/development/python-modules/geoarrow-c/default.nix
+++ b/pkgs/development/python-modules/geoarrow-c/default.nix
@@ -40,14 +40,18 @@ buildPythonPackage rec {
     numpy
   ];
 
-  pythonImportsCheck = [ "geoarrow.c" ];
+  pythonImportsCheck = [
+    "geoarrow.c"
+    "geoarrow.c.lib"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Experimental C and C++ implementation of the GeoArrow specification";
     homepage = "https://github.com/geoarrow/geoarrow-c";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       cpcloud
+      sigmanificient
     ];
   };
 }
diff --git a/pkgs/development/python-modules/geoarrow-pandas/default.nix b/pkgs/development/python-modules/geoarrow-pandas/default.nix
index 5a68d34cc8dd..607d01fab433 100644
--- a/pkgs/development/python-modules/geoarrow-pandas/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pandas/default.nix
@@ -41,12 +41,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "geoarrow.pandas" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python implementation of the GeoArrow specification";
     homepage = "https://github.com/geoarrow/geoarrow-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       cpcloud
+      sigmanificient
     ];
   };
 }
diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
index c06a2f649057..0f2e6cbe95cf 100644
--- a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
@@ -66,12 +66,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "geoarrow.pyarrow" ];
 
-  meta = with lib; {
+  meta = {
     description = "PyArrow implementation of geospatial data types";
     homepage = "https://github.com/geoarrow/geoarrow-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       cpcloud
+      sigmanificient
     ];
   };
 }
