From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] llvmPackages.mlir: fix unpatched shebangs
Date: Fri, 18 Sep 2026 22:24:35 +0000
Message-ID: <564731.patch.f6d8f47ab5a8@nixpkgs.nixlore.dev>
In-Reply-To: <564731@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731/commits/f6d8f47ab5a89fcf78979f60fb3ed0f90eea5fe7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/mlir/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index 1727e16a54a5..68a9169d321b 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -8,6 +8,7 @@
   runCommand,
   cmake,
   ninja,
+  bashNonInteractive,
   libxml2,
   libllvm,
   version,
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     libllvm
     libxml2
   ];
