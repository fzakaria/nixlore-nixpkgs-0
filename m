From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.random2: 1.0.1 -> 1.0.2
Date: Fri, 22 May 2026 12:35:25 +0000
Message-ID: <523000.patch.a3981f6d7e9c@nixpkgs.nixlore.dev>
In-Reply-To: <523000@nixpkgs.nixlore.dev>
References: <523000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523000/commits/a3981f6d7e9c933551c86350b75c279cca31d7cb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also modernize, migrate to pyproject,
properly run tests (even on PyPy),
and add myself as a maintainer
---
 .../python-modules/random2/default.nix        | 36 ++++++++++---------
 .../random2/tests-exit-code.patch             | 10 ++++++
 .../random2/tests-pypy-skip-bigrand.patch     | 14 ++++++++
 3 files changed, 44 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/random2/tests-exit-code.patch
 create mode 100644 pkgs/development/python-modules/random2/tests-pypy-skip-bigrand.patch

diff --git a/pkgs/development/python-modules/random2/default.nix b/pkgs/development/python-modules/random2/default.nix
index 9e23cfcd8b3d..febec2daf4bd 100644
--- a/pkgs/development/python-modules/random2/default.nix
+++ b/pkgs/development/python-modules/random2/default.nix
@@ -2,33 +2,37 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPyPy,
-  fetchpatch,
+  setuptools,
+  python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "random2";
-  version = "1.0.1";
-  format = "setuptools";
-  doCheck = !isPyPy;
+  version = "1.0.2";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    sha256 = "34ad30aac341039872401595df9ab2c9dc36d0b7c077db1cea9ade430ed1c007";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-N1T870gmdWfNVwX6faa7w4Ccs/gIdAMT5nBazDwFfnc=";
   };
-
   patches = [
-    # Patch test suite for python >= 3.9
-    (fetchpatch {
-      url = "https://github.com/strichter/random2/pull/3/commits/1bac6355d9c65de847cc445d782c466778b94fbd.patch";
-      sha256 = "064137pg1ilv3f9r10123lqbqz45070jca8pjjyp6gpfd0yk74pi";
-    })
+    ./tests-exit-code.patch
+    ./tests-pypy-skip-bigrand.patch
   ];
 
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    ${python.interpreter} src/tests.py
+  '';
+
   meta = {
     homepage = "http://pypi.org/pypi/random2/";
+    changelog = "https://github.com/strichter/random2/blob/${finalAttrs.version}/CHANGES.rst";
     description = "Python 3 compatible Python 2 `random` Module";
     license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [
+      sandarukasa
+    ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/random2/tests-exit-code.patch b/pkgs/development/python-modules/random2/tests-exit-code.patch
new file mode 100644
index 000000000000..20c27a0e490d
--- /dev/null
+++ b/pkgs/development/python-modules/random2/tests-exit-code.patch
@@ -0,0 +1,10 @@
+diff --git a/src/tests.py b/src/tests.py
+index dcd2f48..018e6f4 100644
+--- a/src/tests.py
++++ b/src/tests.py
+@@ -603,4 +603,5 @@ def test_suite():
+ if __name__ == "__main__":
+     runner = unittest.TextTestRunner(verbosity=3)
+     result = runner.run(test_suite())
++    assert result.wasSuccessful()
+     #test_main(verbose=True)
diff --git a/pkgs/development/python-modules/random2/tests-pypy-skip-bigrand.patch b/pkgs/development/python-modules/random2/tests-pypy-skip-bigrand.patch
new file mode 100644
index 000000000000..365f9af87ed5
--- /dev/null
+++ b/pkgs/development/python-modules/random2/tests-pypy-skip-bigrand.patch
@@ -0,0 +1,14 @@
+diff --git a/src/tests.py b/src/tests.py
+index 018e6f4..f4c73f7 100644
+--- a/src/tests.py
++++ b/src/tests.py
+@@ -211,6 +211,9 @@ class WichmannHill_TestBasicOps(TestBasicOps):
+             self.assertEqual(y1, y2)
+ 
+     def test_bigrand(self):
++        import platform
++        if platform.python_implementation() == 'PyPy':
++            return
+         # Verify warnings are raised when randrange is too large for random()
+         with warnings.catch_warnings():
+             warnings.filterwarnings("error", "Underlying random")
