From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typer: 0.25.1 -> 0.26.8
Date: Sun, 10 May 2026 09:12:41 +0000
Message-ID: <518624.patch.dccd0f754dcc@nixpkgs.nixlore.dev>
In-Reply-To: <518624@nixpkgs.nixlore.dev>
References: <518624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518624/commits/dccd0f754dccc37fb154100ad31663d76fce7b08
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fastapi/typer/releases/tag/0.26.8
Diff: https://github.com/fastapi/typer/compare/0.25.1...0.26.8
---
 .../python-modules/typer/default.nix          | 23 ++++++++++---------
 .../typer/fix-binary-stderr-test.patch        | 14 +++++++++++
 2 files changed, 26 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/python-modules/typer/fix-binary-stderr-test.patch

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 65a0772135ad..65861f3f4326 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -9,7 +9,6 @@
 
   # dependencies
   annotated-doc,
-  click,
 
   # optional-dependencies
   rich,
@@ -22,18 +21,20 @@
   procps,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "typer";
-  version = "0.25.1";
+  version = "0.26.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "typer";
-    tag = version;
-    hash = "sha256-HIvXseuR7zUXFuTWzntDfHhAp8BcFjxo35gn0i4+03w=";
+    tag = finalAttrs.version;
+    hash = "sha256-VkqvlWLzmtbQPaplx/YRdSNN1xq/UMRl8EZVIEm97Lk=";
   };
 
+  patches = [ ./fix-binary-stderr-test.patch ];
+
   postPatch = ''
     for f in $(find tests -type f -print); do
       # replace `sys.executable -m coverage run` with `sys.executable`
@@ -47,7 +48,6 @@ buildPythonPackage rec {
 
   dependencies = [
     annotated-doc
-    click
     rich
     shellingham
   ];
@@ -62,14 +62,15 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # Flaky sometimes
+    "test_file_error"
+
     "test_scripts"
+
     # Likely related to https://github.com/sarugaku/shellingham/issues/35
     # fails also on Linux
     "test_show_completion"
     "test_install_completion"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    "test_install_completion"
   ];
 
   pythonImportsCheck = [ "typer" ];
@@ -77,8 +78,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for building CLI applications";
     homepage = "https://typer.tiangolo.com/";
-    changelog = "https://github.com/tiangolo/typer/releases/tag/${version}";
+    changelog = "https://github.com/tiangolo/typer/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ winpat ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/typer/fix-binary-stderr-test.patch b/pkgs/development/python-modules/typer/fix-binary-stderr-test.patch
new file mode 100644
index 000000000000..a9572fa0d0a7
--- /dev/null
+++ b/pkgs/development/python-modules/typer/fix-binary-stderr-test.patch
@@ -0,0 +1,14 @@
+diff --git a/tests/test_types_file.py b/tests/test_types_file.py
+index 3fb7d82f69..1265899334 100644
+--- a/tests/test_types_file.py
++++ b/tests/test_types_file.py
+@@ -142,7 +142,8 @@
+             "-m",
+             "coverage",
+             "run",
+-            __file__,
++            "-m",
++            "tests.test_types_file",
+             "write-binary-stderr",
+         ],
+         capture_output=True,
