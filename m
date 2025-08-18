From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] bloaty: unpin LLVM
Date: Mon, 18 Aug 2025 05:48:03 +0000
Message-ID: <434642.patch.837c437e7336@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/837c437e73367564193e138539572f6e19f1890b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloaty/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
index fab4550cbdb0..a4e1e7f81294 100644
--- a/pkgs/by-name/bl/bloaty/package.nix
+++ b/pkgs/by-name/bl/bloaty/package.nix
@@ -11,7 +11,7 @@
   gtest,
   pkg-config,
   lit,
-  llvmPackages_16,
+  llvmPackages,
 }:
 let
   # Old vendored package which has no other use than here, so not packaged in nixpkgs.
@@ -35,8 +35,8 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DLIT_EXECUTABLE=${lit}/bin/lit"
-    "-DFILECHECK_EXECUTABLE=${llvmPackages_16.libllvm}/bin/FileCheck"
-    "-DYAML2OBJ_EXECUTABLE=${llvmPackages_16.libllvm}/bin/yaml2obj"
+    "-DFILECHECK_EXECUTABLE=${llvmPackages.libllvm}/bin/FileCheck"
+    "-DYAML2OBJ_EXECUTABLE=${llvmPackages.libllvm}/bin/yaml2obj"
   ];
 
   postPatch = ''
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
     capstone
     gtest
     lit
-    llvmPackages_16.libllvm
+    llvmPackages.libllvm
   ];
 
   doCheck = true;
