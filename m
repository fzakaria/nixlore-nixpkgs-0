From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] llvmPackages.mlir: fix unpatched shebangs
Date: Thu, 17 Sep 2026 10:09:26 +0000
Message-ID: <564161.patch.548c92f45d05@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/548c92f45d0501cc0ac2e51a16a76d34c04105f0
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
