From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbutil: migrate to by-name, use python3Packages instead of python310Packages
Date: Mon, 09 Feb 2026 20:02:46 +0000
Message-ID: <488835.patch.769e3e8c9f1c@nixpkgs.nixlore.dev>
In-Reply-To: <488835@nixpkgs.nixlore.dev>
References: <488835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488835/commits/769e3e8c9f1cfe4f5a5def71310549d6c607d045
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mbutil/default.nix     | 36 ------------------
 .../misc/mbutil/migrate_to_pytest.patch       | 30 ---------------
 .../by-name/mb/mbutil/migrate_to_pytest.patch | 30 +++++++++++++++
 pkgs/by-name/mb/mbutil/package.nix            | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 68 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/misc/mbutil/default.nix
 delete mode 100644 pkgs/applications/misc/mbutil/migrate_to_pytest.patch
 create mode 100644 pkgs/by-name/mb/mbutil/migrate_to_pytest.patch
 create mode 100644 pkgs/by-name/mb/mbutil/package.nix

diff --git a/pkgs/applications/misc/mbutil/default.nix b/pkgs/applications/misc/mbutil/default.nix
deleted file mode 100644
index 7540b915839f..000000000000
--- a/pkgs/applications/misc/mbutil/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-}:
-
-buildPythonApplication rec {
-  pname = "mbutil";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mapbox";
-    repo = "mbutil";
-    tag = "v${version}";
-    hash = "sha256-vxAF49NluEI/cZMUv1dlQBpUh1jfZ6KUVkYAmFAWphk=";
-  };
-
-  patches = [ ./migrate_to_pytest.patch ];
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-  enabledTestPaths = [ "test/test.py" ];
-
-  meta = {
-    description = "Importer and exporter for MBTiles";
-    mainProgram = "mb-util";
-    homepage = "https://github.com/mapbox/mbutil";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/applications/misc/mbutil/migrate_to_pytest.patch b/pkgs/applications/misc/mbutil/migrate_to_pytest.patch
deleted file mode 100644
index dd47f777b928..000000000000
--- a/pkgs/applications/misc/mbutil/migrate_to_pytest.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/test/test.py b/test/test.py
-index e02e259..1452fda 100644
---- a/test/test.py
-+++ b/test/test.py
-@@ -1,13 +1,24 @@
- import os, shutil
- import sys
- import json
--from nose import with_setup
- from mbutil import mbtiles_to_disk, disk_to_mbtiles
- 
- def clear_data():
-     try: shutil.rmtree('test/output')
-     except Exception: pass
- 
-+
-+def with_setup(setup_func, teardown_func):
-+    def wrapper(func):
-+        def wrapped(*args, **kwargs):
-+            setup_func()
-+            func(*args, **kwargs)
-+            teardown_func()
-+
-+        return wrapped
-+    return wrapper
-+
-+
- @with_setup(clear_data, clear_data)
- def test_mbtiles_to_disk():
-     mbtiles_to_disk('test/data/one_tile.mbtiles', 'test/output')
diff --git a/pkgs/by-name/mb/mbutil/migrate_to_pytest.patch b/pkgs/by-name/mb/mbutil/migrate_to_pytest.patch
new file mode 100644
index 000000000000..dd47f777b928
--- /dev/null
+++ b/pkgs/by-name/mb/mbutil/migrate_to_pytest.patch
@@ -0,0 +1,30 @@
+diff --git a/test/test.py b/test/test.py
+index e02e259..1452fda 100644
+--- a/test/test.py
++++ b/test/test.py
+@@ -1,13 +1,24 @@
+ import os, shutil
+ import sys
+ import json
+-from nose import with_setup
+ from mbutil import mbtiles_to_disk, disk_to_mbtiles
+ 
+ def clear_data():
+     try: shutil.rmtree('test/output')
+     except Exception: pass
+ 
++
++def with_setup(setup_func, teardown_func):
++    def wrapper(func):
++        def wrapped(*args, **kwargs):
++            setup_func()
++            func(*args, **kwargs)
++            teardown_func()
++
++        return wrapped
++    return wrapper
++
++
+ @with_setup(clear_data, clear_data)
+ def test_mbtiles_to_disk():
+     mbtiles_to_disk('test/data/one_tile.mbtiles', 'test/output')
diff --git a/pkgs/by-name/mb/mbutil/package.nix b/pkgs/by-name/mb/mbutil/package.nix
new file mode 100644
index 000000000000..704d52a382b9
--- /dev/null
+++ b/pkgs/by-name/mb/mbutil/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mbutil";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mapbox";
+    repo = "mbutil";
+    tag = "v${version}";
+    hash = "sha256-vxAF49NluEI/cZMUv1dlQBpUh1jfZ6KUVkYAmFAWphk=";
+  };
+
+  patches = [ ./migrate_to_pytest.patch ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+  enabledTestPaths = [ "test/test.py" ];
+  disabledTests = [
+    # sqlite3.OperationalError: database is locked
+    "test_utf8grid_disk_to_mbtiles"
+  ];
+
+  meta = {
+    description = "Importer and exporter for MBTiles";
+    mainProgram = "mb-util";
+    homepage = "https://github.com/mapbox/mbutil";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a8afd246a4e..feb82f0c88ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2991,8 +2991,6 @@ with pkgs;
 
   marimo = with python3Packages; toPythonApplication marimo;
 
-  mbutil = python310Packages.callPackage ../applications/misc/mbutil { };
-
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
   miniupnpd = callPackage ../tools/networking/miniupnpd { };
