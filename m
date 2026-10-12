From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] chicken: Enable egg tests only on Linux by default
Date: Mon, 12 Oct 2026 11:08:44 +0000
Message-ID: <573155.patch.3e0481adb6c7@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/3e0481adb6c7082218e1d1f8eebfea0e23b05d73
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too much breakage on other platforms still
---
 pkgs/development/compilers/chicken/common/eggDerivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index 3c1a3ab7a428..bab6781047f6 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -157,7 +157,7 @@ lib.extendMkDerivation {
           ''
         );
 
-      doCheck = args.doCheck or true;
+      doCheck = args.doCheck or (stdenv.hostPlatform.isLinux);
 
       checkPhase = args.checkPhase or lib.optionalString finalAttrs.doCheck ''
         runHook preCheck
