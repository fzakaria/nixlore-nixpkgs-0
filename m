From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-graphics-compiler: 2.40.13 -> 2.41.15
Date: Sat, 17 Oct 2026 12:41:01 +0000
Message-ID: <575234.patch.920cdc805f2b@nixpkgs.nixlore.dev>
In-Reply-To: <575234@nixpkgs.nixlore.dev>
References: <575234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575234/commits/920cdc805f2b5b3d7d6d19ede68f57bf43e6030f
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...low-llvm-free-nonheap-object-warning.patch | 14 ---------
 .../gcc15-llvm-header-fixes.patch             | 13 --------
 .../in/intel-graphics-compiler/package.nix    | 30 +++++++------------
 3 files changed, 10 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/in/intel-graphics-compiler/gcc15-allow-llvm-free-nonheap-object-warning.patch
 delete mode 100644 pkgs/by-name/in/intel-graphics-compiler/gcc15-llvm-header-fixes.patch

diff --git a/pkgs/by-name/in/intel-graphics-compiler/gcc15-allow-llvm-free-nonheap-object-warning.patch b/pkgs/by-name/in/intel-graphics-compiler/gcc15-allow-llvm-free-nonheap-object-warning.patch
deleted file mode 100644
index 90cd81176d12..000000000000
--- a/pkgs/by-name/in/intel-graphics-compiler/gcc15-allow-llvm-free-nonheap-object-warning.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/igc/IGC/common/LLVMWarningsPush.hpp b/igc/IGC/common/LLVMWarningsPush.hpp
-index 12874dfcc2..38acd80943 100644
---- a/igc/IGC/common/LLVMWarningsPush.hpp
-+++ b/igc/IGC/common/LLVMWarningsPush.hpp
-@@ -43,6 +43,9 @@
- #if __GNUC__ > 8
- #pragma GCC diagnostic ignored "-Winit-list-lifetime"
- #endif
-+#if __GNUC__ > 14
-+#pragma GCC diagnostic ignored "-Wfree-nonheap-object"
-+#endif
- #endif
- 
- #if defined(_WIN32) || defined(_WIN64)
diff --git a/pkgs/by-name/in/intel-graphics-compiler/gcc15-llvm-header-fixes.patch b/pkgs/by-name/in/intel-graphics-compiler/gcc15-llvm-header-fixes.patch
deleted file mode 100644
index d0b0964f5748..000000000000
--- a/pkgs/by-name/in/intel-graphics-compiler/gcc15-llvm-header-fixes.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/llvm-project/llvm/include/llvm/Support/Threading.h b/llvm-project/llvm/include/llvm/Support/Threading.h
-index ba6c531ab4..78aa5e7be5 100644
---- a/llvm-project/llvm/include/llvm/Support/Threading.h
-+++ b/llvm-project/llvm/include/llvm/Support/Threading.h
-@@ -18,7 +18,7 @@
- #include "llvm/ADT/StringRef.h"
- #include "llvm/Config/llvm-config.h" // for LLVM_ON_UNIX
- #include "llvm/Support/Compiler.h"
--#include <ciso646> // So we can check the C++ standard lib macros.
-+#include <version> // So we can check the C++ standard lib macros.
- #include <optional>
- 
- #if defined(_MSC_VER)
diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index f36a92c2197f..228f4d54b958 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -15,11 +15,11 @@
 }:
 
 let
-  llvmVersion = "17.0.6";
+  llvmVersion = "22.1.8";
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.40.13";
+  version = "2.41.15";
 
   # See the repository for expected versions:
   # <https://github.com/intel/intel-graphics-compiler/blob/v2.16.0/documentation/build_ubuntu.md#revision-table>
@@ -29,14 +29,14 @@ stdenv.mkDerivation rec {
       owner = "intel";
       repo = "intel-graphics-compiler";
       tag = "v${version}";
-      hash = "sha256-koc3ee6ItemDkNpWlBhJX8Dr8Wa4Zpvo08LxiR6BNLE=";
+      hash = "sha256-msKpMkzTyczjLIkmiLmw8QFrsnT6VsB+RDGRSBXHimA=";
     })
     (fetchFromGitHub {
       name = "llvm-project";
       owner = "llvm";
       repo = "llvm-project";
       tag = "llvmorg-${llvmVersion}";
-      hash = "sha256-8MEDLLhocshmxoEBRSKlJ/GzJ8nfuzQ8qn0X/vLA+ag=";
+      hash = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     })
     (fetchFromGitHub {
       name = "vc-intrinsics";
@@ -49,29 +49,19 @@ stdenv.mkDerivation rec {
       name = "opencl-clang";
       owner = "intel";
       repo = "opencl-clang";
-      tag = "v17.0.9";
-      hash = "sha256-hnwUBOy+NebhPyBf4GtsXHdzKEWAFsq8sj0ssIlGjtw=";
+      tag = "v22.1.4";
+      hash = "sha256-pd1HLp/PzSWJASkl+wMs0J+mwxojv79idXJx8s4ygaQ=";
     })
     (fetchFromGitHub {
       name = "llvm-spirv";
       owner = "KhronosGroup";
       repo = "SPIRV-LLVM-Translator";
-      tag = "v17.0.26";
-      hash = "sha256-Q3tUr4FjHDjDRCyOqOKyVx29mMz/88POHs2rWnjBGb4=";
+      tag = "v22.1.5";
+      hash = "sha256-5qqkYcG8JGaLldD9PvbMKUURPpucD44voezQlaQuPmk=";
     })
   ];
 
   patches = [
-    # Fix for GCC 15 by adding a previously-implicit `#include <cstdint>` and
-    # replacing `<ciso646>` with `<version>` in the the llvm directory. Based
-    # on https://github.com/intel/intel-graphics-compiler/pull/383.
-    ./gcc15-llvm-header-fixes.patch
-
-    # Fix for GCC 15 by disabling `-Werror` for `-Wfree-nonheap-object`
-    # warnings within LLVM. This is in accordance with IGC disabling warnings
-    # that originate from within LLVM (see `IGC/common/LLVMWarningsPush.hpp`).
-    ./gcc15-allow-llvm-free-nonheap-object-warning.patch
-
     ./fix-create-directories-to-apply-patches.diff
   ];
 
@@ -102,8 +92,8 @@ stdenv.mkDerivation rec {
     # "git am" wants to check the git history if the commit is already applied, but we do not have that.
     # "git apply" works very similar, but without a git history and supports the same options unlike patch.
     substituteInPlace llvm-project/llvm/projects/opencl-clang/cmake/modules/CMakeFunctions.cmake \
-      --replace-fail 'COMMAND ''${GIT_EXECUTABLE} am --3way --keep-non-patch --ignore-whitespace -C0 ' \
-                     'COMMAND ''${GIT_EXECUTABLE} apply --3way --ignore-whitespace -C0 '
+      --replace-fail 'COMMAND ''${GIT_EXECUTABLE} am --3way --keep-non-patch --ignore-whitespace' \
+                     'COMMAND ''${GIT_EXECUTABLE} apply --3way --ignore-whitespace -C0'
 
     # The build system only applies patches when the sources are in a Git repository.
     export HOME=$(mktemp -d)
