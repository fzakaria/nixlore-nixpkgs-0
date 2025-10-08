From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccls: downgrade llvm version
Date: Wed, 08 Oct 2025 20:02:47 +0000
Message-ID: <450049.patch.4f449058eefa@nixpkgs.nixlore.dev>
In-Reply-To: <450049@nixpkgs.nixlore.dev>
References: <450049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450049/commits/4f449058eefa05b07f1ddbcf5c62908732ca6503
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccls/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/ccls/package.nix b/pkgs/by-name/cc/ccls/package.nix
index 5e40d5fc0f40..2ee8eb19e5f9 100644
--- a/pkgs/by-name/cc/ccls/package.nix
+++ b/pkgs/by-name/cc/ccls/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  llvmPackages,
+  llvmPackages_19,
   rapidjson,
   runtimeShell,
 }:
@@ -21,9 +21,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    llvmPackages.llvm.dev
+    llvmPackages_19.llvm.dev
   ];
-  buildInputs = with llvmPackages; [
+  buildInputs = with llvmPackages_19; [
     libclang
     llvm
     rapidjson
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     cmakeFlagsArray+=(-DCMAKE_CXX_FLAGS="-fvisibility=hidden -fno-rtti")
   '';
 
-  clang = llvmPackages.clang;
+  clang = llvmPackages_19.clang;
   shell = runtimeShell;
 
   postFixup = ''
