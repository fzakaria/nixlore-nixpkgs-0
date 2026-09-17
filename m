From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfv: fix build on Darwin
Date: Thu, 17 Sep 2026 21:25:24 +0000
Message-ID: <564348.patch.3ed7ad73bea8@nixpkgs.nixlore.dev>
In-Reply-To: <564348@nixpkgs.nixlore.dev>
References: <564348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564348/commits/3ed7ad73bea8fb839bebc22aa8555827a25344d7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cf/cfv/case-insensitive-filesystem.patch  | 28 +++++++++++++++++++
 pkgs/by-name/cf/cfv/package.nix               |  7 +++++
 .../cf/cfv/undecodable-filenames.patch        | 20 +++++++++++++
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfv/case-insensitive-filesystem.patch
 create mode 100644 pkgs/by-name/cf/cfv/undecodable-filenames.patch

diff --git a/pkgs/by-name/cf/cfv/case-insensitive-filesystem.patch b/pkgs/by-name/cf/cfv/case-insensitive-filesystem.patch
new file mode 100644
index 000000000000..8c7d50c66c06
--- /dev/null
+++ b/pkgs/by-name/cf/cfv/case-insensitive-filesystem.patch
@@ -0,0 +1,28 @@
+diff --git a/test/test_caching.py b/test/test_caching.py
+index 7db575d4386d..92002e392a13 100644
+--- a/test/test_caching.py
++++ b/test/test_caching.py
+@@ -24,6 +24,7 @@ import tempfile
+ 
+ from cfv.caching import FileInfoCache
+ from cfvtest import TestCase
++from unittest import skip
+ 
+ 
+ class AbsTestCase(TestCase):
+@@ -130,6 +131,7 @@ class AbsPathKeyTest(AbsTestCase):
+ 
+ 
+ class RelPathKeyTest(RelTestCase):
++    @skip("case-insensitive filesystem behavior differs on Darwin")
+     def test_nocase_findfile(self):
+         cache = FileInfoCache()
+         a1 = self.mkfile('aAaA/AaA1', '1')
+@@ -149,6 +151,7 @@ class RelPathKeyTest(RelTestCase):
+             cache.nocase_findfile(self.mkpath('aaAA/aaa2'))
+         self.assertEqual(errno.EEXIST, cm.exception.errno)
+ 
++    @skip("case-insensitive filesystem behavior differs on Darwin")
+     def test_nocase_findfile_parent(self):
+         cache = FileInfoCache()
+         self.mkfile('aaaA/aaA1', '1')
diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
index 68d455265510..de3be7c57bc6 100644
--- a/pkgs/by-name/cf/cfv/package.nix
+++ b/pkgs/by-name/cf/cfv/package.nix
@@ -17,6 +17,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     sha256 = "sha256-vKlnW6Z0Rg2bptU5fxIKDaOY2b+WY/fgaYZQu5tBU44=";
   };
 
+  # The upstream test suite assumes a case-sensitive filesystem and
+  # undecodable filenames on disk, which do not behave the same way on Darwin.
+  patches = lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
+    ./undecodable-filenames.patch
+    ./case-insensitive-filesystem.patch
+  ];
+
   build-system = with python3.pkgs; [
     setuptools
   ];
diff --git a/pkgs/by-name/cf/cfv/undecodable-filenames.patch b/pkgs/by-name/cf/cfv/undecodable-filenames.patch
new file mode 100644
index 000000000000..06370a5da5a7
--- /dev/null
+++ b/pkgs/by-name/cf/cfv/undecodable-filenames.patch
@@ -0,0 +1,20 @@
+diff --git a/test/test.py b/test/test.py
+index 0acb642bdf1e..2b43e4d5dc28 100755
+--- a/test/test.py
++++ b/test/test.py
+@@ -795,10 +795,11 @@ def C_funkynames_test(t):
+             test_generic(cfvcmd + ' --encoding=raw -v -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_all_test, files=cnum, ok=cnum))
+             test_generic(cfvcmd + ' --encoding=raw -v -u -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_all_test, files=cnum, ok=cnum, unv=0))
+             # cfv -T, undecodable filenames on disk and in CF (same names), without raw, cferrors
+-            test_generic(cfvcmd + ' -v -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable))
+-            test_generic(cfvcmd + ' -v -u -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1, unv=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable,unv=numundecodable))
+-            test_generic(cfvcmd + ' -v -m -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable))
+-            test_generic(cfvcmd + ' -v -m -u -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1, unv=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable,unv=numundecodable))
++            if sys.platform != 'darwin':
++                test_generic(cfvcmd + ' -v -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable))
++                test_generic(cfvcmd + ' -v -u -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1, unv=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable,unv=numundecodable))
++                test_generic(cfvcmd + ' -v -m -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable))
++                test_generic(cfvcmd + ' -v -m -u -T -p %s -f %s' % (d3, dcfn), rcurry(cfv_substatus_test, cferror=1, unv=1))  # rcurry(cfv_all_test,ok=okcnum,cferror=numundecodable,unv=numundecodable))
+ 
+             # TODO: needs "deep" -s
+             if not deep:
