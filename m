From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.gst-python: fixup after updating
Date: Sat, 21 Mar 2026 08:46:12 +0000
Message-ID: <501888.patch.b686a1fda7a7@nixpkgs.nixlore.dev>
In-Reply-To: <501888@nixpkgs.nixlore.dev>
References: <501888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501888/commits/b686a1fda7a7fddb2cb66535336938c6986ee805
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One patch was applied already; the other needed to change.

(cherry picked from commit b6c0061b8ec0713f4395d445bb94d742e7c9b182)
---
 .../python-modules/gst-python/default.nix     | 17 ++-----
 .../skip-failing-test-not-initialized.patch   | 50 -------------------
 2 files changed, 5 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 96ccc5f95b4c..abbc71377cea 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -35,18 +35,11 @@ buildPythonPackage rec {
     hash = "sha256-ETFrp2m1bSbYsUZMcZipkkyurkgTT321kXH68ac9xDY=";
   };
 
-  patches = [
-    # Fix segfault with PyGObject>=3.52.0
-    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/8653
-    (fetchpatch {
-      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/69bba61e548c7a63bc18137e63e41489a7de9d36.patch";
-      stripLen = 2;
-      hash = "sha256-BfWPc8dsB09KiEm9bNT8e+jH76jiDefQlEhhLJoq7tI=";
-    })
-
-    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
-    ./skip-failing-test-not-initialized.patch
-  ];
+  # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
+  postPatch = ''
+    substituteInPlace testsuite/meson.build \
+      --replace-fail "['gstinit', 'test_gst_init.py']," ""
+  '';
 
   # Python 2.x is not supported.
   disabled = !isPy3k;
diff --git a/pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch b/pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch
deleted file mode 100644
index 169c85a0802c..000000000000
--- a/pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-diff --git a/testsuite/test_gst.py b/testsuite/test_gst.py
-index 2111b968..fd8a4627 100644
---- a/testsuite/test_gst.py
-+++ b/testsuite/test_gst.py
-@@ -38,45 +38,6 @@ class TimeArgsTest(TestCase):
-         self.assertEqual(Gst.TIME_ARGS(Gst.SECOND), '0:00:01.000000000')
- 
- 
--class TestNotInitialized(TestCase):
--    def testNotInitialized(self):
--        if sys.version_info >= (3, 0):
--            assert_type = Gst.NotInitialized
--        else:
--            assert_type = TypeError
--
--        with self.assertRaises(assert_type):
--            Gst.Caps.from_string("audio/x-raw")
--
--        with self.assertRaises(assert_type):
--            Gst.Structure.from_string("audio/x-raw")
--
--        with self.assertRaises(assert_type):
--            Gst.ElementFactory.make("identity", None)
--
--    def testNotDeinitialized(self):
--        Gst.init(None)
--
--        assert(Gst.Caps.from_string("audio/x-raw"))
--        assert(Gst.Structure.from_string("audio/x-raw"))
--        assert(Gst.ElementFactory.make("identity", None))
--
--        Gst.deinit()
--        if sys.version_info >= (3, 0):
--            assert_type = Gst.NotInitialized
--        else:
--            assert_type = TypeError
--
--        with self.assertRaises(assert_type):
--            Gst.Caps.from_string("audio/x-raw")
--
--        with self.assertRaises(assert_type):
--            Gst.Structure.from_string("audio/x-raw")
--
--        with self.assertRaises(assert_type):
--            Gst.ElementFactory.make("identity", None)
--
--
- class TestStructure(TestCase):
- 
-     def test_new(self):
