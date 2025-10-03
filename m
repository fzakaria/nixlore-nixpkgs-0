From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cma: 4.3.0 -> 4.4.0
Date: Fri, 03 Oct 2025 19:23:53 +0000
Message-ID: <448307.patch.9e326e076dc1@nixpkgs.nixlore.dev>
In-Reply-To: <448307@nixpkgs.nixlore.dev>
References: <448307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448307/commits/9e326e076dc1c4f79c6d113f9e78ba8d945645da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CMA-ES/pycma/compare/r4.3.0...r4.4.0

Changelog: https://github.com/CMA-ES/pycma/releases/tag/r4.4.0
---
 .../python-modules/cma/default.nix            | 38 +++++++++++++------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
index 82b689d06ddd..829d15efad6b 100644
--- a/pkgs/development/python-modules/cma/default.nix
+++ b/pkgs/development/python-modules/cma/default.nix
@@ -2,19 +2,22 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   numpy,
+
+  # tests
   python,
-  pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cma";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "CMA-ES";
     repo = "pycma";
@@ -22,22 +25,33 @@ buildPythonPackage rec {
     hash = "sha256-2uCn5CZma9RLK8zaaPhiQCqnK+2dWgLNr5+Ck2cV6vI=";
   };
 
+  # setuptools.errors.PackageDiscoveryError:
+  # Multiple top-level packages discovered in a flat-layout: ['cma', 'notebooks'].
+  postPatch = ''
+    rm -rf notebooks
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
 
+  pythonImportsCheck = [ "cma" ];
+
+  # At least one doctest fails, thus only limited amount of files is tested
   checkPhase = ''
-    # At least one doctest fails, thus only limited amount of files is tested
-    ${python.executable} -m cma.test interfaces.py purecma.py logger.py optimization_tools.py transformations.py
+    ${python.executable} -m cma.test \
+      interfaces.py \
+      purecma.py \
+      logger.py \
+      optimization_tools.py \
+      transformations.py
   '';
 
-  pythonImportsCheck = [ "cma" ];
-
-  meta = with lib; {
+  meta = {
     description = "Library for Covariance Matrix Adaptation Evolution Strategy for non-linear numerical optimization";
     homepage = "https://github.com/CMA-ES/pycma";
-    changelog = "https://github.com/CMA-ES/pycma/releases/tag/r${src.tag}";
-    license = licenses.bsd3;
+    changelog = "https://github.com/CMA-ES/pycma/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
