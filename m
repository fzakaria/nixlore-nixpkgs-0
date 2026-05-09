From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.schedula: skip incompatible tests on py3.14
Date: Sat, 09 May 2026 18:18:28 +0000
Message-ID: <518458.patch.47562983a14e@nixpkgs.nixlore.dev>
In-Reply-To: <518458@nixpkgs.nixlore.dev>
References: <518458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518458/commits/47562983a14ed8f4621186a4e999305c7754b5e4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schedula/default.nix            | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/schedula/default.nix b/pkgs/development/python-modules/schedula/default.nix
index 62a156aad50e..038276e6aff5 100644
--- a/pkgs/development/python-modules/schedula/default.nix
+++ b/pkgs/development/python-modules/schedula/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
 
   # build-system
@@ -81,6 +82,19 @@ buildPythonPackage rec {
     "tests/utils/test_form.py"
     # requires schedula[form] extras
     "tests/utils/test_form_items.py"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # itertools iterators no longer picklable in 3.14 (cpython#101588)
+    "tests/test_dispatcher.py::TestAsyncParallel"
+    "tests/test_dispatcher.py::TestCopyDispatcher::test_copy"
+    "tests/utils/test_blue.py::TestBlueDispatcher::test_blue_io"
+    "tests/utils/test_io.py::TestReadWrite::test_load_dispatcher"
+    "tests/utils/test_io.py::TestReadWrite::test_save_dispatcher"
+    # exception repr format changed in 3.14
+    "tests/test_dispatcher.py::TestDispatch::test_raises"
+    # doctest output drift on 3.14
+    "tests/test_dispatcher.py::TestDoctest::runTest"
+    "tests/utils/test_io.py::TestDoctest::runTest"
   ];
 
   pythonImportsCheck = [ "schedula" ];
