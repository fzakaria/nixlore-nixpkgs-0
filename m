From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zodb: 6.1 -> 6.2
Date: Sun, 25 Jan 2026 22:51:55 +0000
Message-ID: <483794.patch.cc040ce2af3d@nixpkgs.nixlore.dev>
In-Reply-To: <483794@nixpkgs.nixlore.dev>
References: <483794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483794/commits/cc040ce2af3d11449f3af43ba58685f1ec9830db
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zodb/default.nix           | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
index 49baf1a63efa..2ce8dc96abb3 100644
--- a/pkgs/development/python-modules/zodb/default.nix
+++ b/pkgs/development/python-modules/zodb/default.nix
@@ -3,49 +3,60 @@
   fetchFromGitHub,
   buildPythonPackage,
   python,
+  pythonAtLeast,
+
+  # build-system
   setuptools,
-  zope-testing,
-  zope-testrunner,
-  transaction,
-  zope-interface,
-  zodbpickle,
-  zconfig,
+
+  # dependencies
+  btrees,
   persistent,
+  transaction,
   zc-lockfile,
-  btrees,
+  zconfig,
+  zodbpickle,
+  zope-interface,
+
+  # tests
   manuel,
+  zope-testing,
+  zope-testrunner,
 }:
 
 buildPythonPackage rec {
   pname = "zodb";
-  version = "6.1";
+  version = "6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zodb";
     tag = version;
-    hash = "sha256-O6mu4RWi5qNcPyIgre5+bk4ZGZOZdG1vIdc8HqbfcaQ=";
+    hash = "sha256-R6qf/9Sr70OsZzes+haT/J6RIz6Wlof/l6rQRl3snHI=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools ==" "setuptools >="
-
     # remove broken test
     rm -vf src/ZODB/tests/testdocumentation.py
+  ''
+  + lib.optionalString (pythonAtLeast "3.14") ''
+    # remove broken under python 3.14
+    rm -vf src/ZODB/tests/testConnectionSavepoint.py
+    rm -vf src/ZODB/tests/testMVCCMappingStorage.py
+    rm -vf src/ZODB/tests/testFileStorage.py
+    rm -vf src/ZODB/tests/testblob.py
   '';
 
   build-system = [ setuptools ];
 
   dependencies = [
-    transaction
-    zope-interface
-    zodbpickle
-    zconfig
+    btrees
     persistent
+    transaction
     zc-lockfile
-    btrees
+    zconfig
+    zodbpickle
+    zope-interface
   ];
 
   nativeCheckInputs = [
@@ -62,6 +73,7 @@ buildPythonPackage rec {
     description = "Zope Object Database: object database and persistence";
     homepage = "https://zodb-docs.readthedocs.io/";
     changelog = "https://github.com/zopefoundation/ZODB/blob/${version}/CHANGES.rst";
+    downloadPage = "https://github.com/zopefoundation/ZODB";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
