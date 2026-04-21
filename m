From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.pyvex: 9.2.154 -> 9.2.212
Date: Tue, 21 Apr 2026 21:16:30 +0000
Message-ID: <512198.patch.e9ba9669116c@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/e9ba9669116ca34213e95b3fa319b6f099ef33c4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvex/default.nix          | 66 ++++++++++++++-----
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 6593f4c8cafa..3e95b2452839 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -1,26 +1,40 @@
 {
   lib,
   stdenv,
-  bitstring,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  ninja,
+  scikit-build-core,
+
+  bitstring,
   buildPackages,
   cffi,
-  fetchPypi,
   pycparser,
-  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvex";
-  version = "9.2.154";
+  version = "9.2.212";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-a3ei2w66v18QKAofpPvDUoM42zHRHPrNQic+FE+rLKY=";
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyvex";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-0A4HdeuXo7YL392hPCV7SRxW7Vje1SUs7vaxawFbUPg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
+  ];
+  dontUseCmakeConfigure = true;
 
   dependencies = [
     bitstring
@@ -32,20 +46,42 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [ cffi ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace vex/Makefile-gcc \
-      --replace-fail '/usr/bin/ar' 'ar'
-  '';
+  postPatch =
+    # The upstream CMakeLists.txt generates libvex_guest_offsets.h at build time by running
+    # genoffsets with `>` redirection, which truncates the output file.
+    # Under high parallelism, ir_opt.c races to compile before the header is fully written.
+    # We pre-generate the header in preBuild and replace the genoffsets cmake step with a no-op to
+    # prevent cmake from re-running it.
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'COMMAND $<TARGET_FILE:genoffsets> > ''${CMAKE_SOURCE_DIR}/vex/pub/libvex_guest_offsets.h' \
+          'COMMAND ''${CMAKE_COMMAND} -E true'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace vex/Makefile-gcc \
+        --replace-fail "/usr/bin/ar" "${stdenv.cc.targetPrefix}ar"
+    '';
 
   setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
     "--plat-name"
     "linux"
   ];
 
+  env = {
+    CC = "${stdenv.cc.targetPrefix}cc";
+  };
+
+  # Pre-generate libvex_guest_offsets.h before the cmake/ninja build.
+  # The upstream CMakeLists.txt generates this header via a custom command that
+  # uses `>` redirection which truncates the file. Under high parallelism,
+  # ir_opt.c races to compile before the header is fully written.
+  # By pre-generating the header AND touching the stamp file that cmake uses to
+  # track whether the command ran, we prevent cmake from re-running genoffsets.
   preBuild = ''
-    export CC=${stdenv.cc.targetPrefix}cc
-    substituteInPlace pyvex_c/Makefile \
-      --replace-fail 'AR=ar' 'AR=${stdenv.cc.targetPrefix}ar'
+    $CC -Ivex/pub vex/auxprogs/genoffsets.c -o genoffsets_pre
+    ./genoffsets_pre > vex/pub/libvex_guest_offsets.h
+    rm genoffsets_pre
   '';
 
   # No tests are available on PyPI, GitHub release has tests
