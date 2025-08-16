From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] llvmPackages_13.*: unpin GCC
Date: Sat, 16 Aug 2025 04:22:32 +0000
Message-ID: <434139.patch.5a3155ec8617@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139/commits/5a3155ec8617e838d83ad84a5d1ba5c6dcd20851
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added to LLVM 6, 8, 9, 10, 13, and 14 (but no others) in
695fe131c264a3cc244c9b07c71335f07bb92452, and then I guess gradually
got removed from all of them except 13. Anyway, I successfully built
`llvmPackages_13.stdenv` with the default GCC.
---
 pkgs/development/compilers/llvm/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 41c1db1c66eb..49c1e4950e20 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -5,7 +5,6 @@
   buildPackages,
   targetPackages,
   stdenv,
-  gcc12Stdenv,
   pkgs,
   recurseIntoAttrs,
   # This is the default binutils, but with *this* version of LLD rather
@@ -81,13 +80,6 @@ let
               ;
           }
           // packageSetArgs # Allow overrides.
-          // {
-            stdenv =
-              if (lib.versions.major release_version == "13" && stdenv.cc.cc.isGNU or false) then
-                gcc12Stdenv
-              else
-                stdenv; # does not build with gcc13
-          }
         )
       )
     );
