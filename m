From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyopengl: simplify patching, respect LD_PRELOAD_PATH
Date: Thu, 14 May 2026 18:43:12 +0000
Message-ID: <520169.patch.a41fd1d9c516@nixpkgs.nixlore.dev>
In-Reply-To: <520169@nixpkgs.nixlore.dev>
References: <520169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520169/commits/a41fd1d9c516dc9214fec3cd7a2a6f6fb1bce319
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopengl/default.nix       | 64 +++++++------------
 .../pyopengl/ld-preload-gl.patch              | 17 +++++
 2 files changed, 40 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyopengl/ld-preload-gl.patch

diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index a14cf3360b3e..bd2d9a6ffa06 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  replaceVars,
   fetchPypi,
   setuptools,
   pkgs,
@@ -23,46 +24,20 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ pillow ];
 
-  patchPhase =
-    let
-      ext = stdenv.hostPlatform.extensions.sharedLibrary;
-    in
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      # Theses lines are patching the name of dynamic libraries
-      # so pyopengl can find them at runtime.
-      substituteInPlace OpenGL/platform/glx.py \
-        --replace-fail "'OpenGL'"  '"${pkgs.libGL}/lib/libOpenGL${ext}"' \
-        --replace-fail "'GL'"  '"${pkgs.libGL}/lib/libGL${ext}"' \
-        --replace-fail '"GLU",' '"${pkgs.libGLU}/lib/libGLU${ext}",' \
-        --replace-fail "'GLX'" '"${pkgs.libglvnd}/lib/libGLX${ext}"' \
-        --replace-fail '"glut",' '"${pkgs.libglut}/lib/libglut${ext}",' \
-        --replace-fail '"GLESv1_CM",' '"${pkgs.libGL}/lib/libGLESv1_CM${ext}",' \
-        --replace-fail '"GLESv2",' '"${pkgs.libGL}/lib/libGLESv2${ext}",' \
-        --replace-fail '"gle",' '"${pkgs.gle}/lib/libgle${ext}",' \
-        --replace-fail "'EGL'" "'${pkgs.libGL}/lib/libEGL${ext}'"
-      substituteInPlace OpenGL/platform/egl.py \
-        --replace-fail "('OpenGL','GL')" "('${pkgs.libGL}/lib/libOpenGL${ext}', '${pkgs.libGL}/lib/libGL${ext}')" \
-        --replace-fail "'GLU'," "'${pkgs.libGLU}/lib/libGLU${ext}'," \
-        --replace-fail "'glut'," "'${pkgs.libglut}/lib/libglut${ext}'," \
-        --replace-fail "'GLESv1_CM'," "'${pkgs.libGL}/lib/libGLESv1_CM${ext}'," \
-        --replace-fail "'GLESv2'," "'${pkgs.libGL}/lib/libGLESv2${ext}'," \
-        --replace-fail "'gle'," '"${pkgs.gle}/lib/libgle${ext}",' \
-        --replace-fail "'EGL'," "'${pkgs.libGL}/lib/libEGL${ext}',"
-      substituteInPlace OpenGL/platform/darwin.py \
-        --replace-fail "'OpenGL'," "'${pkgs.libGL}/lib/libGL${ext}'," \
-        --replace-fail "'GLUT'," "'${pkgs.libglut}/lib/libglut${ext}',"
-    ''
-    + ''
-      # https://github.com/NixOS/nixpkgs/issues/76822
-      # pyopengl introduced a new "robust" way of loading libraries in 3.1.4.
-      # The later patch of the filepath does not work anymore because
-      # pyopengl takes the "name" (for us: the path) and tries to add a
-      # few suffix during its loading phase.
-      # The following patch put back the "name" (i.e. the path) in the
-      # list of possible files.
-      substituteInPlace OpenGL/platform/ctypesloader.py \
-        --replace-fail "filenames_to_try = [base_name]" "filenames_to_try = [name]"
-    '';
+  passthru.runtimeLibs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "/run/opengl-driver/lib"
+    pkgs.libglvnd
+    pkgs.libGLU
+    pkgs.libglut
+    pkgs.gle
+  ];
+
+  patches = lib.optionals (finalAttrs.passthru.runtimeLibs != [ ]) [
+    # patch OpenGL.platform.ctypesloader::_loadLibraryPosix with extra search paths
+    (replaceVars ./ld-preload-gl.patch {
+      GL_LD_LIBRARY_PATH = lib.makeLibraryPath finalAttrs.passthru.runtimeLibs;
+    })
+  ];
 
   # Need to fix test runner
   # Tests have many dependencies
@@ -70,12 +45,19 @@ buildPythonPackage (finalAttrs: {
   # Should run test suite from $out/${python.sitePackages}
   doCheck = false; # does not affect pythonImportsCheck
 
-  # OpenGL looks for libraries during import, making this a somewhat decent test of the flaky patching above.
+  # PyOpenGL looks for libraries during import, making this a somewhat decent test of our patching
+  # (these are impure deps on darwin)
   pythonImportsCheck = [
     "OpenGL"
     "OpenGL.GL"
+    "OpenGL.GLE"
+    "OpenGL.GLU"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "OpenGL.EGL"
+    "OpenGL.GLES1"
+    "OpenGL.GLES2"
+    "OpenGL.GLES3"
     "OpenGL.GLX"
   ];
 
diff --git a/pkgs/development/python-modules/pyopengl/ld-preload-gl.patch b/pkgs/development/python-modules/pyopengl/ld-preload-gl.patch
new file mode 100644
index 000000000000..f955bf6682b3
--- /dev/null
+++ b/pkgs/development/python-modules/pyopengl/ld-preload-gl.patch
@@ -0,0 +1,17 @@
+diff --git a/OpenGL/platform/ctypesloader.py b/OpenGL/platform/ctypesloader.py
+index d9ff006..ce7d99e 100644
+--- a/OpenGL/platform/ctypesloader.py
++++ b/OpenGL/platform/ctypesloader.py
+@@ -59,6 +59,12 @@ def _loadLibraryPosix(dllType, name, mode):
+     ])))
+     err = None
+ 
++    filenames_to_try = [
++        (f"{prefix}/{filename}" if prefix else filename)
++        for prefix in ":@GL_LD_LIBRARY_PATH@".split(":")
++        for filename in filenames_to_try
++    ]
++
+     for filename in filenames_to_try:
+         try:
+             result = dllType(filename, mode)
