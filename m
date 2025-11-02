From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3.pkgs.gst-python: Disable TestNotInitialized test
Date: Sun, 02 Nov 2025 20:05:42 +0000
Message-ID: <457894.patch.9d225a563992@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/9d225a563992deec867d9f578f4db8ae457ef4c6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
---
 .../python-modules/gst-python/default.nix     |  3 ++
 .../skip-failing-test-not-initialized.patch   | 50 +++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index be3bbbc83125..1ac7962800a6 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -43,6 +43,9 @@ buildPythonPackage rec {
       stripLen = 2;
       hash = "sha256-BfWPc8dsB09KiEm9bNT8e+jH76jiDefQlEhhLJoq7tI=";
     })
+
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
+    ./skip-failing-test-not-initialized.patch
   ];
 
   # Python 2.x is not supported.
diff --git a/pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch b/pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch
new file mode 100644
index 000000000000..169c85a0802c
--- /dev/null
+++ b/pkgs/development/python-modules/gst-python/skip-failing-test-not-initialized.patch
@@ -0,0 +1,50 @@
+diff --git a/testsuite/test_gst.py b/testsuite/test_gst.py
+index 2111b968..fd8a4627 100644
+--- a/testsuite/test_gst.py
++++ b/testsuite/test_gst.py
+@@ -38,45 +38,6 @@ class TimeArgsTest(TestCase):
+         self.assertEqual(Gst.TIME_ARGS(Gst.SECOND), '0:00:01.000000000')
+ 
+ 
+-class TestNotInitialized(TestCase):
+-    def testNotInitialized(self):
+-        if sys.version_info >= (3, 0):
+-            assert_type = Gst.NotInitialized
+-        else:
+-            assert_type = TypeError
+-
+-        with self.assertRaises(assert_type):
+-            Gst.Caps.from_string("audio/x-raw")
+-
+-        with self.assertRaises(assert_type):
+-            Gst.Structure.from_string("audio/x-raw")
+-
+-        with self.assertRaises(assert_type):
+-            Gst.ElementFactory.make("identity", None)
+-
+-    def testNotDeinitialized(self):
+-        Gst.init(None)
+-
+-        assert(Gst.Caps.from_string("audio/x-raw"))
+-        assert(Gst.Structure.from_string("audio/x-raw"))
+-        assert(Gst.ElementFactory.make("identity", None))
+-
+-        Gst.deinit()
+-        if sys.version_info >= (3, 0):
+-            assert_type = Gst.NotInitialized
+-        else:
+-            assert_type = TypeError
+-
+-        with self.assertRaises(assert_type):
+-            Gst.Caps.from_string("audio/x-raw")
+-
+-        with self.assertRaises(assert_type):
+-            Gst.Structure.from_string("audio/x-raw")
+-
+-        with self.assertRaises(assert_type):
+-            Gst.ElementFactory.make("identity", None)
+-
+-
+ class TestStructure(TestCase):
+ 
+     def test_new(self):
