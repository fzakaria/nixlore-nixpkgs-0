From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django_5: reorganize patches
Date: Wed, 04 Feb 2026 23:02:42 +0000
Message-ID: <487069.patch.1ae92ddf231d@nixpkgs.nixlore.dev>
In-Reply-To: <487069@nixpkgs.nixlore.dev>
References: <487069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487069/commits/1ae92ddf231d42042f9acaeb3569a0a95e26b33c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26aef4457660f0ee08276632b087d3cf2de11afb)
---
 .../django/5.2/disable-failing-test.patch     | 21 +++++++++++++++
 .../python-modules/django/5.2/gdal.patch      | 26 +++++++++++++++++++
 .../django/5.2/pythonpath.patch               | 12 +++++++++
 .../python-modules/django/5.2/zoneinfo.patch  | 13 ++++++++++
 .../development/python-modules/django/5_2.nix |  7 ++---
 .../django_5_disable_failing_tests.patch      | 21 ---------------
 .../django/django_5_set_geos_gdal_lib.patch   | 26 -------------------
 .../django/django_5_set_zoneinfo_dir.patch    | 13 ----------
 .../django/django_5_tests_pythonpath.patch    | 12 ---------
 9 files changed, 76 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/development/python-modules/django/5.2/disable-failing-test.patch
 create mode 100644 pkgs/development/python-modules/django/5.2/gdal.patch
 create mode 100644 pkgs/development/python-modules/django/5.2/pythonpath.patch
 create mode 100644 pkgs/development/python-modules/django/5.2/zoneinfo.patch
 delete mode 100644 pkgs/development/python-modules/django/django_5_disable_failing_tests.patch
 delete mode 100644 pkgs/development/python-modules/django/django_5_set_geos_gdal_lib.patch
 delete mode 100644 pkgs/development/python-modules/django/django_5_set_zoneinfo_dir.patch
 delete mode 100644 pkgs/development/python-modules/django/django_5_tests_pythonpath.patch

