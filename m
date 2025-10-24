From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scikit-bio: cleanup
Date: Fri, 24 Oct 2025 14:30:35 +0000
Message-ID: <455251.patch.99271ca28ef5@nixpkgs.nixlore.dev>
In-Reply-To: <455251@nixpkgs.nixlore.dev>
References: <455251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455251/commits/99271ca28ef55a79b305722737a71054ca43f263
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-bio/default.nix     | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
index ef4e4ed9719b..10e635b53b65 100644
--- a/pkgs/development/python-modules/scikit-bio/default.nix
+++ b/pkgs/development/python-modules/scikit-bio/default.nix
@@ -3,24 +3,27 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
   setuptools,
   cython,
   oldest-supported-numpy,
 
-  requests,
+  # dependencies
+  array-api-compat,
+  biom-format,
   decorator,
+  h5py,
   natsort,
   numpy,
   pandas,
+  patsy,
+  requests,
   scipy,
-  h5py,
-  biom-format,
   statsmodels,
-  patsy,
-  array-api-compat,
 
-  python,
+  # tests
   pytestCheckHook,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -42,20 +45,22 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    requests
+    array-api-compat
+    biom-format
     decorator
+    h5py
     natsort
     numpy
     pandas
+    patsy
+    requests
     scipy
-    h5py
-    biom-format
     statsmodels
-    patsy
-    array-api-compat
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   # only the $out dir contains the built cython extensions, so we run the tests inside there
   enabledTestPaths = [ "${placeholder "out"}/${python.sitePackages}/skbio" ];
@@ -63,8 +68,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "skbio" ];
 
   meta = {
-    homepage = "http://scikit-bio.org/";
     description = "Data structures, algorithms and educational resources for bioinformatics";
+    homepage = "http://scikit-bio.org/";
+    downloadPage = "https://github.com/scikit-bio/scikit-bio";
+    changelog = "https://github.com/scikit-bio/scikit-bio/blob/${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ tomasajt ];
   };
