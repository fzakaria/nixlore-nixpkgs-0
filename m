From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] triton-llvm: build with BUILD_SHARED_LIBS to reduce output size
Date: Tue, 17 Mar 2026 01:58:10 +0000
Message-ID: <500596.patch.9a527eb63927@nixpkgs.nixlore.dev>
In-Reply-To: <500596@nixpkgs.nixlore.dev>
References: <500596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500596/commits/9a527eb639273c7e45387e83e65656c1cbb5221e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For x86_64-linux the directory tree size went from 1.8G down to ~200M.
---
 pkgs/by-name/tr/triton-llvm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index b8072db53644..38cc399601c4 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LLVM_INCLUDE_DOCS" (buildDocs || buildMan))
     (lib.cmakeBool "MLIR_INCLUDE_DOCS" (buildDocs || buildMan))
     (lib.cmakeBool "LLVM_BUILD_DOCS" (buildDocs || buildMan))
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     # Way too slow, only uses one core
     # (lib.cmakeBool "LLVM_ENABLE_DOXYGEN" (buildDocs || buildMan))
     (lib.cmakeBool "LLVM_ENABLE_SPHINX" (buildDocs || buildMan))
