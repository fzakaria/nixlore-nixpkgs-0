From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.emerge: add passthru.tests.full and darwin test support
Date: Tue, 17 Nov 2026 11:13:54 +0000
Message-ID: <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/982f46debdb83ec69eaf048ce5b69156b889436c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/emerge/default.nix         | 11 ++-
 .../python-modules/emerge/tests/default.nix   | 68 ++++++++++++-------
 .../python-modules/emerge/tests/full.nix      | 41 +++++++++++
 3 files changed, 93 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/emerge/tests/full.nix

diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
index 8227ce8334fa..f99284d7af91 100644
--- a/pkgs/development/python-modules/emerge/default.nix
+++ b/pkgs/development/python-modules/emerge/default.nix
@@ -37,6 +37,7 @@
 
   # tests
   callPackage,
+  pytestCheckHook,
 
   cudaSupport ? config.cudaSupport,
   withMkl ? stdenv.hostPlatform.isx86_64 && config.allowUnfree,
@@ -136,8 +137,14 @@ buildPythonPackage (finalAttrs: {
     "emerge"
   ];
 
-  # upstream tests take ~4 minutes; enabled separately in passthru.tests.full
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Running the full test suite takes ~4 minutes; moved to passthru.tests.full
+  pytestFlags = [
+    "--collect-only"
+  ];
 
   passthru = {
     inherit cudaSupport;
diff --git a/pkgs/development/python-modules/emerge/tests/default.nix b/pkgs/development/python-modules/emerge/tests/default.nix
index 9dd926b51088..3766debd4791 100644
--- a/pkgs/development/python-modules/emerge/tests/default.nix
+++ b/pkgs/development/python-modules/emerge/tests/default.nix
@@ -1,9 +1,12 @@
 {
   lib,
+  stdenv,
   runCommand,
   python,
   writableTmpDirAsHomeHook,
   xvfb-run,
+  writeShellScriptBin,
+  callPackage,
   pkgs,
 }:
 
@@ -24,31 +27,43 @@ let
   mkTest =
     file:
     runCommand "test-${nameOf file}"
-      {
-        nativeBuildInputs =
-          let
-            pyEnv = python.withPackages (ps: with ps; [ emerge ]);
-
-            # Since we're calling this file using python's `callPackage`, it tries to use
-            # `python3Packages.mesa` rather than the toplevel one. However, the former has
-            # been removed because it's broken.
-            #
-            # As a workaround, we're getting the toplevel `mesa` through `pkgs`.
-            mesa = pkgs.mesa;
-          in
-          [
-            pyEnv
-            writableTmpDirAsHomeHook
-            xvfb-run
-            mesa.llvmpipeHook # OpenGL context
-          ];
-
-        env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";
-
-        meta.broken = lib.elem file brokenTests;
-      }
+      (
+        {
+          nativeBuildInputs =
+            let
+              pyEnv = python.withPackages (ps: with ps; [ emerge ]);
+
+              # Since we're calling this file using python's `callPackage`, it tries to use
+              # `python3Packages.mesa` rather than the toplevel one. However, the former has
+              # been removed because it's broken.
+              #
+              # As a workaround, we're getting the toplevel `mesa` through `pkgs`.
+              mesa = pkgs.mesa;
+            in
+            [
+              pyEnv
+              writableTmpDirAsHomeHook
+              xvfb-run
+              mesa.llvmpipeHook # OpenGL context
+            ]
+            ++ lib.optionals stdenv.hostPlatform.isDarwin [
+              # pyvista runs `pgrep -qx Finder` on Darwin to detect a GUI session; without
+              # pgrep in PATH it crashes with FileNotFoundError. Exit 1 signals Finder is
+              # not running so it falls back to checking $DISPLAY / offscreen rendering.
+              (writeShellScriptBin "pgrep" "exit 1")
+            ];
+
+          env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";
+
+          meta.broken = lib.elem file brokenTests;
+        }
+        // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+          # Cocoa VTK requires WindowServer / GPU access for OpenGL context creation
+          __noChroot = true;
+        }
+      )
       ''
-        xvfb-run python ${file}
+        ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run "}python ${file}
         mkdir -p $out
         cp *.png $out
       '';
@@ -60,4 +75,7 @@ let
     }) testFiles
   );
 in
-testAttrs
+{
+  full = callPackage ./full.nix { };
+}
+// testAttrs
diff --git a/pkgs/development/python-modules/emerge/tests/full.nix b/pkgs/development/python-modules/emerge/tests/full.nix
new file mode 100644
index 000000000000..3b9210343aa9
--- /dev/null
+++ b/pkgs/development/python-modules/emerge/tests/full.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  emerge,
+  pytestCheckHook,
+  scikit-umfpack,
+  writableTmpDirAsHomeHook,
+  writeShellScriptBin,
+}:
+
+buildPythonPackage {
+  pname = "emerge-tests";
+  inherit (emerge) version src;
+  pyproject = false;
+
+  dontBuild = true;
+  dontInstall = true;
+
+  nativeCheckInputs = [
+    emerge
+    pytestCheckHook
+    scikit-umfpack
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # pyvista runs `pgrep -qx Finder` on Darwin to detect headless/GUI sessions
+    (writeShellScriptBin "pgrep" "exit 1")
+  ];
+
+  disabledTests = [
+    # requires unfree `mkl`
+    "test_pardiso_non_symmetric_csc"
+    # AASDS parallel frequency sweep consumes >10 GB RAM, exceeding runner memory
+    "test_wg1"
+    "test_wg2"
+  ];
+
+  # Cocoa VTK requires WindowServer / GPU access for OpenGL context creation
+  __noChroot = stdenv.hostPlatform.isDarwin;
+}
