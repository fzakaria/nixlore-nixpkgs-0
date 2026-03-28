From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ducc0: cleanup
Date: Sat, 28 Mar 2026 14:38:05 +0000
Message-ID: <504378.patch.4254e3aa7c24@nixpkgs.nixlore.dev>
In-Reply-To: <504378@nixpkgs.nixlore.dev>
References: <504378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504378/commits/4254e3aa7c24c9b96961ce53f3cc4f7458a995d5
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ducc0/default.nix          | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
index 12f2eb2b989e..2b725f682efd 100644
--- a/pkgs/development/python-modules/ducc0/default.nix
+++ b/pkgs/development/python-modules/ducc0/default.nix
@@ -2,18 +2,24 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+
+  # build-system
   cmake,
   nanobind,
   ninja,
   scikit-build-core,
   setuptools,
+
+  # dependencies
   numpy,
+
+  # tests
+  pytest-xdist,
   pytestCheckHook,
   scipy,
-  pytest-xdist,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ducc0";
   version = "0.41.0";
   pyproject = true;
@@ -22,7 +28,7 @@ buildPythonPackage rec {
     domain = "gitlab.mpcdf.mpg.de";
     owner = "mtr";
     repo = "ducc";
-    tag = "ducc0_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    tag = "ducc0_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-OeTTrIcvY9bhnctc6h1xUdSriQN4RNy3vjxWKKlT0ew=";
   };
 
@@ -46,22 +52,23 @@ buildPythonPackage rec {
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
     scipy
-    pytest-xdist
   ];
   enabledTestPaths = [ "python/test" ];
   pythonImportsCheck = [ "ducc0" ];
 
   postInstall = ''
     mkdir -p $out/include
-    cp -r ${src}/src/ducc0 $out/include
+    cp -r ${finalAttrs.src}/src/ducc0 $out/include
   '';
 
   meta = {
-    homepage = "https://gitlab.mpcdf.mpg.de/mtr/ducc";
     description = "Efficient algorithms for Fast Fourier transforms and more";
+    homepage = "https://gitlab.mpcdf.mpg.de/mtr/ducc";
+    changelog = "https://gitlab.mpcdf.mpg.de/mtr/ducc/-/blob/${finalAttrs.src.tag}/ChangeLog?ref_type=tags";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ parras ];
   };
-}
+})
