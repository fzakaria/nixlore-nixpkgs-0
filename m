From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] python: fix environment prefix tests for Python 3.14
Date: Mon, 12 Oct 2026 05:03:08 +0000
Message-ID: <573073.patch.dc361f003967@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/dc361f003967eba2fef0ac5304926383ca42361f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 reports the active environment prefix through sysconfig.
Compare against the original interpreter path directly.

Assisted-by: Codex, GPT-6-Astra xhigh
---
 pkgs/development/interpreters/python/tests.nix             | 1 +
 .../python/tests/test_environments/test_python.py          | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index ef4d80121352..863669e70e76 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -104,6 +104,7 @@ let
           (
             {
               inherit (python) pythonVersion;
+              pythonPrefix = python;
             }
             // attrs
           )
diff --git a/pkgs/development/interpreters/python/tests/test_environments/test_python.py b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
index 0302ae1a6f0b..1c1914557f43 100644
--- a/pkgs/development/interpreters/python/tests/test_environments/test_python.py
+++ b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
@@ -8,7 +8,6 @@ that would interfere with the tests.
 
 import platform
 import sys
-import sysconfig
 import unittest
 import site
 
@@ -16,6 +15,7 @@ import site
 ENV = "@environment@"
 INTERPRETER = "@interpreter@"
 PYTHON_VERSION = "@pythonVersion@"
+PYTHON_PREFIX = "@pythonPrefix@"
 
 IS_VIRTUALENV = @is_virtualenv@
 IS_VENV = @is_venv@
@@ -43,10 +43,11 @@ class TestCasePython(unittest.TestCase):
             self.assertNotEqual(sys.prefix, sys.base_prefix)
         else:
             self.assertEqual(sys.prefix, sys.base_prefix)
+
         if IS_NIXENV:
-            self.assertNotEqual(sys.base_prefix, sysconfig.get_config_var('prefix'))
+            self.assertNotEqual(sys.base_prefix, PYTHON_PREFIX)
         else:
-            self.assertEqual(sys.base_prefix, sysconfig.get_config_var('prefix'))
+            self.assertEqual(sys.base_prefix, PYTHON_PREFIX)
 
     @unittest.skipIf(sys.version_info.major==3, "sys.real_prefix is only set by virtualenv in case of Python 2.")
     def test_real_prefix(self):
