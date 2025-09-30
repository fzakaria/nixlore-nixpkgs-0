From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] casadi: drop abandoned clang_compiler interface
Date: Tue, 30 Sep 2025 17:16:54 +0000
Message-ID: <447543.patch.d2d5f2d8757d@nixpkgs.nixlore.dev>
In-Reply-To: <447543@nixpkgs.nixlore.dev>
References: <447543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447543/commits/d2d5f2d8757d04251e5368a42e16979857ea3d9f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luna <782440+LunNova@users.noreply.github.com>
---
 pkgs/by-name/ca/casadi/clang-19.diff | 35 ----------------------------
 pkgs/by-name/ca/casadi/package.nix   | 18 +++-----------
 2 files changed, 3 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/ca/casadi/clang-19.diff

diff --git a/pkgs/by-name/ca/casadi/clang-19.diff b/pkgs/by-name/ca/casadi/clang-19.diff
deleted file mode 100644
index e7706cb320ba..000000000000
--- a/pkgs/by-name/ca/casadi/clang-19.diff
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/casadi/interfaces/clang/clang_compiler.hpp b/casadi/interfaces/clang/clang_compiler.hpp
-index 7f54853..9f8d4b1 100644
---- a/casadi/interfaces/clang/clang_compiler.hpp
-+++ b/casadi/interfaces/clang/clang_compiler.hpp
-@@ -52,7 +52,7 @@
- #include "llvm/IR/LLVMContext.h"
- //#include "llvm/IR/Verifier.h"
- #include <llvm/Support/FileSystem.h>
--#include <llvm/Support/Host.h>
-+#include <llvm/TargetParser/Host.h>
- #include <llvm/Support/ManagedStatic.h>
- #include <llvm/Support/Path.h>
- #include <llvm/Support/TargetSelect.h>
-diff --git a/cmake/FindCLANG.cmake b/cmake/FindCLANG.cmake
-index 4edf60b..f23a348 100644
---- a/cmake/FindCLANG.cmake
-+++ b/cmake/FindCLANG.cmake
-@@ -16,7 +16,7 @@ set(CLANG_CXX_FLAGS "-fPIC -fvisibility-inlines-hidden -ffunction-sections -fdat
- set(CLANG_INCLUDE_DIR ${LLVM_INSTALL_PREFIX}/include)
- 
- # All clang libraries
--set(CLANG_DEP clangFrontend clangDriver clangCodeGen clangRewriteFrontend clangSerialization clangParse clangSema clangAnalysis clangEdit clangAST clangLex clangBasic ${LLVM_DEP})
-+set(CLANG_DEP clangFrontend clangDriver clangCodeGen clangRewriteFrontend clangSerialization clangParse clangSema clangAPINotes clangAnalysis clangEdit clangAST clangLex clangBasic ${LLVM_DEP})
- 
- # Get libraries
- set(CLANG_LIBRARIES)
-@@ -86,7 +86,7 @@ set(CLANG_INCLUDE_DIR ${CLANG_LLVM_INCLUDE_DIR})
- 
- # All clang libraries
- set(CLANG_DEP clangFrontend clangDriver clangCodeGen clangRewriteFrontend clangSerialization
--              clangParse clangSema clangAnalysis clangEdit clangAST clangLex clangBasic)
-+              clangParse clangSema clangAPINotes clangAnalysis clangEdit clangAST clangLex clangBasic)
- 
- # Get libraries
- foreach(D ${CLANG_DEP})
diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index c2a247525efc..fbaf8cf27e3c 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -48,10 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # update include file path and link with clangAPINotes
-    # https://github.com/casadi/casadi/issues/3969
-    ./clang-19.diff
-
     # Add missing include
     # ref. https://github.com/casadi/casadi/pull/4192
     (fetchpatch {
@@ -77,11 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
       "FATROP HPIPM" \
       "FATROP hpipm"
 
-    # nix provide lib/clang headers in libclang, not in llvm.
-    substituteInPlace casadi/interfaces/clang/CMakeLists.txt --replace-fail \
-      '$'{CLANG_LLVM_LIB_DIR} \
-      ${lib.getLib llvmPackages.libclang}/lib
-
     # help casadi find its own libs
     substituteInPlace casadi/core/casadi_os.cpp --replace-fail \
       "std::vector<std::string> search_paths;" \
@@ -108,11 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace casadi/interfaces/hpipm/hpipm_runtime.hpp --replace-fail \
       "d_print_exp_tran_mat" \
       "//d_print_exp_tran_mat"
-
-    # fix missing symbols
-    substituteInPlace cmake/FindCLANG.cmake --replace-fail \
-      "clangBasic)" \
-      "clangBasic clangASTMatchers clangSupport)"
   '';
 
   nativeBuildInputs = [
@@ -189,7 +175,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_TINYXML" true)
     (lib.cmakeBool "WITH_BUILD_DSDP" true) # not sure where this come from
     (lib.cmakeBool "WITH_DSDP" true)
-    (lib.cmakeBool "WITH_CLANG" true)
+    # "clang_compiler.cpp has basically been abandonded for several years", ref.
+    # https://github.com/casadi/casadi/issues/4225#issuecomment-3352552113
+    (lib.cmakeBool "WITH_CLANG" false) 
     (lib.cmakeBool "WITH_LAPACK" true)
     (lib.cmakeBool "WITH_QPOASES" true)
     (lib.cmakeBool "WITH_BLOCKSQP" true)
