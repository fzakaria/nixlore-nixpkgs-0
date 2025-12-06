From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "cpython: fix gh-142218 on 3.13.10 and 3.14.1"
Date: Sat, 06 Dec 2025 13:20:24 +0000
Message-ID: <468416.patch.fab0107268cb@nixpkgs.nixlore.dev>
In-Reply-To: <468416@nixpkgs.nixlore.dev>
References: <468416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468416/commits/fab0107268cb35241f4c0ae70d81c36b849d0fbe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ae4f7fd1e9478b043606132b87c22c13198eb037.

Fixed in 3.13.11 and 3.14.2 and as such obsoleted.

(cherry picked from commit d7040cdaeea01c906d3fcb91489cd35b71abfaf8)
---
 .../python/cpython/3.13/gh-142218.patch       | 66 ------------------
 .../python/cpython/3.14/gh-142218.patch       | 69 -------------------
 .../interpreters/python/cpython/default.nix   |  4 --
 3 files changed, 139 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/cpython/3.13/gh-142218.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/3.14/gh-142218.patch

diff --git a/pkgs/development/interpreters/python/cpython/3.13/gh-142218.patch b/pkgs/development/interpreters/python/cpython/3.13/gh-142218.patch
deleted file mode 100644
index 2a8aaf9aeaa7..000000000000
--- a/pkgs/development/interpreters/python/cpython/3.13/gh-142218.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From 1a75c0fb054db6910fc2b74c99911329b80e25b5 Mon Sep 17 00:00:00 2001
-From: Sam Gross <colesbury@gmail.com>
-Date: Thu, 4 Dec 2025 02:46:24 -0500
-Subject: [PATCH] [3.13] gh-142218: Fix split table dictionary crash
- (gh-142229) (gh-142245)
-
-This fixes a regression introduced in gh-140558. The interpreter would
-crash if we inserted a non `str` key into a split table that matches an
-existing key.
-(cherry picked from commit 547d8daf780646e2800bec598ed32085817c8606)
----
- Lib/test/test_dict.py                                  |  8 ++++++++
- .../2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst     |  2 ++
- Objects/dictobject.c                                   | 10 +++++++---
- 3 files changed, 17 insertions(+), 3 deletions(-)
- create mode 100644 Misc/NEWS.d/next/Core and Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst
-
-diff --git a/Lib/test/test_dict.py b/Lib/test/test_dict.py
-index 5c3889550953dd..c7b6f64b53b42f 100644
---- a/Lib/test/test_dict.py
-+++ b/Lib/test/test_dict.py
-@@ -1674,6 +1674,14 @@ def __eq__(self, other):
- 
-         self.assertEqual(len(d), 1)
- 
-+    def test_split_table_update_with_str_subclass(self):
-+        class MyStr(str): pass
-+        class MyClass: pass
-+        obj = MyClass()
-+        obj.attr = 1
-+        obj.__dict__[MyStr('attr')] = 2
-+        self.assertEqual(obj.attr, 2)
-+
- 
- class CAPITest(unittest.TestCase):
- 
-diff --git a/Misc/NEWS.d/next/Core and Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst b/Misc/NEWS.d/next/Core and Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst
-new file mode 100644
-index 00000000000000..a8ce0fc65267d5
---- /dev/null
-+++ b/Misc/NEWS.d/next/Core and Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst	
-@@ -0,0 +1,2 @@
-+Fix crash when inserting into a split table dictionary with a non
-+:class:`str` key that matches an existing key.
-diff --git a/Objects/dictobject.c b/Objects/dictobject.c
-index 4a88e08d1da52e..c987af31c45dd1 100644
---- a/Objects/dictobject.c
-+++ b/Objects/dictobject.c
-@@ -1873,10 +1873,14 @@ insertdict(PyInterpreterState *interp, PyDictObject *mp,
-         uint64_t new_version = _PyDict_NotifyEvent(
-                 interp, PyDict_EVENT_MODIFIED, mp, key, value);
-         assert(old_value != NULL);
--        assert(!_PyDict_HasSplitTable(mp));
-         if (DK_IS_UNICODE(mp->ma_keys)) {
--            PyDictUnicodeEntry *ep = &DK_UNICODE_ENTRIES(mp->ma_keys)[ix];
--            STORE_VALUE(ep, value);
-+            if (_PyDict_HasSplitTable(mp)) {
-+                STORE_SPLIT_VALUE(mp, ix, value);
-+            }
-+            else {
-+                PyDictUnicodeEntry *ep = &DK_UNICODE_ENTRIES(mp->ma_keys)[ix];
-+                STORE_VALUE(ep, value);
-+            }
-         }
-         else {
-             PyDictKeyEntry *ep = &DK_ENTRIES(mp->ma_keys)[ix];
diff --git a/pkgs/development/interpreters/python/cpython/3.14/gh-142218.patch b/pkgs/development/interpreters/python/cpython/3.14/gh-142218.patch
deleted file mode 100644
index 347ba638c153..000000000000
--- a/pkgs/development/interpreters/python/cpython/3.14/gh-142218.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-From 319c6a2ae1ea033d5aea09a43acbc8d451764869 Mon Sep 17 00:00:00 2001
-From: "Miss Islington (bot)"
- <31488909+miss-islington@users.noreply.github.com>
-Date: Thu, 4 Dec 2025 01:03:18 +0100
-Subject: [PATCH] [3.14] gh-142218: Fix split table dictionary crash
- (gh-142229) (gh-142244)
-
-This fixes a regression introduced in gh-140558. The interpreter would
-crash if we inserted a non `str` key into a split table that matches an
-existing key.
-(cherry picked from commit 547d8daf780646e2800bec598ed32085817c8606)
-
-Co-authored-by: Sam Gross <colesbury@gmail.com>
----
- Lib/test/test_dict.py                                  |  8 ++++++++
- .../2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst     |  2 ++
- Objects/dictobject.c                                   | 10 +++++++---
- 3 files changed, 17 insertions(+), 3 deletions(-)
- create mode 100644 Misc/NEWS.d/next/Core_and_Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst
-
-diff --git a/Lib/test/test_dict.py b/Lib/test/test_dict.py
-index 2e6c2bbdf19409..665b3e843dd3a5 100644
---- a/Lib/test/test_dict.py
-+++ b/Lib/test/test_dict.py
-@@ -1621,6 +1621,14 @@ def __eq__(self, other):
- 
-         self.assertEqual(len(d), 1)
- 
-+    def test_split_table_update_with_str_subclass(self):
-+        class MyStr(str): pass
-+        class MyClass: pass
-+        obj = MyClass()
-+        obj.attr = 1
-+        obj.__dict__[MyStr('attr')] = 2
-+        self.assertEqual(obj.attr, 2)
-+
- 
- class CAPITest(unittest.TestCase):
- 
-diff --git a/Misc/NEWS.d/next/Core_and_Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst b/Misc/NEWS.d/next/Core_and_Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst
-new file mode 100644
-index 00000000000000..a8ce0fc65267d5
---- /dev/null
-+++ b/Misc/NEWS.d/next/Core_and_Builtins/2025-12-03-11-03-35.gh-issue-142218.44Fq_J.rst
-@@ -0,0 +1,2 @@
-+Fix crash when inserting into a split table dictionary with a non
-+:class:`str` key that matches an existing key.
-diff --git a/Objects/dictobject.c b/Objects/dictobject.c
-index 1b4640f9649569..0eb00410cf41eb 100644
---- a/Objects/dictobject.c
-+++ b/Objects/dictobject.c
-@@ -1863,10 +1863,14 @@ insertdict(PyInterpreterState *interp, PyDictObject *mp,
-     if (old_value != value) {
-         _PyDict_NotifyEvent(interp, PyDict_EVENT_MODIFIED, mp, key, value);
-         assert(old_value != NULL);
--        assert(!_PyDict_HasSplitTable(mp));
-         if (DK_IS_UNICODE(mp->ma_keys)) {
--            PyDictUnicodeEntry *ep = &DK_UNICODE_ENTRIES(mp->ma_keys)[ix];
--            STORE_VALUE(ep, value);
-+            if (_PyDict_HasSplitTable(mp)) {
-+                STORE_SPLIT_VALUE(mp, ix, value);
-+            }
-+            else {
-+                PyDictUnicodeEntry *ep = &DK_UNICODE_ENTRIES(mp->ma_keys)[ix];
-+                STORE_VALUE(ep, value);
-+            }
-         }
-         else {
-             PyDictKeyEntry *ep = &DK_ENTRIES(mp->ma_keys)[ix];
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 3e8246250b5a..32a636d8a9ff 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -399,10 +399,6 @@ stdenv.mkDerivation (finalAttrs: {
     # backport fix for https://github.com/python/cpython/issues/95855
     ./platform-triplet-detection.patch
   ]
-  ++ optionals (version == "3.13.10" || version == "3.14.1") [
-    # https://github.com/python/cpython/issues/142218
-    ./${lib.versions.majorMinor version}/gh-142218.patch
-  ]
   ++ optionals (version == "3.14.1") [
     # https://github.com/python/cpython/issues/142214
     ./3.14/gh-142214.patch
