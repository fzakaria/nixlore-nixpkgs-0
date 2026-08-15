From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terra: 1.2.1 -> 1.2.2
Date: Sat, 15 Aug 2026 23:20:42 +0000
Message-ID: <553153.patch.713bd11cca69@nixpkgs.nixlore.dev>
In-Reply-To: <553153@nixpkgs.nixlore.dev>
References: <553153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553153/commits/713bd11cca699aa54f402ede00e7f5e77157560d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/terralang/terra/compare/release-1.2.1...release-1.2.2
---
 pkgs/by-name/te/terra/package.nix | 45 ++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/te/terra/package.nix b/pkgs/by-name/te/terra/package.nix
index aaf91528b275..c9ace928418e 100644
--- a/pkgs/by-name/te/terra/package.nix
+++ b/pkgs/by-name/te/terra/package.nix
@@ -16,27 +16,27 @@
 }:
 
 let
-  # https://github.com/terralang/terra/blob/0776e640ba9eb20c7d5419686ef106a38d8e18a3/cmake/Modules/GetLuaJIT.cmake#L19
-  luajitRev = "04dca7911ea255f37be799c18d74c305b921c1a6";
+  # grep LUAJIT_COMMIT in cmake/Modules/GetLuaJIT.cmake
+  luajitRev = "14d8a7a27dc8c626ab9e7c7e9e50b6df6def4f03";
   luajitBase = "LuaJIT-${luajitRev}";
   luajitArchive = "${luajitBase}.tar.gz";
   luajitSrc = fetchFromGitHub {
     owner = "LuaJIT";
     repo = "LuaJIT";
     rev = luajitRev;
-    hash = "sha256-IvkOwyKXUqo++A0XalCKuS0uLj5PlTOUQX1qXDP6JBk=";
+    hash = "sha256-c2f9wCiDyC+G16ryLNcBp8nm+rLNXAsgafJgXHaQUTk=";
   };
 
   llvmPackages = llvmPackages_22;
   llvmMerged = symlinkJoin {
     name = "llvmClangMerged";
     paths = with llvmPackages; [
-      llvm.out
-      llvm.dev
-      llvm.lib
-      clang-unwrapped.out
-      clang-unwrapped.dev
-      clang-unwrapped.lib
+      llvm
+      (lib.getDev llvm)
+      (lib.getLib llvm)
+      clang-unwrapped
+      (lib.getDev clang-unwrapped)
+      (lib.getLib clang-unwrapped)
     ];
   };
 
@@ -45,7 +45,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "terra";
-  version = "1.2.1";
+  version = "1.2.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -54,10 +54,15 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "terralang";
     repo = "terra";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-K2AMNgqHBYIyPZ7wFocZcbQGlbrX7lyuks43pWqI4jU=";
+    hash = "sha256-DaV92X98GbVtOjp9rUEJTA8cZyCOqtzjAQd8idUOgoQ=";
   };
 
-  nativeBuildInputs = [ cmake ] ++ lib.optionals enableCUDA [ cudaPackages.cuda_nvcc ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals enableCUDA [
+    cudaPackages.cuda_nvcc
+  ];
   buildInputs = [
     llvmMerged
     ncurses
@@ -78,13 +83,15 @@ stdenv.mkDerivation (finalAttrs: {
       resourceDir = "${llvmMerged}/lib/clang/${lib.versions.major clangVersion}";
     in
     [
-      "-DHAS_TERRA_VERSION=0"
-      "-DTERRA_VERSION=${finalAttrs.version}"
-      "-DTERRA_LUA=luajit"
-      "-DTERRA_SKIP_LUA_DOWNLOAD=ON"
-      "-DCLANG_RESOURCE_DIR=${resourceDir}"
+      (lib.cmakeFeature "HAS_TERRA_VERSION" "0")
+      (lib.cmakeFeature "TERRA_VERSION" finalAttrs.version)
+      (lib.cmakeFeature "TERRA_LUA" "luajit")
+      (lib.cmakeBool "TERRA_SKIP_LUA_DOWNLOAD" true)
+      (lib.cmakeFeature "CLANG_RESOURCE_DIR" resourceDir)
     ]
-    ++ lib.optional enableCUDA "-DTERRA_ENABLE_CUDA=ON";
+    ++ lib.optionals enableCUDA [
+      (lib.cmakeBool "TERRA_ENABLE_CUDA" true)
+    ];
 
   doCheck = true;
   hardeningDisable = [ "fortify" ];
@@ -128,6 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Low-level counterpart to Lua";
     homepage = "https://terralang.org/";
+    downloadPage = "https://github.com/terralang/terra";
+    changelog = "https://github.com/terralang/terra/blob/${finalAttrs.src.tag}/CHANGES.md";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       jb55
