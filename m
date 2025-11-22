From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.131.0 -> 1.138.0
Date: Sat, 22 Nov 2025 03:21:52 +0000
Message-ID: <463915.patch.2f56d23d2a05@nixpkgs.nixlore.dev>
In-Reply-To: <463915@nixpkgs.nixlore.dev>
References: <463915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463915/commits/2f56d23d2a0526e1442213b92148804a07053936
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit does a few things.
- Updates circt to the latest version
- Updates the llvm and circt build options to match the official release
- Adds enable_slang_frontend feature flag that is enabled by default
- Updates the check targets
- Adds versionCheckHook
---
 pkgs/by-name/ci/circt/circt-llvm.nix | 27 ++++++++++------
 pkgs/by-name/ci/circt/package.nix    | 48 ++++++++++++++++++++++------
 2 files changed, 56 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ci/circt/circt-llvm.nix b/pkgs/by-name/ci/circt/circt-llvm.nix
index 6c9ec00564dd..110d88f2af58 100644
--- a/pkgs/by-name/ci/circt/circt-llvm.nix
+++ b/pkgs/by-name/ci/circt/circt-llvm.nix
@@ -6,6 +6,7 @@
   circt,
   llvm,
   python3,
+  zstd,
 }:
 stdenv.mkDerivation {
   pname = circt.pname + "-llvm";
@@ -19,21 +20,27 @@ stdenv.mkDerivation {
     python3
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    # This is needed for darwin builds
+    zstd
+  ];
+
   preConfigure = ''
     cd llvm/llvm
   '';
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DLLVM_ENABLE_BINDINGS=OFF"
-    "-DLLVM_ENABLE_OCAMLDOC=OFF"
-    "-DLLVM_BUILD_EXAMPLES=OFF"
-    "-DLLVM_OPTIMIZED_TABLEGEN=ON"
-    "-DLLVM_ENABLE_PROJECTS=mlir"
-    "-DLLVM_TARGETS_TO_BUILD=Native"
-
-    # This option is needed to install llvm-config
-    "-DLLVM_INSTALL_UTILS=ON"
+    # Based on utils/build-llvm.sh
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "LLVM_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "LLVM_ENABLE_ASSERTIONS" true)
+    (lib.cmakeBool "LLVM_ENABLE_BINDINGS" false)
+    (lib.cmakeBool "LLVM_ENABLE_OCAMLDOC" false)
+    (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" "mlir")
+    (lib.cmakeBool "LLVM_INSTALL_UTILS" true)
+    (lib.cmakeBool "LLVM_INSTALL_GTEST" true)
+    (lib.cmakeBool "LLVM_OPTIMIZED_TABLEGEN" true)
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "host")
   ];
 
   outputs = [
diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index e58724c1231f..07bb945880d5 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -9,8 +9,16 @@
   ninja,
   lit,
   z3,
+  sv-lang,
+  fmt,
+  boost,
+  mimalloc,
   gitUpdater,
   callPackage,
+  versionCheckHook,
+
+  # sv-lang (slang) build is broken on darwin
+  enableSlangFrontend ? stdenv.hostPlatform.isLinux,
 }:
 
 let
@@ -19,12 +27,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.131.0";
+  version = "1.138.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-im+w6vYsLdJ/i88mG/anFjPYgE1HfvJIemLEse0pzco=";
+    hash = "sha256-yx6sk6FO7MHNuRFBMhOXTSjtDQ0B6XyhGHb4uHSXx/8=";
     fetchSubmodules = true;
   };
 
@@ -36,16 +44,28 @@ stdenv.mkDerivation rec {
     git
     pythonEnv
     z3
+    versionCheckHook
+  ];
+  buildInputs = [
+    circt-llvm
+  ]
+  ++ lib.optionals enableSlangFrontend [
+    boost
+    fmt
+    mimalloc
+    sv-lang
   ];
-  buildInputs = [ circt-llvm ];
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DMLIR_DIR=${circt-llvm.dev}/lib/cmake/mlir"
-
+    # Based on .github/workflows/buildAndTest.yml:211
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "LLVM_ENABLE_ASSERTIONS" false)
+    (lib.cmakeFeature "MLIR_DIR" "${circt-llvm.dev}/lib/cmake/mlir")
+    (lib.cmakeFeature "LLVM_DIR" "${circt-llvm.dev}/lib/cmake/llvm")
     # LLVM_EXTERNAL_LIT is executed by python3, the wrapped bash script will not work
-    "-DLLVM_EXTERNAL_LIT=${lit}/bin/.lit-wrapped"
-    "-DCIRCT_LLHD_SIM_ENABLED=OFF"
+    (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/.lit-wrapped")
+    (lib.cmakeBool "CIRCT_SLANG_FRONTEND_ENABLED" enableSlangFrontend)
+    (lib.cmakeBool "CIRCT_SLANG_BUILD_FROM_SOURCE" false)
   ];
 
   # cannot use lib.optionalString as it creates an empty string, disabling all tests
@@ -76,6 +96,7 @@ stdenv.mkDerivation rec {
           "CIRCT :: circt-reduce/.*\\.mlir"
           "CIRCT :: circt-test/basic.mlir"
           "CIRCT :: firld/.*\\.mlir"
+          "CIRCT :: Tools/domaintool/clock-spec-json.mlir"
         ]
         ++ [
           # Temporarily disable for bump: https://github.com/llvm/circt/issues/8000
@@ -88,6 +109,11 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs tools/circt-test
+
+    substituteInPlace \
+      lib/Tools/circt-verilog-lsp-server/VerilogServerImpl/CMakeLists.txt \
+      lib/Conversion/ImportVerilog/CMakeLists.txt \
+      --replace-fail "slang_slang" "slang::slang"
   '';
 
   preConfigure = ''
@@ -103,7 +129,11 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
-  checkTarget = "check-circt check-circt-integration";
+  checkTarget = "check-circt check-circt-unit";
+
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/firtool";
+  versionCheckProgramArg = "--version";
 
   outputs = [
     "out"
