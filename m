From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.pymonoprice: 0.5 -> 0.6.1
Date: Wed, 05 Aug 2026 17:37:52 +0000
Message-ID: <549606.patch.aebdea9bf897@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/aebdea9bf89714ae5f5651f3458d18b9883bd28e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/etsinko/pymonoprice/releases/tag/0.6.1
---
 .../python-modules/pymonoprice/default.nix    | 21 ++++++++----------
 .../pymonoprice/python-3.14-compat.patch      | 22 -------------------
 2 files changed, 9 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch

diff --git a/pkgs/development/python-modules/pymonoprice/default.nix b/pkgs/development/python-modules/pymonoprice/default.nix
index 805fdf7441ed..a34b455c0fd0 100644
--- a/pkgs/development/python-modules/pymonoprice/default.nix
+++ b/pkgs/development/python-modules/pymonoprice/default.nix
@@ -2,34 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyserial,
-  pyserial-asyncio-fast,
   pytestCheckHook,
+  serialx,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "pymonoprice";
-  version = "0.5";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "etsinko";
     repo = "pymonoprice";
-    tag = version;
-    hash = "sha256-kyFOWG/Jvn+h9ludzd2Zul9/lkwPxReH76nnDIGD+fM=";
+    tag = "v${version}";
+    hash = "sha256-UwP2R3gpu2gNgIEzyA9QSvPx40HfPALXFwHy4aJS6XA=";
   };
 
-  patches = [
-    # https://github.com/etsinko/pymonoprice/pull/14
-    ./python-3.14-compat.patch
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  build-system = [ setuptools ];
-
   dependencies = [
-    pyserial
-    pyserial-asyncio-fast
+    serialx
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch b/pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch
deleted file mode 100644
index ffae01884836..000000000000
--- a/pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 834cb4f51555f3e027ad0632970e0fdd8ec38a85 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
-Date: Thu, 5 Mar 2026 03:19:19 +0100
-Subject: [PATCH] Fix Python 3.14 compatibility
-
----
- tests/test_monoprice.py | 2 +-
- 2 files changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/tests/test_monoprice.py b/tests/test_monoprice.py
-index 60def3b..3039895 100644
---- a/tests/test_monoprice.py
-+++ b/tests/test_monoprice.py
-@@ -332,7 +332,7 @@ class TestAsyncMonoprice(TestMonoprice):
- 
-     def setUp(self):
-         self.responses = {}
--        loop = asyncio.get_event_loop()
-+        loop = asyncio.new_event_loop()
-         monoprice = loop.run_until_complete(get_async_monoprice(create_dummy_port(self.responses)))
- 
-         # Dummy monoprice that converts async to sync
