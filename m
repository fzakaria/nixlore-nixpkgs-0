From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: fix nixenv test
Date: Fri, 31 Oct 2025 01:17:21 +0000
Message-ID: <457133.patch.14fe4b34deba@nixpkgs.nixlore.dev>
In-Reply-To: <457133@nixpkgs.nixlore.dev>
References: <457133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457133/commits/14fe4b34deba94cfc51f1f35546c67754c19cb56
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/tests/test_environments/test_python.py          | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/tests/test_environments/test_python.py b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
index 80713418a046..0302ae1a6f0b 100644
--- a/pkgs/development/interpreters/python/tests/test_environments/test_python.py
+++ b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
@@ -8,6 +8,7 @@ that would interfere with the tests.
 
 import platform
 import sys
+import sysconfig
 import unittest
 import site
 
@@ -38,10 +39,14 @@ class TestCasePython(unittest.TestCase):
 
     @unittest.skipIf(IS_PYPY or sys.version_info.major==2, "Python 2 does not have base_prefix")
     def test_base_prefix(self):
-        if IS_VENV or IS_NIXENV or IS_VIRTUALENV:
+        if IS_VENV or IS_VIRTUALENV:
             self.assertNotEqual(sys.prefix, sys.base_prefix)
         else:
             self.assertEqual(sys.prefix, sys.base_prefix)
+        if IS_NIXENV:
+            self.assertNotEqual(sys.base_prefix, sysconfig.get_config_var('prefix'))
+        else:
+            self.assertEqual(sys.base_prefix, sysconfig.get_config_var('prefix'))
 
     @unittest.skipIf(sys.version_info.major==3, "sys.real_prefix is only set by virtualenv in case of Python 2.")
     def test_real_prefix(self):
