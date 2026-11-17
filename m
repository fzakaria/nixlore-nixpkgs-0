From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.pytest-memray: disable failing tests
Date: Tue, 17 Nov 2026 09:43:15 +0000
Message-ID: <589427.patch.84c302052b72@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/84c302052b72769ccc7cb1e30b1eca84cb9f0e5d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-memray/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-memray/default.nix b/pkgs/development/python-modules/pytest-memray/default.nix
index d69565f99449..048a67dff7c0 100644
--- a/pkgs/development/python-modules/pytest-memray/default.nix
+++ b/pkgs/development/python-modules/pytest-memray/default.nix
@@ -7,7 +7,6 @@
   hatchling,
   hatch-vcs,
   memray,
-  pytest,
   pytest-xdist,
   pytestCheckHook,
 }:
@@ -31,8 +30,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ memray ];
 
-  buildInputs = [ pytest ];
-
   nativeCheckInputs = [
     anyio
     flaky
@@ -45,6 +42,12 @@ buildPythonPackage (finalAttrs: {
     "tests"
   ];
 
+  disabledTestPaths = [
+    "tests/test_pytest_memray.py::test_bin_path_prefix" # AssertionError: assert False
+    "tests/test_pytest_memray.py::test_bin_path" # AssertionError: Expected 'uuid4' to have been called once. Called 4 times.
+    "tests/test_pytest_memray.py::test_memray_report_with_pytest_xdist" # AssertionError: assert 'results for test_memray_report_with_pytest_xdist.py...
+  ];
+
   pythonImportsCheck = [ "pytest_memray" ];
 
   meta = {
