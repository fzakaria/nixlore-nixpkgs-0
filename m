From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.lldb: add cross-compilation support
Date: Sun, 17 May 2026 10:33:37 +0000
Message-ID: <521214.patch.aa4e6b2b9700@nixpkgs.nixlore.dev>
In-Reply-To: <521214@nixpkgs.nixlore.dev>
References: <521214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521214/commits/aa4e6b2b97008bcd3ded121ab8825a400fd96bef
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lldb/default.nix    | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index e146f1d896b8..ea3b8846d6c5 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   llvm_meta,
   release_version,
   cmake,
@@ -35,6 +36,13 @@ let
     name = "lldb-dap";
     version = "0.2.0";
   };
+  tblgen = buildPackages.llvmPackages.tblgen.override {
+    targets = [
+      "clang-tblgen"
+      "lldb-tblgen"
+      "llvm-tblgen"
+    ];
+  };
 in
 
 stdenv.mkDerivation (
@@ -79,6 +87,14 @@ stdenv.mkDerivation (
       ./lldb-add-include-cstdint.patch
     ];
 
+    postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      # The cpython setup-hook correctly sets the _PYTHON_SYSCONFIGDATA_NAME
+      # and _PYTHON_HOST_PLATFORM environment variables so the script which
+      # interogates sysconfig works correctly in the cross environment
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'NOT DEFINED ''${var} AND NOT CMAKE_CROSSCOMPILING' 'NOT DEFINED ''${var}'
+    '';
+
     nativeBuildInputs = [
       cmake
       ninja
@@ -95,6 +111,7 @@ stdenv.mkDerivation (
     ];
 
     buildInputs = [
+      python3
       ncurses
       zlib
       libedit
@@ -139,6 +156,10 @@ stdenv.mkDerivation (
       (lib.cmakeFeature "LLDB_TEST_C_COMPILER" "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc")
       (lib.cmakeFeature "-DLLDB_TEST_CXX_COMPILER" "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++")
     ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      (lib.cmakeFeature "LLVM_TABLEGEN" "${tblgen}/bin/llvm-tblgen")
+      (lib.cmakeFeature "LLDB_TABLEGEN_EXE" "${tblgen}/bin/lldb-tblgen")
+    ]
     ++ devExtraCmakeFlags;
 
     doCheck = false;
