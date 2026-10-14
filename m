From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] rocmPackages.rpp: fix the 10.1.0 build for both backends
Date: Wed, 14 Oct 2026 04:44:19 +0000
Message-ID: <573885.patch.468b86aad0bc@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/468b86aad0bc336a774ee957342d683c6fe6fb85
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two failures surfaced by building the full rocmPackages set at 10.1.0:

- The new in-tree test (test_rpp_backend_macro) builds against the rpp
  target, whose public header api/rppdefs.h includes <half.hpp>, but
  HALF::half is linked PRIVATE, so the test cannot find it. Export it as
  a PUBLIC dependency.

- CPU backend only: with -fopenmp the clang driver adds
  `<clang prefix>/../include` as a plain -I to locate omp.h. In the merged
  rocm-toolchain that directory also holds the glibc headers, so stdlib.h
  stops being a system header and clang 24 rejects mm_malloc.h's
  redeclaration of posix_memalign ("missing exception specification
  'noexcept(true)'" with glibc 2.44). Passing the same directory as
  -isystem makes clang treat it as a system directory again. The HIP
  backend compiles through hipcc, whose prefix has no libc headers.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/development/rocm-modules/rpp/default.nix | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/rpp/default.nix b/pkgs/development/rocm-modules/rpp/default.nix
index a2411c589994..b8ed7f5825ea 100644
--- a/pkgs/development/rocm-modules/rpp/default.nix
+++ b/pkgs/development/rocm-modules/rpp/default.nix
@@ -61,11 +61,31 @@ stdenv.mkDerivation (finalAttrs: {
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ];
 
-  postPatch = lib.optionalString (!useCPU) ''
-    # Bad path
-    substituteInPlace CMakeLists.txt \
-      --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
-  '';
+  # With -fopenmp the clang driver adds `<clang prefix>/../include` as a plain -I
+  # to find omp.h. In the merged rocm-toolchain that directory also holds the
+  # glibc headers, so stdlib.h is no longer a system header and clang 24 rejects
+  # mm_malloc.h's redeclaration of posix_memalign ("missing exception
+  # specification 'noexcept(true)'", glibc >= 2.44). Listing the same directory
+  # as -isystem makes clang drop the -I and treat it as system again. Only the
+  # CPU backend compiles with the toolchain's clang++ directly; the HIP backend
+  # goes through hipcc, whose prefix does not contain libc headers.
+  env = lib.optionalAttrs useCPU {
+    CXXFLAGS = "-isystem ${stdenv.cc}/include";
+  };
+
+  postPatch =
+    # The public API header api/rppdefs.h includes <half.hpp>, but HALF::half is
+    # linked PRIVATE, so targets built against rpp (the in-tree
+    # test_rpp_backend_macro) cannot find it. Export it as a PUBLIC dependency.
+    ''
+      sed -i 's|^\(set_target_properties(''${PROJECT_NAME} PROPERTIES POSITION_INDEPENDENT_CODE ON)\)$|target_link_libraries(''${PROJECT_NAME} PUBLIC HALF::half)\n\1|' CMakeLists.txt
+      grep -q 'PUBLIC HALF::half' CMakeLists.txt
+    ''
+    + lib.optionalString (!useCPU) ''
+      # Bad path
+      substituteInPlace CMakeLists.txt \
+        --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
+    '';
 
   postBuild = lib.optionalString buildDocs ''
     python3 -m sphinx -T -E -b html -d _build/doctrees -D language=en ../docs _build/html
