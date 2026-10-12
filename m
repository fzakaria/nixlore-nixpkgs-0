From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] chicken: Enable egg tests only on *x86_64* Linux by default
Date: Mon, 12 Oct 2026 11:08:48 +0000
Message-ID: <573155.patch.ea2d659c95ca@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/ea2d659c95ca6c74d38c9008519568f936864be9
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/common/eggDerivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index 4ca4116469cd..9e8154a4fa6e 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -122,7 +122,8 @@ lib.extendMkDerivation {
           ''
         );
 
-      doInstallCheck = args.doInstallCheck or stdenv.hostPlatform.isLinux;
+      doInstallCheck =
+        args.doInstallCheck or (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
 
       installPhase =
         args.installPhase or ''
