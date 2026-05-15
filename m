From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.lldb: add cross-compilation support
Date: Fri, 15 May 2026 23:25:34 +0000
Message-ID: <520654.patch.eea0a26dab55@nixpkgs.nixlore.dev>
In-Reply-To: <520654@nixpkgs.nixlore.dev>
References: <520654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520654/commits/eea0a26dab55fc6f740bb2ad1854a76ffe906d9e
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lldb/default.nix    | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index e146f1d896b8..97cd74f1f967 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildLlvmPackages,
   llvm_meta,
   release_version,
   cmake,
@@ -35,6 +36,12 @@ let
     name = "lldb-dap";
     version = "0.2.0";
   };
+  tblgen = buildLlvmPackages.tblgen.override {
+    targets = [
+      "lldb-tblgen"
+      "llvm-tblgen"
+    ];
+  };
 in
 
 stdenv.mkDerivation (
@@ -44,6 +51,8 @@ stdenv.mkDerivation (
     pname = "lldb";
     inherit version;
 
+    __structuredAttrs = true;
+
     src =
       if monorepoSrc != null then
         runCommand "lldb-src-${version}" { inherit (monorepoSrc) passthru; } (
@@ -73,11 +82,17 @@ stdenv.mkDerivation (
     patches = [
       ./gnu-install-dirs.patch
     ]
-    ++ lib.optional (lib.versions.major release_version == "18") [
-      # Fix build with gcc15
-      # https://github.com/llvm/llvm-project/commit/bb59f04e7e75dcbe39f1bf952304a157f0035314
-      ./lldb-add-include-cstdint.patch
-    ];
+    # Fix build with gcc15
+    # https://github.com/llvm/llvm-project/commit/bb59f04e7e75dcbe39f1bf952304a157f0035314
+    ++ lib.optional (lib.versions.major release_version == "18") ./lldb-add-include-cstdint.patch;
+
+    postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      # The cpython setup-hook correctly sets the _PYTHON_SYSCONFIGDATA_NAME
+      # and _PYTHON_HOST_PLATFORM environment variables so the script which
+      # interogates sysconfig works correctly in the cross environment
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'NOT DEFINED ''${var} AND NOT CMAKE_CROSSCOMPILING' 'NOT DEFINED ''${var}'
+    '';
 
     nativeBuildInputs = [
       cmake
@@ -95,6 +110,7 @@ stdenv.mkDerivation (
     ];
 
     buildInputs = [
+      python3
       ncurses
       zlib
       libedit
@@ -139,6 +155,10 @@ stdenv.mkDerivation (
       (lib.cmakeFeature "LLDB_TEST_C_COMPILER" "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc")
       (lib.cmakeFeature "-DLLDB_TEST_CXX_COMPILER" "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++")
     ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      (lib.cmakeFeature "LLVM_TABLEGEN" "${tblgen}/bin/llvm-tblgen")
+      (lib.cmakeFeature "LLDB_TABLEGEN_EXE" "${tblgen}/bin/lldb-tblgen")
+    ]
     ++ devExtraCmakeFlags;
 
     doCheck = false;
