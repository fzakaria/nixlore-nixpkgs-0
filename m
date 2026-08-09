From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wfuzz: vendor patch
Date: Sun, 09 Aug 2026 13:21:29 +0000
Message-ID: <550786.patch.9f70483965a8@nixpkgs.nixlore.dev>
In-Reply-To: <550786@nixpkgs.nixlore.dev>
References: <550786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550786/commits/9f70483965a821a98915899f8b268541cb0c7c28
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wfuzz/Update-loader.py.patch              | 67 +++++++++++++++++++
 .../python-modules/wfuzz/default.nix          |  6 +-
 2 files changed, 68 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/wfuzz/Update-loader.py.patch

diff --git a/pkgs/development/python-modules/wfuzz/Update-loader.py.patch b/pkgs/development/python-modules/wfuzz/Update-loader.py.patch
new file mode 100644
index 000000000000..a8002379e6d9
--- /dev/null
+++ b/pkgs/development/python-modules/wfuzz/Update-loader.py.patch
@@ -0,0 +1,67 @@
+From 4f5148dc85d06ca934d571d1401f6e69b8ad07de Mon Sep 17 00:00:00 2001
+From: R0ttCyph3r <146866845+R0ttCyph3r@users.noreply.github.com>
+Date: Mon, 3 Jun 2024 16:48:25 +0530
+Subject: [PATCH] Update loader.py
+
+As of python 3.12 imp module is depreciated and removed so wfuzz gives error for that
+
+### Summary of Changes:
+- Replaced `imp.find_module` and `imp.load_module` with `importlib.util.spec_from_file_location` and `importlib.util.module_from_spec`.
+- Updated the `_load_py_from_file` method to use `importlib` for loading the modules.
+---
+ src/wfuzz/externals/moduleman/loader.py | 26 +++++++++----------------
+ 1 file changed, 9 insertions(+), 17 deletions(-)
+
+diff --git a/src/wfuzz/externals/moduleman/loader.py b/src/wfuzz/externals/moduleman/loader.py
+index 4e7d81c8ebc683f97ba1f9c953cf1e69eb5bbac7..26e7f581895e531cbb754e61e31753a72ca2e7e2 100644
+--- a/src/wfuzz/externals/moduleman/loader.py
++++ b/src/wfuzz/externals/moduleman/loader.py
+@@ -1,6 +1,6 @@
+ import inspect
+ import logging
+-import imp
++import importlib.util
+ import os.path
+ 
+ 
+@@ -52,32 +52,24 @@ class FileLoader(IModuleLoader):
+         """
+         self.__logger.debug("__load_py_from_file. START, file=%s" % (filename,))
+ 
+-        dirname, filename = os.path.split(filename)
+-        fn = os.path.splitext(filename)[0]
+-        exten_file = None
+-        module = None
++        module_name = os.path.splitext(os.path.basename(filename))[0]
+ 
+         try:
+-            exten_file, filename, description = imp.find_module(fn, [dirname])
+-            module = imp.load_module(fn, exten_file, filename, description)
++            spec = importlib.util.spec_from_file_location(module_name, filename)
++            if spec and spec.loader:
++                module = importlib.util.module_from_spec(spec)
++                spec.loader.exec_module(module)
++            else:
++                raise ImportError(f"Could not load spec for {filename}")
+         except ImportError as msg:
+             self.__logger.critical(
+                 "__load_py_from_file. Filename: %s Exception, msg=%s" % (filename, msg)
+             )
+-            # raise msg
+-            pass
++            return
+         except SyntaxError as msg:
+-            # incorrect python syntax in file
+             self.__logger.critical(
+                 "__load_py_from_file. Filename: %s Exception, msg=%s" % (filename, msg)
+             )
+-            # raise msg
+-            pass
+-        finally:
+-            if exten_file:
+-                exten_file.close()
+-
+-        if module is None:
+             return
+ 
+         for objname in dir(module):
diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index dfb4f9cd3c26..acf895bec636 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -12,7 +12,6 @@
   pytestCheckHook,
   setuptools,
   six,
-  fetchpatch2,
   legacy-cgi,
 }:
 
@@ -31,10 +30,7 @@ buildPythonPackage (finalAttrs: {
   patches = [
     # replace use of imp module for Python >= 3.12
     # https://github.com/xmendez/wfuzz/pull/365
-    (fetchpatch2 {
-      url = "https://github.com/xmendez/wfuzz/commit/f4c028b9ada4c36dabf3bc752f69f6ddc110920f.patch?full_index=1";
-      hash = "sha256-t7pUMcdFmwAsGUNBRdZr+Jje/yR0yzeGIgeYNEq4hFE=";
-    })
+    ./Update-loader.py.patch
     # replace removed `pipes` stdlib module with `shlex` for Python >= 3.13
     # https://github.com/xmendez/wfuzz/issues/380
     ./python-313-shlex.patch
