From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3ql: 5.3.0 -> 6.3.0
Date: Sun, 02 Aug 2026 04:14:27 +0000
Message-ID: <548314.patch.670d413e8e2c@nixpkgs.nixlore.dev>
In-Reply-To: <548314@nixpkgs.nixlore.dev>
References: <548314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548314/commits/670d413e8e2c46e4c6116138a0de610ecfb736a2
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new dependencies
Upstream switched to pyproject.toml; drop the obsolete setup.py patch and manual Cython build
---
 .../0001-setup.py-remove-self-reference.patch | 68 -------------------
 pkgs/by-name/s3/s3ql/package.nix              | 30 +++++---
 2 files changed, 19 insertions(+), 79 deletions(-)
 delete mode 100644 pkgs/by-name/s3/s3ql/0001-setup.py-remove-self-reference.patch

diff --git a/pkgs/by-name/s3/s3ql/0001-setup.py-remove-self-reference.patch b/pkgs/by-name/s3/s3ql/0001-setup.py-remove-self-reference.patch
deleted file mode 100644
index 6abe6c966bc9..000000000000
--- a/pkgs/by-name/s3/s3ql/0001-setup.py-remove-self-reference.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Philip Taron <philip.taron@gmail.com>
-Date: Wed, 11 Jun 2025 10:41:42 -0700
-Subject: [PATCH] setup.py: remove self-reference and DEVELOPER_MODE
-
-Signed-off-by: Philip Taron <philip.taron@gmail.com>
----
- setup.py | 33 ++-------------------------------
- 1 file changed, 2 insertions(+), 31 deletions(-)
-
-diff --git a/setup.py b/setup.py
-index 00f6e9b120525d63fbc17949b2804785f1286118..b5582bcc366148d9c0a442abade65a6127ef2d3c 100755
---- a/setup.py
-+++ b/setup.py
-@@ -26,15 +26,7 @@ from setuptools.command.test import test as TestCommand
- 
- faulthandler.enable()
- 
--basedir = os.path.abspath(os.path.dirname(sys.argv[0]))
--DEVELOPER_MODE = os.path.exists(os.path.join(basedir, 'MANIFEST.in'))
--if DEVELOPER_MODE:
--    print('MANIFEST.in exists, running in developer mode')
--
--# Add S3QL sources
--sys.path.insert(0, os.path.join(basedir, 'src'))
--sys.path.insert(0, os.path.join(basedir, 'util'))
--import s3ql
-+basedir = "/build/source"
- 
- 
- class pytest(TestCommand):
-@@ -52,27 +44,6 @@ def main():
- 
-     compile_args = ['-Wall', '-Wextra', '-Wconversion', '-Wsign-compare']
- 
--    # Enable all fatal warnings only when compiling from Mercurial tip.
--    # (otherwise we break forward compatibility because compilation with newer
--    # compiler may fail if additional warnings are added)
--    if DEVELOPER_MODE:
--        if os.environ.get('CI') != 'true':
--            compile_args.append('-Werror')
--
--        # Value-changing conversions should always be explicit.
--        compile_args.append('-Werror=conversion')
--
--        # Note that (i > -1) is false if i is unsigned (-1 will be converted to
--        # a large positive value). We certainly don't want to do this by
--        # accident.
--        compile_args.append('-Werror=sign-compare')
--
--        # These warnings have always been harmless, and have always been due to
--        # issues in Cython code rather than S3QL. Cython itself warns if there
--        # are unused variables in .pyx code.
--        compile_args.append('-Wno-unused-parameter')
--        compile_args.append('-Wno-unused-function')
--
-     required_pkgs = [
-         'apsw >= 3.42.0',  # https://github.com/rogerbinns/apsw/issues/459
-         'cryptography',
-@@ -88,7 +59,7 @@ def main():
-     setuptools.setup(
-         name='s3ql',
-         zip_safe=False,
--        version=s3ql.VERSION,
-+        version="@version@",
-         description='a full-featured file system for online data storage',
-         long_description=long_desc,
-         author='Nikolaus Rath',
diff --git a/pkgs/by-name/s3/s3ql/package.nix b/pkgs/by-name/s3/s3ql/package.nix
index 43b1ecba8851..2a267ff1429e 100644
--- a/pkgs/by-name/s3/s3ql/package.nix
+++ b/pkgs/by-name/s3/s3ql/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   python3,
-  replaceVars,
   sqlite,
   which,
   nix-update-script,
@@ -14,53 +13,62 @@ let
     buildPythonApplication
     setuptools
     cython
+    anyio
     apsw
     cryptography
     defusedxml
     google-auth
     google-auth-oauthlib
+    h11
+    httpcore
+    more-itertools
+    pydantic
     pyfuse3
     requests
     trio
+    typer
     pytest-trio
     pytestCheckHook
-    python
     ;
 in
 
 buildPythonApplication (finalAttrs: {
   pname = "s3ql";
-  version = "5.3.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "s3ql";
     repo = "s3ql";
     tag = "s3ql-${finalAttrs.version}";
-    hash = "sha256-SVB+VB508hGXvdHZo5lt09yssjjwHS1tsDU8M4j+swc=";
+    hash = "sha256-YPp/QN5oYyTzYLfb7KJGsvEF7wTt94XwuYCjCOF3cos=";
   };
 
-  patches = [
-    (replaceVars ./0001-setup.py-remove-self-reference.patch { inherit (finalAttrs) version; })
+  build-system = [
+    cython
+    setuptools
   ];
 
-  build-system = [ setuptools ];
-
   nativeBuildInputs = [
     which
-    cython
   ];
 
   dependencies = [
+    anyio
     apsw
     cryptography
     defusedxml
     google-auth
     google-auth-oauthlib
+    h11
+    httpcore
+    more-itertools
+    pydantic
     pyfuse3
     requests
     sqlite
     trio
+    typer
   ];
 
   nativeCheckInputs = [
@@ -69,8 +77,8 @@ buildPythonApplication (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  preBuild = ''
-    ${python.pythonOnBuildForHost.interpreter} ./setup.py build_cython build_ext --inplace
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
   '';
 
   pythonImportsCheck = [ "s3ql" ];
