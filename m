From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hypre: fix the cmake include directory
Date: Wed, 04 Nov 2026 06:12:01 +0000
Message-ID: <583012.patch.e5892a905853@nixpkgs.nixlore.dev>
In-Reply-To: <583012@nixpkgs.nixlore.dev>
References: <583012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583012/commits/e5892a9058531f1bf7a10b5411a612f7edfd8202
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake build for HYPRE currently installs headers to `$dev` but the
CMake files lists the include directory as `$out`, which breaks downstream
CMake consumers that try to link against HYPRE. This is an issue in the
upstream source which likely only surfaces in Nixpkgs due to our CMake
patching.

Concretely:

- HYPRE installs the headers to `${CMAKE_INSTALL_INCLUDEDIR}`
- HYPRE lists the include directory as `$<INSTALL_INTERFACE:include>`
- The agree as long as `${CMAKE_INSTALL_INCLUDEDIR}` is left at the default
- The Nixpkgs CMake hook sets `CMAKE_INSTALL_INCLUDEDIR=$dev/include` and
  `CMAKE_INSTALL_LIBDIR=$out/lib`
- This issue was not caught by the existing `passthru.tests` because CMake
  only reports a missing dependency at generation time.

While waiting for upstream to correct their CMake files, this commit patches
them with the fix (replacing `$<INSTALL_INTERFACE:include>` with
`$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>`). It also adds a test
(`passthru.tests.cmake-link`) which links against HYPRE that fails on the
current code but passes after this patch.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/hy/hypre/package.nix | 42 ++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 34cc564db103..3e7908cc1f67 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -11,6 +11,7 @@
   mpi,
   llvmPackages,
   mpiCheckPhaseHook,
+  runCommandCC,
   isILP64 ? false,
   mpiSupport ? true,
   precision ? "double",
@@ -47,8 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    # The relative `include` resolves to $out/include in the exported targets,
+    # but headers are installed to $dev/include.
+    substituteInPlace src/CMakeLists.txt src/config/cmake/HYPRE_CMakeUtilities.cmake \
+      --replace-fail '$<INSTALL_INTERFACE:include>' '$<INSTALL_INTERFACE:''${CMAKE_INSTALL_INCLUDEDIR}>'
+  ''
   # fix sequence check
-  postPatch = lib.optionalString (!mpiSupport) ''
+  + lib.optionalString (!mpiSupport) ''
     substituteInPlace src/test/CMakeLists.txt \
       --replace-fail ''\'''${MPIEXEC_EXECUTABLE} ''${MPIEXEC_NUMPROC_FLAG} 1' ""
   '';
@@ -98,6 +105,39 @@ stdenv.mkDerivation (finalAttrs: {
         moduleNames = [ "HYPRE" ];
         package = finalAttrs.finalPackage;
       };
+      # find_package alone doesn't validate the imported target's include
+      # directories, so link against HYPRE::HYPRE as well.
+      cmake-link =
+        runCommandCC "hypre-cmake-link-test"
+          {
+            nativeBuildInputs = [ cmake ];
+            buildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            cat > CMakeLists.txt <<EOF
+            cmake_minimum_required(VERSION 3.21)
+            project(HypreLinkTest C)
+            find_package(HYPRE REQUIRED CONFIG)
+            add_executable(test main.c)
+            target_link_libraries(test PRIVATE HYPRE::HYPRE)
+            EOF
+
+            cat > main.c <<EOF
+            #include <stdio.h>
+            #include "HYPRE_utilities.h"
+            int main(void) {
+              char *version;
+              HYPRE_Version(&version);
+              printf("%s\n", version);
+              return 0;
+            }
+            EOF
+
+            cmake -B build
+            cmake --build build
+            build/test | tee $out
+            grep -F ${finalAttrs.version} $out
+          '';
       ilp64 = hypre.override { isILP64 = true; };
       single = hypre.override { precision = "single"; };
       serial = hypre.override { mpiSupport = false; };
