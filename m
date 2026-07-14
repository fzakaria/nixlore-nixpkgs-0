From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] blender: remove HIP RT support as it is broken
Date: Tue, 14 Jul 2026 10:23:40 +0000
Message-ID: <541752.patch.03d3fa0074c3@nixpkgs.nixlore.dev>
In-Reply-To: <541752@nixpkgs.nixlore.dev>
References: <541752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541752/commits/03d3fa0074c3f810d5ab3d2b3b498b8c6713fd81
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it does not currently work (it builds, but cannot be
enabled at runtime). Further, Blender upstream expects HIP 2.x, which is
no longer in Nixpkgs and does not trivially build in Nixpkgs’
rocmPackages anymore. The current hiprt-3-compat.patch will soon not
apply in Blender 5.2, and a newer patch (in
https://projects.blender.org/blender/blender/pulls/157753) applies but
does not build.

As such, remove the support for now, rather than pretending that it is
functional.
---
 pkgs/by-name/bl/blender/hiprt-3-compat.patch | 42 --------------------
 pkgs/by-name/bl/blender/package.nix          |  8 +---
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/bl/blender/hiprt-3-compat.patch

diff --git a/pkgs/by-name/bl/blender/hiprt-3-compat.patch b/pkgs/by-name/bl/blender/hiprt-3-compat.patch
deleted file mode 100644
index ab42ff8ae27b..000000000000
--- a/pkgs/by-name/bl/blender/hiprt-3-compat.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/extern/hipew/src/hipew.c b/extern/hipew/src/hipew.c
-index e72ccde6..138e1efc 100644
---- a/extern/hipew/src/hipew.c
-+++ b/extern/hipew/src/hipew.c
-@@ -241,13 +241,13 @@ static int hipewHipInit(void) {
-   /* ROCm 6 changes paths from /opt/rocm/hip/lib to /opt/rocm/lib, so
-    * search for libraries there. */
- 
--  const char* hip_paths[] = { "libamdhip64.so",
-+  const char* hip_paths[] = { "libamdhip64.so.7",
-+                            "/opt/rocm/lib/libamdhip64.so.7",
-+                            "/opt/rocm/hip/lib/libamdhip64.so.7",
-                             "libamdhip64.so.6",
-                             "/opt/rocm/lib/libamdhip64.so.6",
-                             "/opt/rocm/hip/lib/libamdhip64.so.6",
--                            "libamdhip64.so.7",
--                            "/opt/rocm/lib/libamdhip64.so.7",
--                            "/opt/rocm/hip/lib/libamdhip64.so.7",
-+                            "libamdhip64.so",
-                              NULL };
- #endif
-   static int initialized = 0;
-diff --git a/intern/cycles/kernel/device/hiprt/CMakeLists.txt b/intern/cycles/kernel/device/hiprt/CMakeLists.txt
-index 9f48fb9be3..01e05159c9 100644
---- a/intern/cycles/kernel/device/hiprt/CMakeLists.txt
-+++ b/intern/cycles/kernel/device/hiprt/CMakeLists.txt
-@@ -30,13 +30,13 @@
- set(SRC_KERNEL_DEVICE_HIPRT_SDK
-   hiprt/impl/Aabb.h
-   hiprt/impl/BvhNode.h
--  hiprt/impl/Geometry.h
-+  hiprt/impl/Header.h
-   hiprt/impl/hiprt_device_impl.h
-   hiprt/impl/hiprt_kernels_bitcode.h
-   hiprt/impl/Instance.h
-+  hiprt/impl/Obb.h
-   hiprt/impl/QrDecomposition.h
-   hiprt/impl/Quaternion.h
--  hiprt/impl/Scene.h
-   hiprt/impl/Transform.h
-   hiprt/impl/Triangle.h
- )
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index ade4a3545f62..1a86b82199f0 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -133,10 +133,6 @@ stdenv'.mkDerivation (finalAttrs: {
     # https://projects.blender.org/blender/blender/commit/470127ede2448de50a6936b8484b3c382c76d596
     ./fix-quite-clog-warning.patch
   ]
-  # Minimal backport of hiprt 3.x support from https://projects.blender.org/blender/blender/pulls/144889
-  ++ lib.optionals rocmSupport [
-    ./hiprt-3-compat.patch
-  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     ./darwin.patch
   ];
@@ -157,7 +153,6 @@ stdenv'.mkDerivation (finalAttrs: {
     + (lib.optionalString rocmSupport ''
       substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
       substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
-      substituteInPlace extern/hipew/src/hiprtew.cc --replace-fail '"/opt/rocm/lib/libhiprt64.so"' '"${rocmPackages.hiprt}/lib/libhiprt64.so"'
     '');
 
   env.NIX_CFLAGS_COMPILE = "-I${python3}/include/${python3.libPrefix}";
@@ -205,8 +200,7 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_CYCLES_CUDA_BINARIES" true)
   ]
   ++ lib.optionals rocmSupport [
-    (lib.cmakeFeature "HIPRT_INCLUDE_DIR" "${rocmPackages.hiprt}/include")
-    (lib.cmakeBool "WITH_CYCLES_DEVICE_HIPRT" true)
+    (lib.cmakeBool "WITH_CYCLES_DEVICE_HIPRT" false)
     (lib.cmakeBool "WITH_CYCLES_HIP_BINARIES" true)
   ]
   ++ lib.optionals waylandSupport [
