From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] neovim-unwrapped: bump wasmtime_36 -> wasmtime_48
Date: Sat, 10 Oct 2026 23:57:24 +0000
Message-ID: <572638.patch.6f16c17127ba@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638/commits/6f16c17127baa21770bb2d59e5d2f7cba4a2cfec
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 627b6f6e227d..f057ed4cf9e7 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -11,7 +11,7 @@
   unibilium,
   utf8proc,
   tree-sitter,
-  wasmtime_36,
+  wasmtime_48,
   fetchurl,
   buildPackages,
   treesitter-parsers ? import ./treesitter-parsers.nix { inherit fetchurl; },
@@ -164,7 +164,7 @@ stdenv.mkDerivation (
       utf8proc
     ]
     ++ lib.optionals wasmSupport [
-      wasmtime_36
+      wasmtime_48
     ]
     ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
       # Provide libintl for non-glibc platforms
@@ -198,7 +198,7 @@ stdenv.mkDerivation (
       lib.optionalString wasmSupport ''
         substituteInPlace src/nvim/CMakeLists.txt \
           --replace-fail \
-            'find_package(Wasmtime 36.0.6 EXACT REQUIRED)' \
+            'find_package(Wasmtime 36.0 EXACT REQUIRED)' \
             'find_package(Wasmtime REQUIRED)'
       ''
       # nvim --version output retains compilation flags and references to build tools
@@ -231,8 +231,8 @@ stdenv.mkDerivation (
     ++ lib.optionals wasmSupport [
       # FindWasmtime has no pkg-config fallback.
       (lib.cmakeBool "ENABLE_WASMTIME" true)
-      (lib.cmakeFeature "WASMTIME_INCLUDE_DIR" "${lib.getDev wasmtime_36}/include")
-      (lib.cmakeFeature "WASMTIME_LIBRARY" "${lib.getLib wasmtime_36}/lib/libwasmtime${stdenv.hostPlatform.extensions.sharedLibrary}")
+      (lib.cmakeFeature "WASMTIME_INCLUDE_DIR" "${lib.getDev wasmtime_48}/include")
+      (lib.cmakeFeature "WASMTIME_LIBRARY" "${lib.getLib wasmtime_48}/lib/libwasmtime${stdenv.hostPlatform.extensions.sharedLibrary}")
     ]
     ++ (
       if lua.pkgs.isLuaJIT then
