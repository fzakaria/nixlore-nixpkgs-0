From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] triton-llvm: set LLVM_TOOL_LLVM_DRIVER_BUILD=ON to use a single symlinked binary
Date: Tue, 10 Mar 2026 19:17:11 +0000
Message-ID: <498618.patch.f214e56c459b@nixpkgs.nixlore.dev>
In-Reply-To: <498618@nixpkgs.nixlore.dev>
References: <498618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498618/commits/f214e56c459b1058d5b5f3a0f63ed345e362dcbd
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triton-llvm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index cda6ce2340a4..6bd87fe6f323 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -126,6 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "LLVM_DEFAULT_TARGET_TRIPLE" stdenv.hostPlatform.config)
     (lib.cmakeBool "LLVM_INSTALL_UTILS" true)
     (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
+    (lib.cmakeBool "LLVM_TOOL_LLVM_DRIVER_BUILD" true)
     (lib.cmakeBool "LLVM_INCLUDE_DOCS" (buildDocs || buildMan))
     (lib.cmakeBool "MLIR_INCLUDE_DOCS" (buildDocs || buildMan))
     (lib.cmakeBool "LLVM_BUILD_DOCS" (buildDocs || buildMan))
