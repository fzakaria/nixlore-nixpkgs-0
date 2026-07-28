From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openshadinglanguage: remove libclang as shared lib
Date: Tue, 28 Jul 2026 02:58:06 +0000
Message-ID: <546530.patch.fc6c01f1e4d2@nixpkgs.nixlore.dev>
In-Reply-To: <546530@nixpkgs.nixlore.dev>
References: <546530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546530/commits/fc6c01f1e4d22b934d1d4bda596a8d7cf96ab29f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems unnecessary since build succeeds, and OSL render in Blender
also succeeds.

It is necessary since adding libclang-cpp.so pulls in libLLVM, which we
are trying to avoid with LLVM_STATIC since it causes libLLVM conflicts
downstream in e.g. `pkgsRocm.blender`.

See https://github.com/NixOS/nixpkgs/issues/530702.
---
 .../libclang-no-shared.patch                  | 24 +++++++++++++++++++
 .../op/openshadinglanguage/package.nix        |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch

diff --git a/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch b/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch
new file mode 100644
index 000000000000..25eb8619fb3b
--- /dev/null
+++ b/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch
@@ -0,0 +1,24 @@
+diff --git a/src/cmake/modules/FindLLVM.cmake b/src/cmake/modules/FindLLVM.cmake
+index 56809dc3..b1a1ec1e 100644
+--- a/src/cmake/modules/FindLLVM.cmake
++++ b/src/cmake/modules/FindLLVM.cmake
+@@ -103,19 +103,6 @@ if (NOT LLVM_LIBRARY)
+     set (LLVM_LIBRARY "${LLVM_LIBRARIES}")
+ endif ()
+ 
+-execute_process (COMMAND ${LLVM_CONFIG} --shared-mode
+-       OUTPUT_VARIABLE LLVM_SHARED_MODE
+-       OUTPUT_STRIP_TRAILING_WHITESPACE)
+-if (LLVM_SHARED_MODE STREQUAL "shared")
+-    find_library ( _CLANG_CPP_LIBRARY
+-                   NAMES "clang-cpp"
+-                   PATHS ${LLVM_LIB_DIR}
+-                   NO_DEFAULT_PATH)
+-    if (_CLANG_CPP_LIBRARY)
+-        list (APPEND CLANG_LIBRARIES ${_CLANG_CPP_LIBRARY})
+-    endif ()
+-endif ()
+-
+ foreach (COMPONENT clangFrontend clangDriver clangSerialization
+                    clangParse clangSema clangAnalysis clangAST
+                    clangASTMatchers clangEdit clangLex
diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 2eb2dc65963c..c7a1fcb5c64a 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-edtYKN2obQexQtclrIUflm3upc14MhHQ7eLvit5Hqq0=";
   };
 
+  patches = [ ./libclang-no-shared.patch ];
+
   cmakeFlags = [
     (lib.cmakeBool "LLVM_STATIC" true)
     (lib.cmakeBool "USE_QT" false)
