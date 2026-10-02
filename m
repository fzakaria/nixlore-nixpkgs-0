From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] macaulay2: remove writableTmpDirAsHomeHook
Date: Fri, 02 Oct 2026 21:13:36 +0000
Message-ID: <569586.patch.44f2e9d056ad@nixpkgs.nixlore.dev>
In-Reply-To: <569586@nixpkgs.nixlore.dev>
References: <569586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569586/commits/44f2e9d056ad556915fe69728a3a26ba76f46984
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index dac4e220278b..c63285de0ca0 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -5,7 +5,6 @@
   makeWrapper,
   runCommand,
   stdenv,
-  writableTmpDirAsHomeHook,
 
   _4ti2,
   autoreconfHook,
@@ -255,23 +254,21 @@ stdenv.mkDerivation (finalAttrs: {
         {
           nativeBuildInputs = [
             finalAttrs.finalPackage
-            writableTmpDirAsHomeHook
           ];
         }
         ''
-          M2 --check 2 && touch $out
+          M2 -q --check 2 && touch $out
         '';
 
     all-packages =
-      runCommand "macaulay2-all-packages-test"
+      runCommand "macaulay2-all-package-tests"
         {
           nativeBuildInputs = [
             finalAttrs.finalPackage
-            writableTmpDirAsHomeHook
           ];
         }
         ''
-          M2 --check 3 && touch $out
+          M2 -q --check 3 && touch $out
         '';
   };
 
