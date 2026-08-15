From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] llvmPackages.flang: enable strictDeps
Date: Sat, 15 Aug 2026 20:48:30 +0000
Message-ID: <553112.patch.be6b25a955b2@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/be6b25a955b23af3da069cc1bc46b561ffd643fb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/flang/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
index 5ddb77d74b2e..fbbae39d7365 100644
--- a/pkgs/development/compilers/llvm/common/flang/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang/default.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
     libllvm.dev
     mlir.dev
   ];
+
+  strictDeps = true;
+
   preConfigure = ''
     ls -l ${libllvm.dev}/lib/cmake/llvm/LLVMConfig.cmake
     ls -l ${libclang.dev}/lib/cmake/clang/ClangConfig.cmake
