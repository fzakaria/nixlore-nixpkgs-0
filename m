From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] llvmPackages: remove unnecessary use of `pkgs`
Date: Wed, 24 Sep 2025 00:19:11 +0000
Message-ID: <445668.patch.8b6e86acfbc0@nixpkgs.nixlore.dev>
In-Reply-To: <445668@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668/commits/8b6e86acfbc0aa28df1dfcc47b4d3d24e3a44483
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 617237089f9c..a4bdde8f06b9 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -212,7 +212,7 @@ makeScopeWithSplicing' {
           self.systemLibcxxClang
         else if stdenv.targetPlatform.useLLVM or false then
           self.clangUseLLVM
-        else if (pkgs.targetPackages.stdenv or args.stdenv).cc.isGNU then
+        else if (targetPackages.stdenv or stdenv).cc.isGNU then
           self.libstdcxxClang
         else
           self.libcxxClang;
