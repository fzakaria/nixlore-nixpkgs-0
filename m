From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] libint: lib.foldl -> lib.all
Date: Sun, 26 Oct 2025 11:13:02 +0000
Message-ID: <455792.patch.ed390b05e1dc@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/ed390b05e1dcd0e19cc9da0fed6b95eebec4ca76
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libint/default.nix | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
index 50140fcc6cb4..10fdee99458b 100644
--- a/pkgs/development/libraries/libint/default.nix
+++ b/pkgs/development/libraries/libint/default.nix
@@ -73,31 +73,19 @@ assert (eri2Deriv >= 0 && eri2Deriv <= 4);
 assert (eri3Deriv >= 0 && eri3Deriv <= 4);
 
 # Ensure valid arguments for generated angular momenta in ERI derivatives are used.
-assert (
-  builtins.length eriAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriAm)
-);
-assert (
-  builtins.length eri3Am == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3Am)
-);
-assert (
-  builtins.length eri2Am == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2Am)
-);
+assert (builtins.length eriAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eriAm);
+assert (builtins.length eri3Am == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri3Am);
+assert (builtins.length eri2Am == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri2Am);
 
 # Ensure valid arguments for generated angular momenta in optimised ERI derivatives are used.
 assert (
-  builtins.length eriOptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriOptAm)
+  builtins.length eriOptAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eriOptAm
 );
 assert (
-  builtins.length eri3OptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3OptAm)
+  builtins.length eri3OptAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri3OptAm
 );
 assert (
-  builtins.length eri2OptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2OptAm)
+  builtins.length eri2OptAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri2OptAm
 );
 
 # Ensure a valid derivative order for one-electron integrals
