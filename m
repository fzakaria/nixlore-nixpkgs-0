From: "acture" <acturea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flang: init at 20.x
Date: Fri, 25 Jul 2025 12:44:21 +0000
Message-ID: <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306/commits/0075e5fa7952d3200d172dee0a0cd9f207663ab4
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         |  5 +
 .../compilers/llvm/common/flang/default.nix   | 95 +++++++++++++++++++
 .../llvm/common/flang/dummy_target_19+.patch  | 27 ++++++
 pkgs/top-level/all-packages.nix               |  5 +
 4 files changed, 132 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/common/flang/default.nix
 create mode 100644 pkgs/development/compilers/llvm/common/flang/dummy_target_19+.patch

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index ce8caa3f01bf..2fc33f526385 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -488,6 +488,11 @@ let
         {
           libclc = callPackage ./libclc { };
         }
+    // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "20") {
+      flang = callPackage ./flang {
+        mlir = tools.mlir;
+      };
+    }
   );
 
   libraries = lib.makeExtensible (
diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
new file mode 100644
index 000000000000..4a452c0dc962
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/flang/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  llvm_meta,
+  monorepoSrc,
+  release_version,
+  runCommand,
+  cmake,
+  libxml2,
+  libllvm,
+  ninja,
+  libffi,
+  libclang,
+  stdenv,
+  clang,
+  mlir,
+  version,
+  python3,
+  buildLlvmTools,
+  devExtraCmakeFlags ? [ ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flang";
+  inherit version;
+
+  src = runCommand "flang-src-${version}" { inherit (monorepoSrc) passthru; } ''
+    mkdir -p "$out"
+    cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/llvm "$out"
+    cp -r ${monorepoSrc}/clang "$out"
+    cp -r ${monorepoSrc}/mlir "$out"
+    cp -r ${monorepoSrc}/third-party "$out"
+    chmod -R +w $out/llvm
+  '';
+
+  patches = [
+    ./dummy_target_19+.patch
+  ];
+  patchFlags = [ "-p2" ];
+
+  sourceRoot = "${finalAttrs.src.name}/flang";
+
+  buildInputs = [
+    libffi
+    libxml2
+    libllvm
+    libclang
+    mlir
+  ];
+  nativeBuildInputs = [
+    cmake
+    clang
+    ninja
+    python3
+    libllvm.dev
+    mlir.dev
+  ];
+  preConfigure = ''
+    ls -l ${libllvm.dev}/lib/cmake/llvm/LLVMConfig.cmake
+    ls -l ${libclang.dev}/lib/cmake/clang/ClangConfig.cmake
+    ls -l ${mlir.dev}/lib/cmake/mlir/MLIRConfig.cmake
+  '';
+  cmakeFlags = [
+    (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
+    (lib.cmakeFeature "LLVM_DIR" "${libllvm.dev}/lib/cmake/llvm")
+    (lib.cmakeFeature "LLVM_TOOLS_BINARY_DIR" "${buildLlvmTools.tblgen}/bin/")
+    (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${buildLlvmTools.tblgen}/bin/llvm-lit")
+    (lib.cmakeFeature "CLANG_DIR" "${libclang.dev}/lib/cmake/clang")
+    (lib.cmakeFeature "MLIR_DIR" "${mlir.dev}/lib/cmake/mlir")
+    (lib.cmakeFeature "MLIR_TABLEGEN_EXE" "${buildLlvmTools.tblgen}/bin/mlir-tblgen")
+    (lib.cmakeFeature "MLIR_TABLEGEN_TARGET" "MLIR-TBLGen")
+    (lib.cmakeBool "LLVM_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "LLVM_ENABLE_PLUGINS" false)
+    (lib.cmakeBool "FLANG_STANDALONE_BUILD" true)
+    (lib.cmakeBool "LLVM_INCLUDE_EXAMPLES" false)
+    (lib.cmakeBool "FLANG_INCLUDE_TESTS" false)
+
+  ]
+  ++ devExtraCmakeFlags;
+
+  postUnpack = ''
+    chmod -R u+w -- $sourceRoot/..
+  '';
+
+  outputs = [ "out" ];
+  requiredSystemFeatures = [ "big-parallel" ];
+  meta = llvm_meta // {
+    homepage = "https://flang.llvm.org/";
+    description = "LLVM-based Fortran frontend";
+    license = lib.licenses.ncsa;
+    mainProgram = "flang";
+    maintainers = with lib.maintainers; [ acture ];
+  };
+})
diff --git a/pkgs/development/compilers/llvm/common/flang/dummy_target_19+.patch b/pkgs/development/compilers/llvm/common/flang/dummy_target_19+.patch
new file mode 100644
index 000000000000..ab09ef650416
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/flang/dummy_target_19+.patch
@@ -0,0 +1,27 @@
+diff --git a/flang/CMakeLists.txt b/flang/CMakeLists.txt
+index 070c39eb6e9a..168c97524943 100644
+--- a/flang/CMakeLists.txt
++++ b/flang/CMakeLists.txt
+@@ -1,6 +1,22 @@
+ cmake_minimum_required(VERSION 3.20.0)
+ set(LLVM_SUBPROJECT_TITLE "Flang")
+ 
++# Patch: define dummy mlir-tblgen target for TableGen.cmake
++if(DEFINED MLIR_TABLEGEN_EXE AND NOT TARGET mlir-tblgen)
++  add_executable(mlir-tblgen IMPORTED GLOBAL)
++  set_target_properties(mlir-tblgen PROPERTIES
++    IMPORTED_LOCATION "${MLIR_TABLEGEN_EXE}"
++  )
++endif()
++
++if(DEFINED MLIR_TABLEGEN_EXE AND NOT TARGET MLIR-TBLGen)
++  add_executable(MLIR-TBLGen IMPORTED GLOBAL)
++  set_target_properties(MLIR-TBLGen PROPERTIES
++    IMPORTED_LOCATION "${MLIR_TABLEGEN_EXE}"
++  )
++endif()
++
++
+ if(NOT DEFINED LLVM_COMMON_CMAKE_UTILS)
+   set(LLVM_COMMON_CMAKE_UTILS ${CMAKE_CURRENT_SOURCE_DIR}/../cmake)
+ endif()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a2b319170a0..eb7957239262 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5680,6 +5680,7 @@ with pkgs;
 
   mlir_16 = llvmPackages_16.mlir;
   mlir_17 = llvmPackages_17.mlir;
+  flang = llvmPackages_20.flang;
 
   libclc = llvmPackages.libclc;
   libllvm = llvmPackages.libllvm;
@@ -5717,6 +5718,7 @@ with pkgs;
       lldb_20 = llvmPackages_20.lldb;
       llvm_20 = llvmPackages_20.llvm;
       bolt_20 = llvmPackages_20.bolt;
+      flang_20 = llvmPackages_20.flang;
 
       llvmPackages_21 = llvmPackagesSet."21";
       clang_21 = llvmPackages_21.clang;
@@ -5724,6 +5726,7 @@ with pkgs;
       lldb_21 = llvmPackages_21.lldb;
       llvm_21 = llvmPackages_21.llvm;
       bolt_21 = llvmPackages_21.bolt;
+      flang_21 = llvmPackages_21.flang;
 
       mkLLVMPackages = llvmPackagesSet.mkPackage;
     })
@@ -5750,12 +5753,14 @@ with pkgs;
     lldb_20
     llvm_20
     bolt_20
+    flang_20
     llvmPackages_21
     clang_21
     lld_21
     lldb_21
     llvm_21
     bolt_21
+    flang_21
     mkLLVMPackages
     ;
 
