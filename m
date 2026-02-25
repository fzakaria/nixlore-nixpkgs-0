From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mathutils: 3.3.0 -> 5.1.0
Date: Wed, 25 Feb 2026 22:55:10 +0000
Message-ID: <494180.patch.950fb1481288@nixpkgs.nixlore.dev>
In-Reply-To: <494180@nixpkgs.nixlore.dev>
References: <494180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494180/commits/950fb1481288d847df22b78698d918936fdea7ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mathutils/default.nix      | 42 +++++++++++--------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
index 8703e0104cd8..d1dfe06b8fcd 100644
--- a/pkgs/development/python-modules/mathutils/default.nix
+++ b/pkgs/development/python-modules/mathutils/default.nix
@@ -1,42 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitLab,
-  pythonAtLeast,
+  fetchPypi,
 
   # build-system
   setuptools,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  eigen,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "mathutils";
-  version = "3.3.0";
+  version = "5.1.0";
   pyproject = true;
 
-  src = fetchFromGitLab {
-    owner = "ideasman42";
-    repo = "blender-mathutils";
-    rev = "d63d623a9e580a567eb6acb7dbed7cad0e4f8c28";
-    hash = "sha256-c28kt2ADw4wHNLN0CBPcJU/kqm6g679QRaICk4WwaBc=";
+  # No tags on GitLab
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-sXGvnWtUoSE4yd6tT1kwo/qvkjh8xf+qgvGPvuFVQWg=";
   };
 
-  # error: implicit declaration of function ‘_PyLong_AsInt’; did you mean ‘PyLong_AsInt’? [-Wimplicit-function-declaration]
-  # https://github.com/python/cpython/issues/108444
-  postPatch = lib.optionalString (pythonAtLeast "3.13") ''
-    substituteInPlace src/generic/py_capi_utils.{c,h} \
-      --replace-fail "_PyLong_AsInt" "PyLong_AsInt"
-  '';
-
   build-system = [
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    eigen
+  ];
+
   pythonImportsCheck = [ "mathutils" ];
 
+  # no tests
+  doCheck = false;
+
   meta = {
     description = "General math utilities library providing Matrix, Vector, Quaternion, Euler and Color classes, written in C for speed";
     homepage = "https://gitlab.com/ideasman42/blender-mathutils";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ autra ];
   };
-}
+})
