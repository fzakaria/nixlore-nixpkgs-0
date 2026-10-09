From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mss: fix linux path handling for v10.2.0
Date: Fri, 09 Oct 2026 12:35:00 +0000
Message-ID: <572108.patch.a6b68f0a8918@nixpkgs.nixlore.dev>
In-Reply-To: <572108@nixpkgs.nixlore.dev>
References: <572108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572108/commits/a6b68f0a8918ad18bdd43b4d42f967310bbee0ad
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mss/default.nix            | 18 +++++-
 .../python-modules/mss/linux-paths.patch      | 58 +++++++++++++++++--
 2 files changed, 69 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
index b83993889a67..11a2893abbe7 100644
--- a/pkgs/development/python-modules/mss/default.nix
+++ b/pkgs/development/python-modules/mss/default.nix
@@ -12,6 +12,7 @@
   libxrandr,
   libxfixes,
   libx11,
+  libxcb,
 
   # tests
   lsof,
@@ -36,6 +37,11 @@ buildPythonPackage rec {
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     (replaceVars ./linux-paths.patch {
       x11 = "${libx11}/lib/libX11.so";
+      xcb = "${libxcb}/lib/libxcb.so";
+      xcb-randr = "${libxcb}/lib/libxcb-randr.so";
+      xcb-render = "${libxcb}/lib/libxcb-render.so";
+      xcb-shm = "${libxcb}/lib/libxcb-shm.so";
+      xcb-xfixes = "${libxcb}/lib/libxcb-xfixes.so";
       xfixes = "${libxfixes}/lib/libXfixes.so";
       xrandr = "${libxrandr}/lib/libXrandr.so";
     })
@@ -55,9 +61,19 @@ buildPythonPackage rec {
     xvfb-run
   ];
 
+  disabledTests = [
+    "test_grab_with_tuple"
+    "test_grab_with_tuple_percents"
+    "test_resource_leaks"
+    # we always provide store path to libraries, so mocking the case where it
+    # does not exist is nonsensical
+    "test_no_xlib_library"
+    "test_no_xrandr_extension"
+  ];
+
   checkPhase = ''
     runHook preCheck
-    xvfb-run pytest -v -k "not test_grab_with_tuple and not test_grab_with_tuple_percents and not test_resource_leaks"
+    xvfb-run pytest -v -k "${lib.concatStringsSep " and " (map (t: "not ${t}") disabledTests)}"
     runHook postCheck
   '';
 
diff --git a/pkgs/development/python-modules/mss/linux-paths.patch b/pkgs/development/python-modules/mss/linux-paths.patch
index e8727d80b20f..9131bcc8371c 100644
--- a/pkgs/development/python-modules/mss/linux-paths.patch
+++ b/pkgs/development/python-modules/mss/linux-paths.patch
@@ -1,8 +1,54 @@
-diff --git a/src/mss/linux.py b/src/mss/linux.py
-index 6dac52b..c90bd93 100644
---- a/src/mss/linux.py
-+++ b/src/mss/linux.py
-@@ -185,9 +185,9 @@ class XWindowAttributes(Structure):
+diff --git a/src/mss/linux/xcbhelpers.py b/src/mss/linux/xcbhelpers.py
+index fada044c00..47a02d4486 100644
+--- a/src/mss/linux/xcbhelpers.py
++++ b/src/mss/linux/xcbhelpers.py
+@@ -454,7 +454,7 @@
+                 self.c.free.argtypes = [c_void_p]
+                 self.c.free.restype = None
+ 
+-                libxcb_so = ctypes.util.find_library("xcb")
++                libxcb_so = "@xcb@"
+                 if libxcb_so is None:
+                     msg = "Library libxcb.so not found"
+                     raise ScreenShotError(msg)
+@@ -487,28 +487,28 @@
+                     InternAtomReply,
+                 )
+ 
+-                libxcb_randr_so = ctypes.util.find_library("xcb-randr")
++                libxcb_randr_so = "@xcb-randr@"
+                 if libxcb_randr_so is None:
+                     msg = "Library libxcb-randr.so not found"
+                     raise ScreenShotError(msg)
+                 self.randr = cdll.LoadLibrary(libxcb_randr_so)
+                 self.randr_id = XcbExtension.in_dll(self.randr, "xcb_randr_id")
+ 
+-                libxcb_render_so = ctypes.util.find_library("xcb-render")
++                libxcb_render_so = "@xcb-render@"
+                 if libxcb_render_so is None:
+                     msg = "Library libxcb-render.so not found"
+                     raise ScreenShotError(msg)
+                 self.render = cdll.LoadLibrary(libxcb_render_so)
+                 self.render_id = XcbExtension.in_dll(self.render, "xcb_render_id")
+ 
+-                libxcb_shm_so = ctypes.util.find_library("xcb-shm")
++                libxcb_shm_so = "@xcb-shm@"
+                 if libxcb_shm_so is None:
+                     msg = "Library libxcb-shm.so not found"
+                     raise ScreenShotError(msg)
+                 self.shm = cdll.LoadLibrary(libxcb_shm_so)
+                 self.shm_id = XcbExtension.in_dll(self.shm, "xcb_shm_id")
+ 
+-                libxcb_xfixes_so = ctypes.util.find_library("xcb-xfixes")
++                libxcb_xfixes_so = "@xcb-xfixes@"
+                 if libxcb_xfixes_so is None:
+                     msg = "Library libxcb-xfixes.so not found"
+                     raise ScreenShotError(msg)
+diff --git a/src/mss/linux/xlib.py b/src/mss/linux/xlib.py
+index bd95049c17..0bcfaad2ad 100644
+--- a/src/mss/linux/xlib.py
++++ b/src/mss/linux/xlib.py
+@@ -260,9 +260,9 @@
  
  
  _ERROR = {}
@@ -14,4 +60,4 @@ index 6dac52b..c90bd93 100644
 +_XRANDR = "@xrandr@"
  
  
- @CFUNCTYPE(c_int, POINTER(Display), POINTER(XErrorEvent))
+ class XError(ScreenShotError):
