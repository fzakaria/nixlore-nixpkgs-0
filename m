From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.freud: cleanup, fix
Date: Sun, 29 Mar 2026 21:17:17 +0000
Message-ID: <504816.patch.62f433d3d416@nixpkgs.nixlore.dev>
In-Reply-To: <504816@nixpkgs.nixlore.dev>
References: <504816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504816/commits/62f433d3d4165b86d81510e8919de646291a12a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/freud/default.nix          | 45 ++++++++++---------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
index b011267f4c1e..aba9138088fd 100644
--- a/pkgs/development/python-modules/freud/default.nix
+++ b/pkgs/development/python-modules/freud/default.nix
@@ -4,33 +4,31 @@
   fetchFromGitHub,
 
   # build-system
-  scikit-build-core,
   cython,
-  oldest-supported-numpy,
+  numpy,
+  scikit-build-core,
 
   # nativeBuildInputs
   cmake,
   ninja,
 
   # buildInputs
-  onetbb,
   nanobind,
+  onetbb,
 
   # dependencies
-  numpy,
+  parsnip,
   rowan,
   scipy,
-  parsnip,
 
   # tests
-  pytestCheckHook,
-  python,
   gsd,
   matplotlib,
+  pytestCheckHook,
   sympy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "freud";
   version = "3.5.0";
   pyproject = true;
@@ -38,9 +36,9 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "glotzerlab";
     repo = "freud";
-    tag = "v${version}";
-    hash = "sha256-NRI3cv3yQxAwkGxh0CFYEERNkjP51Z58vtCV9GlIESY=";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
+    hash = "sha256-NRI3cv3yQxAwkGxh0CFYEERNkjP51Z58vtCV9GlIESY=";
   };
 
   # Because we prefer to not `leaveDotGit`, we need to fool upstream into
@@ -54,9 +52,9 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    scikit-build-core
     cython
-    oldest-supported-numpy
+    numpy
+    scikit-build-core
   ];
 
   nativeBuildInputs = [
@@ -65,37 +63,42 @@ buildPythonPackage rec {
   ];
   dontUseCmakeConfigure = true;
   buildInputs = [
-    onetbb
     nanobind
+    onetbb
   ];
 
   dependencies = [
     numpy
+    parsnip
     rowan
     scipy
-    parsnip
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     gsd
     matplotlib
+    pytestCheckHook
     sympy
   ];
-  # On top of cd $out due to https://github.com/NixOS/nixpkgs/issues/255262 ,
-  # we need to also copy the tests because otherwise pytest won't find them.
   preCheck = ''
-    cp -R tests $out/${python.sitePackages}/freud/tests
-    cd $out
+    rm -rf freud
   '';
 
+  disabledTests = [
+    # AttributeError: module 'scipy.special' has no attribute 'sph_harm'
+    "test_ld"
+    "test_multiple_l"
+    "test_qlmi"
+    "test_query_point_ne_points"
+  ];
+
   pythonImportsCheck = [ "freud" ];
 
   meta = {
     description = "Powerful, efficient particle trajectory analysis in scientific Python";
     homepage = "https://github.com/glotzerlab/freud";
-    changelog = "https://github.com/glotzerlab/freud/blob/${src.tag}/ChangeLog.md";
+    changelog = "https://github.com/glotzerlab/freud/blob/${finalAttrs.src.tag}/ChangeLog.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
