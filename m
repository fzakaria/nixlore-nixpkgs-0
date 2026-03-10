From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] triton-llvm: set MLIR_LINK_MLIR_DYLIB=ON to share so between mlir* tools
Date: Tue, 10 Mar 2026 19:17:12 +0000
Message-ID: <498618.patch.f3f894d6214a@nixpkgs.nixlore.dev>
In-Reply-To: <498618@nixpkgs.nixlore.dev>
References: <498618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498618/commits/f3f894d6214a88d6ce2d164649c6564fa9926387
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triton-llvm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 6bd87fe6f323..ba9389c8825c 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LLVM_INSTALL_UTILS" true)
     (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
     (lib.cmakeBool "LLVM_TOOL_LLVM_DRIVER_BUILD" true)
+    (lib.cmakeBool "MLIR_LINK_MLIR_DYLIB" true)
     (lib.cmakeBool "LLVM_INCLUDE_DOCS" (buildDocs || buildMan))
     (lib.cmakeBool "MLIR_INCLUDE_DOCS" (buildDocs || buildMan))
     (lib.cmakeBool "LLVM_BUILD_DOCS" (buildDocs || buildMan))
