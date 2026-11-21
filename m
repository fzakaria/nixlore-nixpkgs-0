From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.python-utils: 3.9.1 -> 4.2.0
Date: Sat, 21 Nov 2026 22:08:24 +0000
Message-ID: <591501.patch.c12eeb6beb9d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/c12eeb6beb9db36b6e63312868470db4765e833c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wolph/python-utils/releases/tag/v4.2.0

Pinned pytest at 9.1 due to

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 .../python-modules/python-utils/default.nix   | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
index c8597bd45145..18046a94ff17 100644
--- a/pkgs/development/python-modules/python-utils/default.nix
+++ b/pkgs/development/python-modules/python-utils/default.nix
@@ -2,32 +2,27 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  uv-build,
   loguru,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest-cov-stub,
+  pytest9_1CheckHook,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "python-utils";
-  version = "3.9.1";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "WoLpH";
     repo = "python-utils";
     tag = "v${version}";
-    hash = "sha256-lzLzYI5jShfIwQqvfA8UtPjGawXE80ww7jb/gPzpeDo=";
+    hash = "sha256-09srwxTzDJ12MB8qCyt9SXa9zB+nWRx+x9wWjEUIngE=";
   };
 
-  postPatch = ''
-    sed -i pytest.ini \
-      -e '/--cov/d' \
-      -e '/--mypy/d'
-  '';
-
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [ typing-extensions ];
 
@@ -37,7 +32,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
-    pytestCheckHook
+    pytest-cov-stub
+    pytest9_1CheckHook
   ]
   ++ optional-dependencies.loguru;
 
