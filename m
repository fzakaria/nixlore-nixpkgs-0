From: "Felix Albrigtsen" <felix@albrigtsen.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: 7.1.2 -> 8.0.0
Date: Fri, 30 Oct 2026 20:04:03 +0000
Message-ID: <581113.patch.8bb246476707@nixpkgs.nixlore.dev>
In-Reply-To: <581113@nixpkgs.nixlore.dev>
References: <581113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581113/commits/8bb24647670762b4041604f2e5914658cfbbb4af
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update hashcat to https://github.com/hashcat/hashcat/releases/tag/v8.0.0

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/by-name/ha/hashcat/package.nix | 111 ++++++++++++----------------
 1 file changed, 48 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index 040b46a7a4b3..0d41a7ef08e6 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -2,55 +2,39 @@
   lib,
   stdenv,
   addDriverRunpath,
+  autoPatchelfHook,
   config,
   cudaPackages,
   cudaSupport ? config.cudaSupport,
   fetchurl,
-  makeWrapper,
-  minizip,
-  opencl-headers,
+  libiconv,
   ocl-icd,
+  opencl-headers,
   perl,
   python3,
   rocmPackages,
   rocmSupport ? config.rocmSupport,
-  xxhash,
-  zlib,
-  libiconv,
   versionCheckHook,
+  xz,
+  zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hashcat";
-  version = "7.1.2";
+  version = "8.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://hashcat.net/files/hashcat-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lUamMm10dTC0T8wHm6utQDBKh/MtPJCAAW1Ys5z8i5Y=";
+    hash = "sha256-1qdTPh4lCiNqi5nQtyXN122P3OdEx+6ssr9CIQ/kdhs=";
   };
 
-  postPatch = ''
-     # MACOSX_DEPLOYMENT_TARGET is defined by the enviroment
-     # Remove hardcoded paths on darwin
-    substituteInPlace src/Makefile \
-      --replace-fail "export MACOSX_DEPLOYMENT_TARGET" "#export MACOSX_DEPLOYMENT_TARGET" \
-      --replace-fail "/usr/bin/ar" "ar" \
-      --replace-fail "/usr/bin/sed" "sed" \
-      --replace-fail '-i ""' '-i'
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optionals (cudaSupport || rocmSupport) [
-    addDriverRunpath
-  ];
+  nativeBuildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
 
   buildInputs = [
-    minizip
     opencl-headers
     perl
     (python3.withPackages (
@@ -63,11 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
         simplejson
       ]
     ))
-    xxhash
-    zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
   ];
 
   makeFlags = [
@@ -75,8 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     "COMPTIME=1337"
     "VERSION_TAG=${finalAttrs.version}"
     "USE_SYSTEM_OPENCL=1"
-    "USE_SYSTEM_XXHASH=1"
-    "USE_SYSTEM_ZLIB=1"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform) [
     "IS_APPLE_SILICON='${if stdenv.hostPlatform.isAarch64 then "1" else "0"}'"
@@ -87,39 +64,47 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preFixup = ''
-    for f in $out/share/hashcat/OpenCL/*.cl; do
-      # Rewrite files to be included for compilation at runtime for opencl offload
-      sed "s|#include \"\(.*\)\"|#include \"$out/share/hashcat/OpenCL/\1\"|g" -i "$f"
-      sed "s|#define COMPARE_\([SM]\) \"\(.*\.cl\)\"|#define COMPARE_\1 \"$out/share/hashcat/OpenCL/\2\"|g" -i "$f"
-    done
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/ext_iconv.c \
+      --replace-fail \
+        '"/usr/lib/libiconv.2.dylib"' \
+        '"${libiconv}/lib/libiconv2.dylib"'
+
+    substituteInPlace src/ext_lzma.c \
+      --replace-fail \
+        '"liblzma.5.dylib"' \
+        '"${xz}/lib/liblzma.5.dylib"'
+
+    substituteInPlace src/ext_zlib.c \
+      --replace-fail \
+        '"libz.1.dylib"' \
+        '"${zlib}/lib/libz.1.dylib"'
+
+    substituteInPlace src/ext_zstd.c \
+      --replace-fail \
+        '"libzstd.1.dylib"' \
+        '"${zstd}/lib/libzstd.1.dylib"'
   '';
 
-  postFixup =
-    let
-      LD_LIBRARY_PATH = lib.makeLibraryPath (
-        [
-          ocl-icd
-        ]
-        ++ lib.optionals cudaSupport [
-          cudaPackages.cuda_nvrtc
-          cudaPackages.cuda_cudart
-        ]
-        ++ lib.optionals rocmSupport [
-          rocmPackages.clr
-        ]
-      );
-    in
-    ''
-      wrapProgram $out/bin/hashcat \
-        --prefix LD_LIBRARY_PATH : ${lib.escapeShellArg LD_LIBRARY_PATH}
-    ''
-    + lib.optionalString (cudaSupport || rocmSupport) ''
-      for program in $out/bin/hashcat $out/bin/.hashcat-wrapped; do
-        isELF "$program" || continue
-        addDriverRunpath "$program"
-      done
-    '';
+  appendRunpaths =
+    (
+      map (pkg: (lib.getLib pkg) + "/lib") [
+        libiconv
+        ocl-icd
+        xz
+        zlib
+        zstd
+      ]
+      ++ lib.optionals cudaSupport [
+        cudaPackages.cuda_nvrtc
+      ]
+      ++ lib.optionals rocmSupport [
+        rocmPackages.clr
+      ]
+    )
+    ++ [
+      "${addDriverRunpath.driverLink}/lib"
+    ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
