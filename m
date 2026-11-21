From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.omegaconf: 2.3.1 -> 2.4.0
Date: Sat, 21 Nov 2026 14:24:09 +0000
Message-ID: <591340.patch.796d9506564c@nixpkgs.nixlore.dev>
In-Reply-To: <591340@nixpkgs.nixlore.dev>
References: <591340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591340/commits/796d9506564ca4ef90a9feb42bfacdcabc53888a
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omegaconf/antlr4.patch     | 13 --------
 .../python-modules/omegaconf/default.nix      | 33 ++++++++-----------
 2 files changed, 13 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/omegaconf/antlr4.patch

diff --git a/pkgs/development/python-modules/omegaconf/antlr4.patch b/pkgs/development/python-modules/omegaconf/antlr4.patch
deleted file mode 100644
index 8b9ed34d313e..000000000000
--- a/pkgs/development/python-modules/omegaconf/antlr4.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build_helpers/build_helpers.py b/build_helpers/build_helpers.py
-index 6419e26..9e6c21c 100644
---- a/build_helpers/build_helpers.py
-+++ b/build_helpers/build_helpers.py
-@@ -30,7 +30,7 @@ class ANTLRCommand(Command):  # type: ignore  # pragma: no cover
-             command = [
-                 "java",
-                 "-jar",
--                str(build_dir / "bin" / "antlr-4.9.3-complete.jar"),
-+                "@antlr_jar@",
-                 "-Dlanguage=Python3",
-                 "-o",
-                 str(project_root / "omegaconf" / "grammar" / "gen"),
diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index e6c78b393650..79a6b193d58f 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -1,13 +1,14 @@
 {
   lib,
-  antlr4,
-  antlr4-python3-runtime,
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  git,
+  jq,
   jre_minimal,
   pydevd,
+  typing-extensions,
   pytest-mock,
   pytest7CheckHook,
   pythonAtLeast,
@@ -17,42 +18,32 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "omegaconf";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hydra-ecosystem";
     repo = "omegaconf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HvK6bNInPIkfdpNh8DifH7Wxt8m9uR+Y/qL3voIUw6w=";
+    hash = "sha256-6wZ3liuMXkWPRbwDwhoO7dW1GicHQib6ogw8fAos9uM=";
   };
 
-  patches = [
-    (replaceVars ./antlr4.patch {
-      antlr_jar = "${antlr4.out}/share/java/antlr-${antlr4.version}-complete.jar";
-    })
-  ];
-
-  postPatch = ''
-    # We substitute the path to the jar with the one from our antlr4
-    # package, so this file becomes unused
-    rm -v build_helpers/bin/antlr*-complete.jar
-
-    sed -i 's/antlr4-python3-runtime==.*/antlr4-python3-runtime/' requirements/base.txt
-  '';
-
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ jre_minimal ];
+  nativeBuildInputs = [
+    jre_minimal
+  ];
 
   dependencies = [
-    antlr4-python3-runtime
+    typing-extensions
     pyyaml
   ];
 
   nativeCheckInputs = [
     attrs
     pydevd
+    git
+    jq
     pytest-mock
     pytest7CheckHook
   ];
@@ -67,6 +58,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # assert (1560791320562868035 == 1560791320562868035) == False
     "test_eq"
+    # fails with No such file or directory: jq
+    "test_dependency_audit_workflow"
   ]
   ++ lib.optionals (pythonAtLeast "3.13") [
     # pathlib._local.Path != pathlib.Path type check mismatch
