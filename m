From: "dz" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.triton: enable darwin
Date: Sun, 26 Apr 2026 16:41:30 +0000
Message-ID: <513735.patch.36707e871e04@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735/commits/36707e871e04387d3b02f44687c8ac393d1ad581
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triton/default.nix         | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 72e8df58f076..f2f5bb5dfb39 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -101,6 +101,19 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         --replace-fail "include(\''${PROJECT_SOURCE_DIR}/unittest/googletest.cmake)" ""\
         --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
     ''
+    # all substitutes are gated by apple/darwin in soure code
+    # seems like apple sdk versioning in nix vs theirs
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'set(PYTHON_LDFLAGS "-undefined dynamic_lookup")' \
+          'set(PYTHON_LDFLAGS "LINKER:-undefined,dynamic_lookup")'
+
+      substituteInPlace lib/Instrumentation/CMakeLists.txt test/lib/Instrumentation/CMakeLists.txt \
+        --replace-fail \
+          '"$<$<PLATFORM_ID:Darwin>:-undefined dynamic_lookup>"' \
+          '"$<$<PLATFORM_ID:Darwin>:LINKER:-undefined,dynamic_lookup>"'
+    ''
 
     # Hardcode the CC path so Triton's runtime JIT compilation doesn't break
     # in environments without a compiler in PATH.
@@ -222,14 +235,20 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
       pname = "triton-pytest";
       inherit (triton) version src;
 
-      requiredSystemFeatures = [ "cuda" ];
+      requiredSystemFeatures = [ ] ++ lib.optionals cudaSupport [ "cuda" ];
 
       nativeBuildInputs = [
-        (python.withPackages (ps: [
-          ps.scipy
-          ps.torchWithCuda
-          ps.triton-cuda
-        ]))
+        (python.withPackages (
+          ps:
+          [
+            ps.scipy
+          ]
+          ++ lib.optionals cudaSupport [
+            ps.torchWithCuda
+            ps.triton-cuda
+          ]
+        ))
+
       ];
 
       dontBuild = true;
@@ -399,7 +418,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     description = "Language and compiler for writing highly efficient custom Deep-Learning primitives";
     homepage = "https://github.com/triton-lang/triton";
     changelog = "https://github.com/triton-lang/triton/releases/tag/${finalAttrs.src.tag}";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       GaetanLepage
