From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: enable zstd support
Date: Sat, 18 Jul 2026 10:06:46 +0000
Message-ID: <543183.patch.855f32ee76f2@nixpkgs.nixlore.dev>
In-Reply-To: <543183@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183/commits/855f32ee76f213f7caaa0bbdfd5addbac03c7335
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 74badbfbd169..a6393d6c3a3c 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -20,6 +20,7 @@
   version,
   release_version,
   zlib,
+  zstd,
   which,
   sysctl,
   buildLlvmPackages,
@@ -276,6 +277,7 @@ stdenv.mkDerivation (
     propagatedBuildInputs = [
       ncurses
       zlib
+      zstd
     ];
 
     nativeCheckInputs = [
@@ -522,6 +524,10 @@ stdenv.mkDerivation (
         # multiple targets.
         (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${libbfd.plugin-api-header}/include")
       ]
+      ++ optionals (zstd != null) [
+        (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")
+        (lib.cmakeBool "LLVM_USE_STATIC_ZSTD" stdenv.hostPlatform.isStatic)
+      ]
       ++ optionals stdenv.hostPlatform.isDarwin [
         (lib.cmakeBool "LLVM_ENABLE_LIBCXX" true)
         (lib.cmakeBool "CAN_TARGET_i386" false)
