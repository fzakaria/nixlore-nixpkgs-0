From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.libcublas: use CUDA's stubs and pkg-config file for patch releases
Date: Tue, 27 Oct 2026 19:11:57 +0000
Message-ID: <579755.patch.3d95b4c2db16@nixpkgs.nixlore.dev>
In-Reply-To: <579755@nixpkgs.nixlore.dev>
References: <579755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579755/commits/3d95b4c2db16cb22a3a6d11777857ce34cf7bd0a
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standalone cuBLAS releases are archives of the CUDA release they patch, just without `lib/stubs` and `pkg-config/`.

Now we copy them from CUDA's archive instead of generating them.

Assisted-by: Claude Opus 5.5
---
 .../cuda-modules/packages/libcublas.nix       | 44 +++++--------------
 1 file changed, 10 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libcublas.nix b/pkgs/development/cuda-modules/packages/libcublas.nix
index af6a7d6697b5..3106b234b2fd 100644
--- a/pkgs/development/cuda-modules/packages/libcublas.nix
+++ b/pkgs/development/cuda-modules/packages/libcublas.nix
@@ -2,7 +2,6 @@
   backendStdenv,
   buildRedist,
   cuda_nvrtc,
-  cudaMajorMinorVersion,
   lib,
   manifests,
 }:
@@ -22,6 +21,11 @@ let
         )
         "libcublas: standalone cuBLAS ${standaloneVersion} is not a newer patch release of CUDA's cuBLAS ${cudaCublasVersion}; drop or update the cublas pin"
     && manifests.cublas.libcublas ? ${backendStdenv.hostRedistSystem};
+
+  cudaRelease = buildRedist {
+    redistName = "cuda";
+    pname = "libcublas";
+  };
 in
 buildRedist (finalAttrs: {
   redistName = if isStandalone then "cublas" else "cuda";
@@ -41,40 +45,12 @@ buildRedist (finalAttrs: {
     "stubs"
   ];
 
-  # Standalone archives lack the stubs and pkg-config file shipped with CUDA's cuBLAS, so generate them. Like NVIDIA's,
-  # the stubs define the libraries' versioned functions, each of which prints a warning.
+  # Standalone cuBLAS releases lack the stubs and pkg-config file of the CUDA release they patch. Those still apply:
+  # the stubs have the same sonames and exports, and the pkg-config file is versioned by CUDA release.
   ${if isStandalone then "postUnpack" else null} = ''
-    mkdir "$sourceRoot/lib/stubs"
-    for base in cublas cublasLt; do
-      real="$sourceRoot/lib/lib$base.so"
-      stub="$sourceRoot/lib/stubs/lib$base.so"
-      nixLog "generating $stub"
-      $NM --dynamic --defined-only --format=posix "$real" | awk -v base="$base" '
-        BEGIN { print "#include <stdio.h>" > base ".c" }
-        $2 == "T" {
-          split($1, sym, "@@")
-          print "int " sym[1] "(void) { return puts(\"You are running using the stub version of " base "\"); }" > base ".c"
-          syms[sym[2]] = syms[sym[2]] " " sym[1] ";"
-        }
-        END { for (ver in syms) print ver " { global:" syms[ver] " local: *; };" > base ".map" }
-      '
-      $CC -shared -fPIC -o "$stub" "$base.c" -Wl,--version-script="$base.map" \
-        -Wl,-soname,"$($READELF --dynamic "$real" | sed -n 's/.*(SONAME).*\[\(.*\)\]$/\1/p')"
-      diff <($NM --dynamic --defined-only "$real" | cut -d' ' -f2-) <($NM --dynamic --defined-only "$stub" | cut -d' ' -f2-)
-    done
-
-    mkdir "$sourceRoot/pkg-config"
-    cat >"$sourceRoot/pkg-config/cublas-${cudaMajorMinorVersion}.pc" <<'EOF'
-    cudaroot=/usr/local/cuda-${cudaMajorMinorVersion}
-    libdir=''${cudaroot}/lib
-    includedir=''${cudaroot}/include
-
-    Name: cublas
-    Description: CUDA Basic Linear Algebra Subprograms
-    Version: ${cudaMajorMinorVersion}
-    Libs: -L''${libdir} -lcublas
-    Cflags: -I''${includedir}
-    EOF
+    cp --recursive ${cudaRelease.src}/lib/stubs "$sourceRoot/lib/"
+    cp --recursive ${cudaRelease.src}/pkg-config "$sourceRoot/"
+    chmod --recursive u+w "$sourceRoot/lib/stubs" "$sourceRoot/pkg-config"
   '';
 
   meta = {
