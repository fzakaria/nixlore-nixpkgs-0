From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.libcxx: backport patch to fix build for wasm32-wasip1
Date: Sat, 05 Dec 2026 00:14:48 +0000
Message-ID: <597728.patch.5bf632b5aaf0@nixpkgs.nixlore.dev>
In-Reply-To: <597728@nixpkgs.nixlore.dev>
References: <597728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597728/commits/5bf632b5aaf069c08abecba78e758f2d1f74c435
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/llvm/llvm-project/pull/194317 broke this
upstream, which breaks construction of the wasi sysroot for firefox's
rlbox under llvm 23. backport the patch which fixed this upstream, which
has ben applied to main (llvm 24) but not 23.
---
 .../compilers/llvm/common/libcxx/default.nix      | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0273026d0e81..3fadabc420df 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -17,7 +17,6 @@
   libunwind,
   enableShared ? stdenv.hostPlatform.hasSharedLibraries,
   devExtraCmakeFlags ? [ ],
-  substitute,
   fetchpatch,
 }:
 
@@ -140,6 +139,20 @@ stdenv.mkDerivation (finalAttrs: {
     else
       src;
 
+  patches = lib.optionals (lib.versions.major release_version == "23") [
+    # fixes pkgsCross.wasm32-wasip1.llvmPackages_23.libcxx.
+    # backport of https://github.com/llvm/llvm-project/pull/238740
+    #
+    # wasi-sdk, which is used by firefox, applies a similar patch, so this
+    # shouldn't cause issues there.
+    # https://github.com/WebAssembly/wasi-sdk/blob/47cb90837df825803264d352e414969b39a24120/src/llvm-undo-part-of-194317.patch
+    (fetchpatch {
+      name = "fix-locale_base-on-generic-unix.patch";
+      url = "https://github.com/llvm/llvm-project/commit/3c43f29661896475b66daddbe57dd30e1d0e6ed1.patch";
+      hash = "sha256-FI2HgDGAxr0U0n3+mvbeGn2R3ci3YWN2lrRpuhthJ2o=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
