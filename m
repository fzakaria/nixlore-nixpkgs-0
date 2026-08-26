From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qir-runner: 0.8.3 -> 0.9.6
Date: Wed, 26 Aug 2026 17:29:27 +0000
Message-ID: <556789.patch.49f48efb6151@nixpkgs.nixlore.dev>
In-Reply-To: <556789@nixpkgs.nixlore.dev>
References: <556789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556789/commits/49f48efb6151753f79be2ef13ec2a0df5c22b152
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/qir-alliance/qir-runner/releases/tag/v0.9.0
https://github.com/qir-alliance/qir-runner/releases/tag/v0.9.4
https://github.com/qir-alliance/qir-runner/releases/tag/v0.9.5
https://github.com/qir-alliance/qir-runner/releases/tag/v0.9.6

the switch to properly using `llvmPackages_20.llvm.dev` (for
llvm-config) in `nativeBuildInputs` and `llvmPackages_20.llvm` (for the
libraries) in `buildInputs` *should* fix the cross scenario, so we've
optimistically unmarked this as broken, though we do not currently have
the resources to cross-build llvm to test it.
---
 pkgs/by-name/qi/qir-runner/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/qi/qir-runner/package.nix b/pkgs/by-name/qi/qir-runner/package.nix
index aa7e194fd143..56662a0894fd 100644
--- a/pkgs/by-name/qi/qir-runner/package.nix
+++ b/pkgs/by-name/qi/qir-runner/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
-  llvmPackages_19,
+  llvmPackages_20,
   libffi,
   zlib,
   libxml2,
@@ -11,23 +10,24 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qir-runner";
-  version = "0.8.3";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "qir-alliance";
     repo = "qir-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k93I/DE8Jx0DbloBVNhKKay/L26H5TPX5yvkHKe/yBg=";
+    hash = "sha256-5RfcHlJvdRjWfG6RbvIeCoMuos7O3Avu44uGcuOcz90=";
   };
 
-  nativeBuildInputs = [ llvmPackages_19.llvm ];
+  nativeBuildInputs = [ llvmPackages_20.llvm.dev ];
   buildInputs = [
     libffi
     zlib
     libxml2
+    llvmPackages_20.llvm
   ];
 
-  cargoHash = "sha256-U/9oDOPhlSL1ViW1n5C4MWRvUvU4c/cuATLNIx7FkiM=";
+  cargoHash = "sha256-0CLYpdfu9T6db6tarDF7i5dkIXjSzsmvtN+yuqZvB6s=";
 
   meta = {
     description = "QIR bytecode runner to assist with QIR development and validation";
@@ -35,8 +35,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://qir-alliance.github.io/qir-runner";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.bbenno ];
-    # llvm-sys crate locates llvm by calling llvm-config
-    # which is not available when cross compiling
-    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 })
