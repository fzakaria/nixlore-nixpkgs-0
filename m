From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.{clang,lldb,llvm}-manpages: fix broken build
Date: Mon, 28 Sep 2026 02:40:45 +0000
Message-ID: <567728.patch.e580573baa49@nixpkgs.nixlore.dev>
In-Reply-To: <567728@nixpkgs.nixlore.dev>
References: <567728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567728/commits/e580573baa49e71b08982eb068c68ada6db0c48e
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These manpages packages have never built successfully because LLVM v23.1
introduced some internal `llvm_sphinx` Python module for docs in the
project. This module is present in `utils/docs/` and this directory is
required to be put into `PYTHONPATH` therefore. LLVM does put
`utils/docs/` to the `PYTHONPATH`, but it needs to see that Python
module.
---
 .../compilers/llvm/common/clang/default.nix   | 27 ++++++++++++++-----
 .../compilers/llvm/common/lldb/default.nix    | 14 ++++++++++
 .../compilers/llvm/common/llvm/default.nix    |  9 +++++++
 3 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index dce11c11eb5a..9e8972cf083e 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -38,12 +38,27 @@ stdenv.mkDerivation (
             strictDeps = true;
             __structuredAttrs = true;
           }
-          ''
-            mkdir -p "$out"
-            cp -r ${monorepoSrc}/cmake "$out"
-            cp -r ${monorepoSrc}/clang "$out"
-            ${lib.optionalString enableClangToolsExtra "cp -r ${monorepoSrc}/clang-tools-extra \"$out\""}
-          ''
+          (
+            ''
+              mkdir -p "$out"
+              cp -r ${monorepoSrc}/cmake "$out"
+              cp -r ${monorepoSrc}/clang "$out"
+              ${lib.optionalString enableClangToolsExtra "cp -r ${monorepoSrc}/clang-tools-extra \"$out\""}
+            ''
+            + lib.optionalString (lib.versionAtLeast release_version "23" && enableManpages) ''
+              # AddSphinxBuild.cmake sets PYTHONPATH to this roughly $out/clang/../llvm/../utils/docs
+              # The directory has to exist for PYTHONPATH's traversal
+              mkdir -p "$out/llvm"
+
+              # utils/docs contains an internal tooling Python module llvm_sphinx needed for building docs
+              mkdir -p "$out/utils"
+              cp -r ${monorepoSrc}/utils/docs "$out/utils/docs"
+
+              # The docs are referring to a file from mlir/utils/
+              mkdir -p "$out/mlir"
+              cp -r ${monorepoSrc}/mlir/utils "$out/mlir/utils"
+            ''
+          )
       else
         src;
 
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index ec43ac177fce..38ddbae4c1c9 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -61,6 +61,15 @@ stdenv.mkDerivation (
               mkdir -p "$out/llvm"
               cp -r ${monorepoSrc}/llvm/docs "$out/llvm/docs"
             ''
+            + lib.optionalString (lib.versionAtLeast release_version "23" && enableManpages) ''
+              # utils/docs contains an internal tooling Python module llvm_sphinx needed for building docs
+              mkdir -p "$out/utils"
+              cp -r ${monorepoSrc}/utils/docs "$out/utils/docs"
+
+              # The docs are referring to a file from mlir/utils/
+              mkdir -p "$out/mlir"
+              cp -r ${monorepoSrc}/mlir/utils "$out/mlir/utils"
+            ''
           )
       else
         src;
@@ -144,6 +153,11 @@ stdenv.mkDerivation (
       # so, we just ignore the resulting errors
       (lib.cmakeBool "SPHINX_WARNINGS_AS_ERRORS" false)
     ]
+    ++ lib.optionals (lib.versionAtLeast release_version "23" && enableManpages) [
+      # This could be done differently, but this is to keep some consistency with Clang and LLVM manpage packages
+      # Unlike Clang's CMakeLists.txt, LLDB's doesn't set LLVM_MAIN_SRC_DIR to ${CMAKE_CURRENT_SOURCE_DIR}/../llvm
+      (lib.cmakeOptionType "path" "LLVM_BUILD_MAIN_SRC_DIR" "${finalAttrs.finalPackage.src}/llvm")
+    ]
     ++ lib.optionals finalAttrs.finalPackage.doCheck [
       (lib.cmakeFeature "LLDB_TEST_C_COMPILER" "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc")
       (lib.cmakeFeature "LLDB_TEST_CXX_COMPILER" "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++")
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 6bde3d2a6d9c..6ab7d1033005 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -107,6 +107,15 @@ stdenv.mkDerivation (
             + lib.optionalString (lib.versionAtLeast release_version "21") ''
               cp -r ${monorepoSrc}/libc "$out"
             ''
+            + lib.optionalString (lib.versionAtLeast release_version "23" && enableManpages) ''
+              # utils/docs contains an internal tooling Python module llvm_sphinx needed for building docs
+              mkdir -p "$out/utils"
+              cp -r ${monorepoSrc}/utils/docs "$out/utils/docs"
+
+              # The docs are referring to a file from mlir/utils/
+              mkdir -p "$out/mlir"
+              cp -r ${monorepoSrc}/mlir/utils "$out/mlir/utils"
+            ''
           )
       else
         src;
