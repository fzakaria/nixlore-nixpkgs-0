From: "Vincent Vanlaer" <vincenttc@volkihar.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_23.flang-rt: fix missing llvm libc headers
Date: Mon, 10 Aug 2026 19:32:12 +0000
Message-ID: <551239.patch.a7853072e269@nixpkgs.nixlore.dev>
In-Reply-To: <551239@nixpkgs.nixlore.dev>
References: <551239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551239/commits/a7853072e2696e63d88c7e39eb5a15985f6d5de4
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/flang-rt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
index 01a1d6ca8584..4fa959576317 100644
--- a/pkgs/development/compilers/llvm/common/flang-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
         cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
         cp -r ${monorepoSrc}/flang "$out"
         cp -r ${monorepoSrc}/runtimes "$out"
+        cp -r ${monorepoSrc}/libc/ "$out"
       '';
 
   sourceRoot = "${finalAttrs.src.name}/runtimes";
