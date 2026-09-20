From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inline-snapshot: disable failing doc tests on <= 3.12
Date: Sun, 20 Sep 2026 21:29:12 +0000
Message-ID: <565351.patch.70853f406f42@nixpkgs.nixlore.dev>
In-Reply-To: <565351@nixpkgs.nixlore.dev>
References: <565351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565351/commits/70853f406f42f8ddc4c30a134aac6d5056b38f5d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inline-snapshot/default.nix           | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index fd694d13f53d..137c73919f19 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -10,11 +10,12 @@
   hypothesis,
   isort,
   pydantic,
-  pytest,
   pytest-freezer,
   pytest-mock,
   pytest-xdist,
+  pytest,
   pytestCheckHook,
+  pythonOlder,
   rich,
   typing-extensions,
 }:
@@ -65,6 +66,12 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Tests don't play nice with pytest-xdist
     "tests/test_typing.py"
+  ]
+  ++ lib.optionals (pythonOlder "3.13") [
+    # Fail on small formatting differences
+    "tests/test_docs.py::test_docs[categories.md]"
+    "tests/test_docs.py::test_docs[testing.md]"
+    "tests/test_docs.py::test_docs[code_generation.md]"
   ];
 
   meta = {
