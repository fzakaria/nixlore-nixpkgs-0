From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] chicken: Disable checks in eggDerivation for (most) cross builds
Date: Mon, 12 Oct 2026 11:08:45 +0000
Message-ID: <573155.patch.9e380050ab1d@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/9e380050ab1d0f32b4c6fb9367a6d476fb8a8b3e
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only enable when build platform can execute host platform.
---
 pkgs/development/compilers/chicken/common/eggDerivation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index bab6781047f6..ca652193d8e3 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -157,7 +157,9 @@ lib.extendMkDerivation {
           ''
         );
 
-      doCheck = args.doCheck or (stdenv.hostPlatform.isLinux);
+      doCheck =
+        args.doCheck
+          or (stdenv.hostPlatform.isLinux && (stdenv.buildPlatform.canExecute stdenv.hostPlatform));
 
       checkPhase = args.checkPhase or lib.optionalString finalAttrs.doCheck ''
         runHook preCheck
