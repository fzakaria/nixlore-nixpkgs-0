From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Mon, 22 Jun 2026 13:00:11 +0000
Message-ID: <514056.rc3452385276@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446544275@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446544275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3452385276
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gst-python";
> -  version = "1.26.11";
> +  version = "1.28.4";

```diff
diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index edbaaacf5a8a..526c3ab2bd0a 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage rec {
     hash = "sha256-xOs4JyC0RD+4AaU0GN/wvUzXR4cW1c7Uk1BKZ1tNCf0=";
   };
 
+  patches = [
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/9918#note_3530752
+    ./fix-test-plugin-imports.patch
+  ];
+
   # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
   postPatch = ''
     substituteInPlace testsuite/meson.build \
@@ -82,9 +87,6 @@ buildPythonPackage rec {
     (lib.mesonEnable "tests" gst-python.doInstallCheck)
   ];
 
-  # test gst-python:plugins fails
-  doCheck = false;
-
   # `buildPythonPackage` uses `installCheckPhase` and leaves `checkPhase`
   # empty. It renames `doCheck` from its arguments, but not `checkPhase`.
   # See: https://github.com/NixOS/nixpkgs/issues/47390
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
```
This fixes the test, and looks to me this is indeed only a test regression.
