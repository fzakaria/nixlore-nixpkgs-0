From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] llvmPackages.llvm-libgcc: init
Date: Mon, 15 Sep 2025 05:02:57 +0000
Message-ID: <443065.patch.b4d1a9853867@nixpkgs.nixlore.dev>
In-Reply-To: <443065@nixpkgs.nixlore.dev>
References: <443065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443065/commits/b4d1a98538677d7b30db24fc4edf037f0247541a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         | 10 +++-
 .../llvm/common/llvm-libgcc/default.nix       | 57 +++++++++++++++++++
 2 files changed, 66 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 2a88fecc0b6e..85e4f916b05d 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -295,6 +295,7 @@ makeScopeWithSplicing' {
         ]
         ++ lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD) [
           targetLlvmPackages.libunwind
+          targetLlvmPackages.llvm-libgcc
         ];
         extraBuildCommands = mkExtraBuildCommands cc;
         nixSupport.cc-cflags = [
@@ -426,7 +427,6 @@ makeScopeWithSplicing' {
       );
 
       compiler-rt-no-libc = callPackage ./compiler-rt {
-        doFakeLibgcc = stdenv.hostPlatform.useLLVM or false;
         stdenv =
           # Darwin needs to use a bootstrap stdenv to avoid an infinite recursion when cross-compiling.
           if stdenv.hostPlatform.isDarwin then
@@ -467,6 +467,14 @@ makeScopeWithSplicing' {
         stdenv = overrideCC stdenv buildLlvmPackages.clangWithLibcAndBasicRt;
       };
 
+      llvm-libgcc = callPackage ./llvm-libgcc {
+        stdenv = overrideCC stdenv (
+          buildLlvmPackages.libcxxClang.override {
+            bintools = buildLlvmPackages.bintools;
+          }
+        );
+      };
+
       openmp = callPackage ./openmp { };
 
       mlir = callPackage ./mlir { };
diff --git a/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix b/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix
new file mode 100644
index 000000000000..affbf2edb668
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  llvm_meta,
+  src ? null,
+  monorepoSrc ? null,
+  runCommand,
+  release_version,
+  version,
+  cmake,
+  ninja,
+  libllvm,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "llvm-libgcc";
+  inherit version;
+
+  src =
+    if monorepoSrc != null then
+      runCommand "llvm-libgcc-src-${version}" { inherit (monorepoSrc) passthru; } ''
+        mkdir -p "$out"
+        cp -r ${monorepoSrc}/cmake "$out"
+        cp -r ${monorepoSrc}/llvm-libgcc "$out"
+        cp -r ${monorepoSrc}/compiler-rt "$out"
+        cp -r ${monorepoSrc}/libunwind "$out"
+        cp -r ${monorepoSrc}/runtimes "$out"
+        cp -r ${monorepoSrc}/third-party "$out"
+      ''
+    else
+      src;
+
+  sourceRoot = "${finalAttrs.src.name}/llvm-libgcc";
+
+  cmakeFlags = [
+    (lib.cmakeBool "LLVM_LIBGCC_EXPLICIT_OPT_IN" true)
+    (lib.cmakeBool "COMPILER_RT_USE_LLVM_UNWINDER" stdenv.hostPlatform.useLLVM)
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    libllvm.dev
+    python3
+  ];
+
+  meta = llvm_meta // {
+    description = "GCC compatibility for LLVM";
+  };
+})
