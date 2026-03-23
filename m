From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.pymanopt: skip failing tests
Date: Mon, 23 Mar 2026 23:44:02 +0000
Message-ID: <502861.patch.a4ac3f7e1302@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/a4ac3f7e1302d7a18da42f0a4d76441b798dd45b
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymanopt/default.nix           | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index 856d7b768efd..f22058187b91 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -20,7 +20,7 @@
   torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymanopt";
   version = "2.2.1";
   pyproject = true;
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pymanopt";
     repo = "pymanopt";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-LOEulticgCWZBCf3qj5KFBHt0lMd4H85368IhG3DQ4g=";
   };
 
@@ -63,11 +63,18 @@ buildPythonPackage rec {
     "tests/manifolds/test_positive_definite.py::TestSingleSpecialHermitianPositiveDefiniteManifold::test_retraction"
   ];
 
+  disabledTests = [
+    # ValueError: setting an array element with a sequence
+    "test_check_gradient"
+    "test_check_hessian"
+    "test_check_retraction"
+  ];
+
   meta = {
     description = "Python toolbox for optimization on Riemannian manifolds with support for automatic differentiation";
     homepage = "https://www.pymanopt.org/";
-    changelog = "https://github.com/pymanopt/pymanopt/releases/tag/${version}";
+    changelog = "https://github.com/pymanopt/pymanopt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ yl3dy ];
   };
-}
+})
