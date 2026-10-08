From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.pytest-regressions: reduce closure size for staging runs drastically
Date: Thu, 08 Oct 2026 18:09:34 +0000
Message-ID: <571813.patch.bac9352e26b2@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/bac9352e26b2c9f6eba038a9bd0f422a73c20466
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-regressions/default.nix      | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
index 271374de1994..393c61042c41 100644
--- a/pkgs/development/python-modules/pytest-regressions/default.nix
+++ b/pkgs/development/python-modules/pytest-regressions/default.nix
@@ -50,12 +50,13 @@ buildPythonPackage rec {
     ];
   };
 
+  # matplotlib and pillow are purposly omitted as it only is required for one test and has a big closure size trough pillow, gdk-pixbuf, gobject-introspection and many more
   nativeCheckInputs = [
-    matplotlib
     pandas
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ optional-dependencies.dataframe
+  ++ optional-dependencies.num;
 
   pytestFlags = [
     "-Wignore::DeprecationWarning"
@@ -76,6 +77,11 @@ buildPythonPackage rec {
     "test_common_case" # not listed in the issue, but fails after the above is skipped
   ];
 
+  disabledTestPaths = [
+    # only test file using image extra
+    "tests/test_image_regression.py"
+  ];
+
   pythonImportsCheck = [
     "pytest_regressions"
     "pytest_regressions.plugin"
