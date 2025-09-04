From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencl-clang: 15.0.1 -> 21.1.0
Date: Thu, 04 Sep 2025 23:19:19 +0000
Message-ID: <440272.patch.fdb5b45aec96@nixpkgs.nixlore.dev>
In-Reply-To: <440272@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272/commits/fdb5b45aec968c71368c7359fbedcc0e36074251
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opencl-clang/opencl-headers-dir.patch  | 39 +++++++++++++------
 pkgs/by-name/op/opencl-clang/package.nix      | 10 ++---
 2 files changed, 32 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clang/opencl-headers-dir.patch b/pkgs/by-name/op/opencl-clang/opencl-headers-dir.patch
index 70343b8ee197..5bf58e107415 100644
--- a/pkgs/by-name/op/opencl-clang/opencl-headers-dir.patch
+++ b/pkgs/by-name/op/opencl-clang/opencl-headers-dir.patch
@@ -1,25 +1,40 @@
 diff --git a/cl_headers/CMakeLists.txt b/cl_headers/CMakeLists.txt
-index 3dd2ea4..aeae6e9 100644
+index 6c8a73fdf2..fcf52806e7 100644
 --- a/cl_headers/CMakeLists.txt
 +++ b/cl_headers/CMakeLists.txt
-@@ -11,12 +11,14 @@ add_custom_command(
+@@ -18,19 +18,22 @@
  )
  endfunction(copy_file)
  
 -if(USE_PREBUILT_LLVM)
--    set(OPENCL_HEADERS_DIR
--      "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}/include/")
+-    if(EXISTS "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}/")
+-        set(OPENCL_HEADERS_DIR
+-        "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}/include/")
+-    elseif(EXISTS "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}/")
+-        set(OPENCL_HEADERS_DIR
+-            "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}/include/")
+-    else()
+-        message(FATAL_ERROR "[OPENCL-CLANG] Couldn't find prebuilt LLVM include directory.")
+-    endif()
 -else(USE_PREBUILT_LLVM)
 -    set(OPENCL_HEADERS_DIR "${CLANG_SOURCE_DIR}/lib/Headers")
 -endif(USE_PREBUILT_LLVM)
 +if(NOT DEFINED OPENCL_HEADERS_DIR)
-+  if(USE_PREBUILT_LLVM)
-+      set(OPENCL_HEADERS_DIR
-+        "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}/include/")
-+  else(USE_PREBUILT_LLVM)
-+      set(OPENCL_HEADERS_DIR "${CLANG_SOURCE_DIR}/lib/Headers")
-+  endif(USE_PREBUILT_LLVM)
++    if(USE_PREBUILT_LLVM)
++        if(EXISTS "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}/")
++            set(OPENCL_HEADERS_DIR
++            "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}.${LLVM_VERSION_MINOR}.${LLVM_VERSION_PATCH}/include/")
++        elseif(EXISTS "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}/")
++            set(OPENCL_HEADERS_DIR
++                "${LLVM_LIBRARY_DIRS}/clang/${LLVM_VERSION_MAJOR}/include/")
++        else()
++            message(FATAL_ERROR "[OPENCL-CLANG] Couldn't find prebuilt LLVM include directory.")
++        endif()
++    else(USE_PREBUILT_LLVM)
++        set(OPENCL_HEADERS_DIR "${CLANG_SOURCE_DIR}/lib/Headers")
++    endif(USE_PREBUILT_LLVM)
 +endif()
++
  copy_file(${OPENCL_HEADERS_DIR}/opencl-c.h opencl-c.h)
- 
- add_custom_target (
+ copy_file(${OPENCL_HEADERS_DIR}/opencl-c-base.h opencl-c-base.h)
+ copy_file(${CMAKE_CURRENT_SOURCE_DIR}/module.modulemap module.modulemap)
diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
index 3b9157221eca..0a7207da6c55 100644
--- a/pkgs/by-name/op/opencl-clang/package.nix
+++ b/pkgs/by-name/op/opencl-clang/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   cmake,
   git,
-  llvmPackages_15,
+  llvmPackages_21,
   spirv-llvm-translator,
   buildWithPatches ? true,
 }:
@@ -21,7 +21,7 @@ let
       '';
     });
 
-  llvmPkgs = llvmPackages_15;
+  llvmPkgs = llvmPackages_21;
   inherit (llvmPkgs) llvm;
   spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
   libclang = if buildWithPatches then passthru.libclang else llvmPkgs.libclang;
@@ -56,13 +56,13 @@ let
     };
   };
 
-  version = "15.0.3";
+  version = "21.1.0";
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "intel";
       repo = "opencl-clang";
       tag = "v${version}";
-      hash = "sha256-JkYFmnDh7Ot3Br/818aLN33COEG7+xyOf8OhdoJX9Cw=";
+      hash = "sha256-2v6Bc1DMQ3qtqfQZJcCgLTem4061AYuP7O/zF4A+UBU=";
     };
 
     patches = [
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DPREFERRED_LLVM_VERSION=${lib.getVersion llvm}"
-    "-DOPENCL_HEADERS_DIR=${lib.getLib libclang}/lib/clang/${lib.getVersion libclang}/include/"
+    "-DOPENCL_HEADERS_DIR=${lib.getLib libclang}/lib/clang/${lib.versions.major (lib.getVersion libclang)}/include/"
 
     "-DLLVMSPIRV_INCLUDED_IN_LLVM=OFF"
     "-DSPIRV_TRANSLATOR_DIR=${spirv-llvm-translator'}"
