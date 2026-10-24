From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cma: 4.4.1 -> 4.5.0
Date: Sat, 24 Oct 2026 10:07:07 +0000
Message-ID: <578251.patch.79dfaf57e72e@nixpkgs.nixlore.dev>
In-Reply-To: <578251@nixpkgs.nixlore.dev>
References: <578251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578251/commits/79dfaf57e72ea0861ee6cabc97287ac32f1526c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/cma/default.nix            | 46 +++++++++++--------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
index 23e532bee108..0dc96cffe0b2 100644
--- a/pkgs/development/python-modules/cma/default.nix
+++ b/pkgs/development/python-modules/cma/default.nix
@@ -9,49 +9,57 @@
   # dependencies
   numpy,
 
+  # optional-dependencies
+  matplotlib,
+  scipy,
+
   # tests
   python,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cma";
-  version = "4.4.1";
+  version = "4.5.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "CMA-ES";
     repo = "pycma";
-    tag = "r${version}";
-    hash = "sha256-06QPs2hbrIbrPRWidlZYf0jcMGdcDYfg89Ad+4IX/Co=";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-54atJuPFTczLN4piSLh84+W0GKJ1u/LgurZZpRrQZe4=";
   };
 
-  # setuptools.errors.PackageDiscoveryError:
-  # Multiple top-level packages discovered in a flat-layout: ['cma', 'notebooks'].
-  postPatch = ''
-    rm -rf notebooks
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
 
+  optional-dependencies = {
+    plotting = [ matplotlib ];
+    statistical-tests = [ scipy ];
+  };
+
   pythonImportsCheck = [ "cma" ];
 
-  # At least one doctest fails, thus only limited amount of files is tested
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
   checkPhase = ''
-    ${python.executable} -m cma.test \
-      interfaces.py \
-      purecma.py \
-      logger.py \
-      optimization_tools.py \
-      transformations.py
+    runHook preCheck
+
+    ${python.executable} -m cma.test
+
+    runHook postCheck
   '';
 
   meta = {
     description = "Library for Covariance Matrix Adaptation Evolution Strategy for non-linear numerical optimization";
     homepage = "https://github.com/CMA-ES/pycma";
-    changelog = "https://github.com/CMA-ES/pycma/releases/tag/${src.tag}";
+    changelog = "https://github.com/CMA-ES/pycma/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
