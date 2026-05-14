From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskellPackages.liquid-fixpoint: wrap fixpoint with z3 and cvc5
Date: Thu, 14 May 2026 23:01:17 +0000
Message-ID: <520243.patch.67c253ed1e57@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243/commits/67c253ed1e57ed9bd8b6692386898749c979cc4d
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-nix.nix          | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 7ab8119e5845..81538bea3b43 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1115,7 +1115,9 @@ builtins.intersectAttrs super {
     testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.z3 ];
   }) super.smtlib-backends-process;
 
-  # overrideCabal because the tests need to execute the built executable "fixpoint"
+  # overrideCabal because
+  # - the tests need to execute the built executable "fixpoint"
+  # - the installed fixpoint executable starts an SMT solver at runtime
   liquid-fixpoint = overrideCabal (drv: {
     preCheck = ''
       export PATH=$PWD/dist/build/fixpoint:$PATH
@@ -1125,6 +1127,16 @@ builtins.intersectAttrs super {
       pkgs.cvc5
       pkgs.z3
     ];
+    buildTools = (drv.buildTools or [ ]) ++ [ pkgs.buildPackages.makeWrapper ];
+    postInstall = (drv.postInstall or "") + ''
+      wrapProgram $out/bin/fixpoint \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            pkgs.cvc5
+            pkgs.z3
+          ]
+        }"
+    '';
   }) super.liquid-fixpoint;
 
   # overrideCabal because
