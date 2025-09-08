From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: add hiprt support
Date: Mon, 08 Sep 2025 08:03:55 +0000
Message-ID: <441142.patch.f23e31652c7b@nixpkgs.nixlore.dev>
In-Reply-To: <441142@nixpkgs.nixlore.dev>
References: <441142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441142/commits/f23e31652c7b7b084204ab8ae7d98ca011a9d544
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 22a805042ff9..3126cc1649b5 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -24,6 +24,7 @@
   glew,
   gmp,
   hipSupport ? false,
+  hiprtSupport ? false,
   jackaudioSupport ? false,
   jemalloc,
   lib,
@@ -139,6 +140,9 @@ stdenv'.mkDerivation (finalAttrs: {
     + (lib.optionalString hipSupport ''
       substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
       substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
+    '')
+    + (lib.optionalString hiprtSupport ''
+      substituteInPlace extern/hipew/src/hiprtew.cc --replace-fail '"libhiprt64.so",' '"${rocmPackages.hiprt}/lib/libhiprt64.so",'
     '');
 
   env.NIX_CFLAGS_COMPILE = "-I${python3}/include/${python3.libPrefix}";
@@ -158,6 +162,11 @@ stdenv'.mkDerivation (finalAttrs: {
     "-DWITH_CODEC_SNDFILE=ON"
     "-DWITH_CPU_CHECK=OFF"
     "-DWITH_CYCLES_DEVICE_OPTIX=${if cudaSupport then "ON" else "OFF"}"
+    "-DWITH_CYCLES_DEVICE_HIP=${if hipSupport then "ON" else "OFF"}"
+    "-DWITH_CYCLES_DEVICE_HIPRT=${if hiprtSupport then "ON" else "OFF"}"
+    "-DWITH_CYCLES_HIP_BINARIES=${if hiprtSupport then "ON" else "OFF"}"
+    "-DHIP_ROOT_DIR=${rocmPackages.clr}"
+    "-DHIPRT_INCLUDE_DIR=${rocmPackages.hiprt}/include"
     "-DWITH_CYCLES_EMBREE=${if embreeSupport then "ON" else "OFF"}"
     "-DWITH_CYCLES_OSL=OFF"
     "-DWITH_FFTW3=ON"
@@ -186,6 +195,9 @@ stdenv'.mkDerivation (finalAttrs: {
     "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
     "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic${stdenv.hostPlatform.extensions.sharedLibrary}"
   ]
+  ++ lib.optionals hiprtSupport [
+    rocmPackages.hipcc
+  ]
   ++ lib.optionals waylandSupport [
     "-DWITH_GHOST_WAYLAND=ON"
     "-DWITH_GHOST_WAYLAND_DBUS=ON"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe5094154213..1056b921cfb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11308,7 +11308,7 @@ with pkgs;
     python3Packages = python311Packages;
   };
 
-  blender-hip = blender.override { hipSupport = true; };
+  blender-hip = blender.override { hipSupport = true; hiprtSupport = true;};
 
   blucontrol = callPackage ../applications/misc/blucontrol/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
