From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyopengl: enable checks on linux
Date: Thu, 29 Oct 2026 16:50:31 +0000
Message-ID: <580590.patch.75680aeff052@nixpkgs.nixlore.dev>
In-Reply-To: <580590@nixpkgs.nixlore.dev>
References: <580590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580590/commits/75680aeff052d9468df226277265fb17087e1aaa
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopengl/default.nix       | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index b8c0547b3a30..2a7579fc8903 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -7,6 +7,10 @@
   replaceVars,
   setuptools,
   stdenv,
+  pytestCheckHook,
+  pygame,
+  psutil,
+  xvfb,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,9 +34,33 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  # mosts tests fail in the nix sandbox with:
-  #  GLX is not supported
-  doCheck = false;
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [
+    xvfb
+    mesa.llvmpipeHook
+    pytestCheckHook
+    pygame
+    psutil
+  ];
+
+  # setup a virtual x11 display
+  preCheck = ''
+    export DISPLAY=:$((2000 + $RANDOM % 1000))
+    Xvfb $DISPLAY -screen 5 1024x768x8 &
+    xvfb_pid=$!
+  '';
+  postCheck = ''
+    kill $xvfb_pid
+  '';
+
+  disabledTests = [
+    # undefined symbol: glutSolidTeapot
+    "test_check_glut_load"
+    # gbmdevice is None
+    "test_egl_ext_enumerate"
+    # failed assertion: assert depth in (1, (1,))
+    "test_glCallLists_twice2"
+  ];
 
   # PyOpenGL looks for libraries during import, making this a somewhat decent test of our patching
   # (these are impure deps on darwin)
