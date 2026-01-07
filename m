From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfuse3: 3.4.1 -> 3.4.2
Date: Wed, 07 Jan 2026 11:20:35 +0000
Message-ID: <477708.patch.048f51357e20@nixpkgs.nixlore.dev>
In-Reply-To: <477708@nixpkgs.nixlore.dev>
References: <477708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477708/commits/048f51357e20206fa0c485587075f56874d763c6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libfuse/pyfuse3/compare/3.4.1...v3.4.2

Changelog: https://github.com/libfuse/pyfuse3/blob/v3.4.2/Changes.rst
---
 .../python-modules/pyfuse3/default.nix        | 25 ++++++-------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
index 6acf7e982883..c7b2a766feea 100644
--- a/pkgs/development/python-modules/pyfuse3/default.nix
+++ b/pkgs/development/python-modules/pyfuse3/default.nix
@@ -1,11 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   cython,
   pkg-config,
   setuptools,
+  setuptools-scm,
   fuse3,
   trio,
   python,
@@ -16,27 +16,20 @@
 
 buildPythonPackage rec {
   pname = "pyfuse3";
-  version = "3.4.1";
+  version = "3.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "libfuse";
     repo = "pyfuse3";
-    tag = version;
-    hash = "sha256-gDTNOL0VxhndCcCxks5OSr3U0iR3+bQsegAR1P2joeU=";
+    tag = "v${version}";
+    hash = "sha256-3mhtpXhia2w9VtdFctN+cGrvOmhRE3656fEciseY2u4=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "if DEVELOPER_MODE" "if False" \
-      --replace-fail "'pkg-config'" "'$(command -v $PKG_CONFIG)'"
-  '';
-
   build-system = [
     cython
     setuptools
+    setuptools-scm
   ];
 
   nativeBuildInputs = [ pkg-config ];
@@ -45,10 +38,6 @@ buildPythonPackage rec {
 
   dependencies = [ trio ];
 
-  preBuild = ''
-    ${python.pythonOnBuildForHost.interpreter} setup.py build_cython
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-trio
@@ -61,7 +50,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [
     "pyfuse3"
-    "pyfuse3_asyncio"
+    "pyfuse3.asyncio"
   ];
 
   meta = {
@@ -72,6 +61,6 @@ buildPythonPackage rec {
       nyanloutre
       dotlambda
     ];
-    changelog = "https://github.com/libfuse/pyfuse3/blob/${version}/Changes.rst";
+    changelog = "https://github.com/libfuse/pyfuse3/blob/${src.tag}/Changes.rst";
   };
 }
