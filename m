From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.haskell.ghcWithPackages: verify -fllvm works with useLLVM
Date: Tue, 09 Sep 2025 13:47:28 +0000
Message-ID: <441471.patch.d1bc568af243@nixpkgs.nixlore.dev>
In-Reply-To: <441471@nixpkgs.nixlore.dev>
References: <441471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441471/commits/d1bc568af24346f8af5d50277c58679c9e40c71c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this test also succeeds in pkgsCross though using a stdenv
with cc is crucial, since its setup hooks are required for -lgmp to work.

Maybe this is something we should look at for GHC again, maybe we can
add extra entries to the package db, so it passes the necessary -L flags
by itself?
---
 pkgs/test/haskell/ghcWithPackages/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/test/haskell/ghcWithPackages/default.nix b/pkgs/test/haskell/ghcWithPackages/default.nix
index c31721b9531e..e1140ae0b482 100644
--- a/pkgs/test/haskell/ghcWithPackages/default.nix
+++ b/pkgs/test/haskell/ghcWithPackages/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   runCommand,
+  runCommandCC,
   haskellPackages,
 }:
 
@@ -45,4 +46,21 @@ lib.recurseIntoAttrs {
 
         touch $out
       '';
+
+  use-llvm =
+    let
+      ghc = (haskellPackages.ghcWithPackages.override { useLLVM = true; }) (_: [ ]);
+    in
+    runCommandCC "ghc-with-packages-use-llvm"
+      {
+        nativeBuildInputs = [ ghc ];
+      }
+      ''
+        echo 'main = pure ()' > test.hs
+        # -ddump-llvm is unnecessary, but nice for visual feedback in the build log
+        ${ghc.targetPrefix}ghc --make -fllvm -keep-llvm-files -ddump-llvm test.hs
+        # Did we actually use the LLVM backend?
+        test -f test.ll
+        touch $out
+      '';
 }
