From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.importmagic: 0.1.7 -> 0.2.0
Date: Sat, 21 Mar 2026 18:16:16 +0000
Message-ID: <502009.patch.b9b55646b60d@nixpkgs.nixlore.dev>
In-Reply-To: <502009@nixpkgs.nixlore.dev>
References: <502009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502009/commits/b9b55646b60dcb3a61053be7f4850b23177051bf
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/alecthomas/importmagic/releases/tag/0.2.0
Diff: https://github.com/alecthomas/importmagic/compare/0.1.7...0.2.0
---
 .../python-modules/importmagic/default.nix    | 15 ++++--------
 .../importmagic/python-312.patch              | 24 -------------------
 2 files changed, 5 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/importmagic/python-312.patch

diff --git a/pkgs/development/python-modules/importmagic/default.nix b/pkgs/development/python-modules/importmagic/default.nix
index 0d3ad9f770d7..591e868c2fa4 100644
--- a/pkgs/development/python-modules/importmagic/default.nix
+++ b/pkgs/development/python-modules/importmagic/default.nix
@@ -2,26 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  six,
+  hatchling,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "importmagic";
-  version = "0.1.7";
-  format = "setuptools";
+  version = "0.2.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-P3dXpbdMmikeIOEgI7s79xvC+jrfsVoIVwZIq4Pq+Ng=";
+    hash = "sha256-O25fBjkVMJHzdJpBtx7ifiNOGkkc929hGu8Q220Uoso=";
   };
 
-  patches = [
-    # https://github.com/alecthomas/importmagic/issues/67
-    ./python-312.patch
-  ];
-
-  propagatedBuildInputs = [ six ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
diff --git a/pkgs/development/python-modules/importmagic/python-312.patch b/pkgs/development/python-modules/importmagic/python-312.patch
deleted file mode 100644
index 4985809056f4..000000000000
--- a/pkgs/development/python-modules/importmagic/python-312.patch
+++ /dev/null
@@ -1,24 +0,0 @@
---- a/importmagic/index.py
-+++ b/importmagic/index.py
-@@ -8,18 +8,14 @@
- import logging
- import re
- from contextlib import contextmanager
--from distutils import sysconfig
-+import sysconfig
- 
- from importmagic.util import parse_ast
- 
- 
- LIB_LOCATIONS = sorted(set((
--    (sysconfig.get_python_lib(standard_lib=True), 'S'),
--    (sysconfig.get_python_lib(plat_specific=True), '3'),
--    (sysconfig.get_python_lib(standard_lib=True, prefix=sys.prefix), 'S'),
--    (sysconfig.get_python_lib(plat_specific=True, prefix=sys.prefix), '3'),
--    (sysconfig.get_python_lib(standard_lib=True, prefix='/usr/local'), 'S'),
--    (sysconfig.get_python_lib(plat_specific=True, prefix='/usr/local'), '3'),
-+    (sysconfig.get_path('stdlib'), 'S'),
-+    (sysconfig.get_path('platlib'), '3'),
- )), key=lambda l: -len(l[0]))
- 
- # Regex matching modules that we never attempt to index.
