From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pysptk: enable tests
Date: Thu, 18 Jun 2026 13:41:04 +0000
Message-ID: <532986.patch.aae4bb317db0@nixpkgs.nixlore.dev>
In-Reply-To: <532986@nixpkgs.nixlore.dev>
References: <532986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532986/commits/aae4bb317db09e6b61416f488f64c2273c919809
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysptk/default.nix           | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
index eca95a85c866..0fe0152f8b8e 100644
--- a/pkgs/development/python-modules/pysptk/default.nix
+++ b/pkgs/development/python-modules/pysptk/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   cython,
+  pytestCheckHook,
   setuptools,
   decorator,
   numpy,
@@ -35,8 +36,20 @@ buildPythonPackage (finalAttrs: {
     standard-pkg-resources
   ];
 
-  # Tests are not part of the PyPI releases
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Remove source to prevent the tests from trying to import it
+  preCheck = ''
+    rm -r pysptk
+  '';
+
+  disabledTests = [
+    # These tests rely on test data not present in the pypi release
+    "test_rapt_regression"
+    "test_swipe_regression"
+  ];
 
   pythonImportsCheck = [ "pysptk" ];
 
