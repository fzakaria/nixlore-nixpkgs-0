From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nexusformat: 2.0.3 -> 2.1.0
Date: Wed, 11 Nov 2026 11:50:00 +0000
Message-ID: <586685.patch.52794d4e9745@nixpkgs.nixlore.dev>
In-Reply-To: <586685@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685/commits/52794d4e974540d71ecad358406df5bbc115b68d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/nexusformat/default.nix    | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index 91cf4f95319d..8c38ab35cb2d 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  chardet,
   colored,
   h5py,
   hdf5plugin,
+  lxml,
   numpy,
   pytestCheckHook,
   python-dateutil,
@@ -13,14 +15,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nexusformat";
-  version = "2.0.3";
+  version = "2.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FeAM5iwTfC/EcVl/L/1l7NTuZcVnZISQppTKaRqWldA=";
+  src = fetchFromGitHub {
+    tag = "v${finalAttrs.version}";
+    owner = "nexpy";
+    repo = "nexusformat";
+    hash = "sha256-WuGVJsjw7gekNxz+3O33dG7JLC6ee6BuIT9u7lvhAhw=";
   };
 
   build-system = [
@@ -29,9 +33,11 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    chardet
     colored
     h5py
     hdf5plugin
+    lxml
     numpy
     python-dateutil
     scipy
@@ -44,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python API to open, create, and manipulate NeXus data written in the HDF5 format";
     homepage = "https://github.com/nexpy/nexusformat";
-    changelog = "https://github.com/nexpy/nexusformat/releases/tag/v${version}";
+    changelog = "https://github.com/nexpy/nexusformat/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ oberth-effect ];
   };
-}
+})
