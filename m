From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.beets-filetote: replace tests exclusion with upstream patch
Date: Wed, 29 Jul 2026 18:24:58 +0000
Message-ID: <547162.patch.5f38a5e1b86a@nixpkgs.nixlore.dev>
In-Reply-To: <547162@nixpkgs.nixlore.dev>
References: <547162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547162/commits/5f38a5e1b86a9e473036cea7771b2ea65179ef7c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d70ccbec8c5be3dc0e43220f7d14291c7582657)
---
 .../python-modules/beets-filetote/default.nix | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index 7f9883e664ac..61367f183638 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
 
   # build-system
@@ -31,6 +32,23 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ZrF9Z3Eaem8ZzNJgQoW45MvsNOCoLsd7l/yLQ2pldR0=";
   };
 
+  patches = [
+    # Fixes a few test failures needed since beets 2.12, see:
+    # https://github.com/gtronset/beets-filetote/issues/328
+    # https://github.com/gtronset/beets-filetote/pull/336
+    (fetchpatch {
+      url = "https://github.com/gtronset/beets-filetote/commit/2684482ebe0cd486512b07621e3904de7faf7dc8.patch";
+      # Cause merge conflicts
+      excludes = [
+        # The changes here mainly include ci related changes, and hence can be
+        # disabled.
+        "pyproject.toml"
+        "CHANGELOG.md"
+      ];
+      hash = "sha256-zVVJY4+f8A+GBxiHZL8OzLWUUmX9uY25tUoLCkzEHh8=";
+    })
+  ];
+
   # https://github.com/gtronset/beets-filetote/issues/328
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail "uv_build>=0.11.21,<0.12" "uv-build"
@@ -58,14 +76,6 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTestPaths = [
-    # Tests fail for Beets 2.12.x, see:
-    # https://github.com/gtronset/beets-filetote/issues/328
-    "tests/test_exclude.py::TestExclude::test_exclude_strseq_of_filenames_by_string"
-    "tests/test_exclude.py::TestExclude::test_exclude_strseq_of_filenames_by_list"
-    "tests/test_printignored.py::TestPrintIgnored::test_print_ignored"
-  ];
-
   meta = {
     description = "Beets plugin to move non-music files during the import process";
     homepage = "https://github.com/gtronset/beets-filetote";
