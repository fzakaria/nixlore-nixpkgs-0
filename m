From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.libllvm: fix enablePolly = false
Date: Sun, 21 Sep 2025 00:11:09 +0000
Message-ID: <444806.patch.89baf5322593@nixpkgs.nixlore.dev>
In-Reply-To: <444806@nixpkgs.nixlore.dev>
References: <444806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444806/commits/89baf5322593ceb45ee3d1d19a295dcd398ad793
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting enablePolly = false was failing due to trying to patch a file that doesn't exist

> applying patch /nix/store/gr73nf6sca9nyzl88x58y3qxrav04yhd-polly-lit-cfg-add-libs-to-dylib-path.patch
> can't find file to patch at input line 5
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 6146c51e2d00..a4fd8d469ef5 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -206,8 +206,6 @@ stdenv.mkDerivation (
       ++ lib.optionals enablePolly [
         # Just like the `gnu-install-dirs` patch, but for `polly`.
         (getVersionFile "llvm/gnu-install-dirs-polly.patch")
-      ]
-      ++ [
         # Just like the `llvm-lit-cfg` patch, but for `polly`.
         (getVersionFile "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch")
       ]