diff --git a/pkgs/development/python-modules/django/5.2/disable-failing-test.patch b/pkgs/development/python-modules/django/5.2/disable-failing-test.patch
new file mode 100644
index 000000000000..dd4b3f6ac72a
--- /dev/null
+++ b/pkgs/development/python-modules/django/5.2/disable-failing-test.patch
@@ -0,0 +1,21 @@
+diff --git a/tests/settings_tests/tests.py b/tests/settings_tests/tests.py
+index b204487..243f060 100644
+--- a/tests/settings_tests/tests.py
++++ b/tests/settings_tests/tests.py
+@@ -2,7 +2,7 @@ import os
+ import sys
+ import unittest
+ from types import ModuleType, SimpleNamespace
+-from unittest import mock
++from unittest import mock, skip
+ 
+ from django.conf import ENVIRONMENT_VARIABLE, LazySettings, Settings, settings
+ from django.core.exceptions import ImproperlyConfigured
+@@ -335,6 +335,7 @@ class SettingsTests(SimpleTestCase):
+             getattr(s, "foo")
+ 
+     @requires_tz_support
++    @skip("Assertion fails, exception does not get raised")
+     @mock.patch("django.conf.global_settings.TIME_ZONE", "test")
+     def test_incorrect_timezone(self):
+         with self.assertRaisesMessage(ValueError, "Incorrect timezone setting: test"):
diff --git a/pkgs/development/python-modules/django/5.2/gdal.patch b/pkgs/development/python-modules/django/5.2/gdal.patch
new file mode 100644
index 000000000000..c1fdcdc4e92e
--- /dev/null
+++ b/pkgs/development/python-modules/django/5.2/gdal.patch
@@ -0,0 +1,26 @@
+diff --git a/django/contrib/gis/gdal/libgdal.py b/django/contrib/gis/gdal/libgdal.py
+index 30cba0f..5afc031 100644
+--- a/django/contrib/gis/gdal/libgdal.py
++++ b/django/contrib/gis/gdal/libgdal.py
+@@ -15,7 +15,7 @@ try:
+ 
+     lib_path = settings.GDAL_LIBRARY_PATH
+ except (AttributeError, ImportError, ImproperlyConfigured, OSError):
+-    lib_path = None
++    lib_path = "@gdal@/lib/libgdal@extension@"
+ 
+ if lib_path:
+     lib_names = None
+diff --git a/django/contrib/gis/geos/libgeos.py b/django/contrib/gis/geos/libgeos.py
+index 1121b4f..f14ea2f 100644
+--- a/django/contrib/gis/geos/libgeos.py
++++ b/django/contrib/gis/geos/libgeos.py
+@@ -25,7 +25,7 @@ def load_geos():
+ 
+         lib_path = settings.GEOS_LIBRARY_PATH
+     except (AttributeError, ImportError, ImproperlyConfigured, OSError):
+-        lib_path = None
++        lib_path = "@geos@/lib/libgeos_c@extension@"
+ 
+     # Setting the appropriate names for the GEOS-C library.
+     if lib_path:
diff --git a/pkgs/development/python-modules/django/5.2/pythonpath.patch b/pkgs/development/python-modules/django/5.2/pythonpath.patch
new file mode 100644
index 000000000000..8355d267a73f
--- /dev/null
+++ b/pkgs/development/python-modules/django/5.2/pythonpath.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/admin_scripts/tests.py b/tests/admin_scripts/tests.py
+index 7f39d7f..b5b0ae7 100644
+--- a/tests/admin_scripts/tests.py
++++ b/tests/admin_scripts/tests.py
+@@ -126,6 +126,7 @@ class AdminScriptTestCase(SimpleTestCase):
+             del test_environ["DJANGO_SETTINGS_MODULE"]
+         python_path = [base_dir, django_dir, tests_dir]
+         python_path.extend(ext_backend_base_dirs)
++        python_path.extend(sys.path)
+         test_environ["PYTHONPATH"] = os.pathsep.join(python_path)
+         test_environ["PYTHONWARNINGS"] = ""
+ 
diff --git a/pkgs/development/python-modules/django/5.2/zoneinfo.patch b/pkgs/development/python-modules/django/5.2/zoneinfo.patch
new file mode 100644
index 000000000000..166cc56281cf
--- /dev/null
+++ b/pkgs/development/python-modules/django/5.2/zoneinfo.patch
@@ -0,0 +1,13 @@
+diff --git a/django/conf/__init__.py b/django/conf/__init__.py
+index 22f1eab..3a752d1 100644
+--- a/django/conf/__init__.py
++++ b/django/conf/__init__.py
+@@ -208,7 +208,7 @@ class Settings:
+         if hasattr(time, "tzset") and self.TIME_ZONE:
+             # When we can, attempt to validate the timezone. If we can't find
+             # this file, no check happens and it's harmless.
+-            zoneinfo_root = Path("/usr/share/zoneinfo")
++            zoneinfo_root = Path("@zoneinfo@")
+             zone_info_file = zoneinfo_root.joinpath(*self.TIME_ZONE.split("/"))
+             if zoneinfo_root.exists() and not zone_info_file.exists():
+                 raise ValueError("Incorrect timezone setting: %s" % self.TIME_ZONE)
diff --git a/pkgs/development/python-modules/django/5_2.nix b/pkgs/development/python-modules/django/5_2.nix
index 699678257061..4f4f1d8b6de2 100644
--- a/pkgs/development/python-modules/django/5_2.nix
+++ b/pkgs/development/python-modules/django/5_2.nix
@@ -56,11 +56,11 @@ buildPythonPackage rec {
   };
 
   patches = [
-    (replaceVars ./django_5_set_zoneinfo_dir.patch {
+    (replaceVars ./5.2/zoneinfo.patch {
       zoneinfo = tzdata + "/share/zoneinfo";
     })
     # prevent tests from messing with our pythonpath
-    ./django_5_tests_pythonpath.patch
+    ./5.2/pythonpath.patch
     # disable test that expects timezone issues
     ./django_5_disable_failing_tests.patch
 
@@ -75,9 +75,10 @@ buildPythonPackage rec {
       url = "https://github.com/django/django/commit/9cc231e8243091519f5d627cd02ee40bbb853ced.patch";
       hash = "sha256-/aimmqxurMCCntraxOtybEq8qNgZgQWLD5Gxs/3pkIU=";
     })
+    ./5.2/disable-failing-test.patch
   ]
   ++ lib.optionals withGdal [
-    (replaceVars ./django_5_set_geos_gdal_lib.patch {
+    (replaceVars ./5.2/gdal.patch {
       geos = geos;
       gdal = gdal;
       extension = stdenv.hostPlatform.extensions.sharedLibrary;
diff --git a/pkgs/development/python-modules/django/django_5_disable_failing_tests.patch b/pkgs/development/python-modules/django/django_5_disable_failing_tests.patch
deleted file mode 100644
index dd4b3f6ac72a..000000000000
--- a/pkgs/development/python-modules/django/django_5_disable_failing_tests.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/tests/settings_tests/tests.py b/tests/settings_tests/tests.py
-index b204487..243f060 100644
---- a/tests/settings_tests/tests.py
-+++ b/tests/settings_tests/tests.py
-@@ -2,7 +2,7 @@ import os
- import sys
- import unittest
- from types import ModuleType, SimpleNamespace
--from unittest import mock
-+from unittest import mock, skip
- 
- from django.conf import ENVIRONMENT_VARIABLE, LazySettings, Settings, settings
- from django.core.exceptions import ImproperlyConfigured
-@@ -335,6 +335,7 @@ class SettingsTests(SimpleTestCase):
-             getattr(s, "foo")
- 
-     @requires_tz_support
-+    @skip("Assertion fails, exception does not get raised")
-     @mock.patch("django.conf.global_settings.TIME_ZONE", "test")
-     def test_incorrect_timezone(self):
-         with self.assertRaisesMessage(ValueError, "Incorrect timezone setting: test"):
diff --git a/pkgs/development/python-modules/django/django_5_set_geos_gdal_lib.patch b/pkgs/development/python-modules/django/django_5_set_geos_gdal_lib.patch
deleted file mode 100644
index c1fdcdc4e92e..000000000000
--- a/pkgs/development/python-modules/django/django_5_set_geos_gdal_lib.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/django/contrib/gis/gdal/libgdal.py b/django/contrib/gis/gdal/libgdal.py
-index 30cba0f..5afc031 100644
---- a/django/contrib/gis/gdal/libgdal.py
-+++ b/django/contrib/gis/gdal/libgdal.py
-@@ -15,7 +15,7 @@ try:
- 
-     lib_path = settings.GDAL_LIBRARY_PATH
- except (AttributeError, ImportError, ImproperlyConfigured, OSError):
--    lib_path = None
-+    lib_path = "@gdal@/lib/libgdal@extension@"
- 
- if lib_path:
-     lib_names = None
-diff --git a/django/contrib/gis/geos/libgeos.py b/django/contrib/gis/geos/libgeos.py
-index 1121b4f..f14ea2f 100644
---- a/django/contrib/gis/geos/libgeos.py
-+++ b/django/contrib/gis/geos/libgeos.py
-@@ -25,7 +25,7 @@ def load_geos():
- 
-         lib_path = settings.GEOS_LIBRARY_PATH
-     except (AttributeError, ImportError, ImproperlyConfigured, OSError):
--        lib_path = None
-+        lib_path = "@geos@/lib/libgeos_c@extension@"
- 
-     # Setting the appropriate names for the GEOS-C library.
-     if lib_path:
diff --git a/pkgs/development/python-modules/django/django_5_set_zoneinfo_dir.patch b/pkgs/development/python-modules/django/django_5_set_zoneinfo_dir.patch
deleted file mode 100644
index 166cc56281cf..000000000000
--- a/pkgs/development/python-modules/django/django_5_set_zoneinfo_dir.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/django/conf/__init__.py b/django/conf/__init__.py
-index 22f1eab..3a752d1 100644
---- a/django/conf/__init__.py
-+++ b/django/conf/__init__.py
-@@ -208,7 +208,7 @@ class Settings:
-         if hasattr(time, "tzset") and self.TIME_ZONE:
-             # When we can, attempt to validate the timezone. If we can't find
-             # this file, no check happens and it's harmless.
--            zoneinfo_root = Path("/usr/share/zoneinfo")
-+            zoneinfo_root = Path("@zoneinfo@")
-             zone_info_file = zoneinfo_root.joinpath(*self.TIME_ZONE.split("/"))
-             if zoneinfo_root.exists() and not zone_info_file.exists():
-                 raise ValueError("Incorrect timezone setting: %s" % self.TIME_ZONE)
diff --git a/pkgs/development/python-modules/django/django_5_tests_pythonpath.patch b/pkgs/development/python-modules/django/django_5_tests_pythonpath.patch
deleted file mode 100644
index 8355d267a73f..000000000000
--- a/pkgs/development/python-modules/django/django_5_tests_pythonpath.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tests/admin_scripts/tests.py b/tests/admin_scripts/tests.py
-index 7f39d7f..b5b0ae7 100644
---- a/tests/admin_scripts/tests.py
-+++ b/tests/admin_scripts/tests.py
-@@ -126,6 +126,7 @@ class AdminScriptTestCase(SimpleTestCase):
-             del test_environ["DJANGO_SETTINGS_MODULE"]
-         python_path = [base_dir, django_dir, tests_dir]
-         python_path.extend(ext_backend_base_dirs)
-+        python_path.extend(sys.path)
-         test_environ["PYTHONPATH"] = os.pathsep.join(python_path)
-         test_environ["PYTHONWARNINGS"] = ""
- 
