From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.gst-python: 1.26.11 -> 1.28.4
Date: Sun, 15 Nov 2026 17:55:21 +0000
Message-ID: <588684.patch.9338e926520f@nixpkgs.nixlore.dev>
In-Reply-To: <588684@nixpkgs.nixlore.dev>
References: <588684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588684/commits/9338e926520f9e591c249ea19110c29b27e5813d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df1af8eb905cc5e929b62b3b2b6e35d5fb2107ae)
---
 .../python-modules/gst-python/default.nix     | 15 ++++++-------
 .../gst-python/fix-test-plugin-imports.patch  | 22 +++++++++++++++++++
 2 files changed, 29 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/gst-python/fix-test-plugin-imports.patch

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index ab053e13b806..45c25c2550a6 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "gst-python";
-  version = "1.26.11";
+  version = "1.28.4";
 
   pyproject = false;
 
@@ -32,14 +32,13 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/gst-python/gst-python-${version}.tar.xz";
-    hash = "sha256-ETFrp2m1bSbYsUZMcZipkkyurkgTT321kXH68ac9xDY=";
+    hash = "sha256-xOs4JyC0RD+4AaU0GN/wvUzXR4cW1c7Uk1BKZ1tNCf0=";
   };
 
-  # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
-  postPatch = ''
-    substituteInPlace testsuite/meson.build \
-      --replace-fail "['gstinit', 'test_gst_init.py']," ""
-  '';
+  patches = [
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/9918#note_3530752
+    ./fix-test-plugin-imports.patch
+  ];
 
   # Python 2.x is not supported.
   disabled = !isPy3k;
@@ -103,6 +102,6 @@ buildPythonPackage rec {
     homepage = "https://gstreamer.freedesktop.org";
     description = "Python bindings for GStreamer";
     license = lib.licenses.lgpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tmarkus ];
   };
 }
diff --git a/pkgs/development/python-modules/gst-python/fix-test-plugin-imports.patch b/pkgs/development/python-modules/gst-python/fix-test-plugin-imports.patch
new file mode 100644
index 000000000000..a08142a85a03
--- /dev/null
+++ b/pkgs/development/python-modules/gst-python/fix-test-plugin-imports.patch
@@ -0,0 +1,22 @@
+diff --git a/subprojects/gst-python/testsuite/test_plugin.py b/subprojects/gst-python/testsuite/test_plugin.py
+index 3ab299d54c..4ed1e85c82 100644
+--- a/testsuite/test_plugin.py
++++ b/testsuite/test_plugin.py
+@@ -18,14 +18,14 @@
+ # License along with this library; if not, write to the Free Software
+ # Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301  USA
+ 
+-from gi.repository import Gst
+-import gi
+-from common import TestCase, unittest
+ import overrides_hack
+ overrides_hack
+ 
++from common import TestCase, unittest
+ 
++import gi
+ gi.require_version("Gst", "1.0")
++from gi.repository import Gst
+ 
+ 
+ class TestPlugin(TestCase):
