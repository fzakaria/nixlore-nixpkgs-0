From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] llvmPackages.libc: fix build
Date: Thu, 17 Sep 2026 10:09:27 +0000
Message-ID: <564161.patch.5e72586b4f1d@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/5e72586b4f1d0cf7b48b1bbaf42b0a87a5f642b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs the same patch as compiler-rt because it contains compiler-rt source.
---
 .../compilers/llvm/common/libc/default.nix         | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 462ad355317e..8ca32ce10079 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -6,6 +6,7 @@
   monorepoSrc ? null,
   version,
   release_version,
+  fetchpatch,
   runCommand,
   python3,
   python3Packages,
@@ -41,12 +42,20 @@ let
   needHdrGen = isFullBuild || lib.versionAtLeast release_version "22";
 in
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version patches;
+  inherit pname version;
 
   src = src';
 
   sourceRoot = "${finalAttrs.src.name}/runtimes";
 
+  # Linux removed `linux/scc.h`, which breaks building compiler-rt. Upstream LLVM has fixed it in LLVM 22 and 23.
+  patches =
+    patches
+    ++ lib.optional (lib.strings.versionOlder version "22.1.5") (fetchpatch {
+      url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch?full_index=1";
+      hash = "sha256-BJwFPeYCBO+PnUMMC/3GSYPgn0vczkkbdw5qcnURPbI=";
+    });
+
   nativeBuildInputs = [
     cmake
     python3
@@ -69,10 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
   prePatch = ''
     cd ../${finalAttrs.pname}
     chmod -R u+w ../
+    cd ..
   '';
 
   postPatch = ''
-    cd ../runtimes
+    cd runtimes
   '';
 
   postInstall =
