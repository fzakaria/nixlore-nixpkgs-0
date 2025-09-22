From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/75] libint: lib.foldl -> lib.all
Date: Mon, 22 Sep 2025 23:31:43 +0000
Message-ID: <445357.patch.9dd084c9441a@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/9dd084c9441a296e79011a8b613a05a2dfc7ddbc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libint/default.nix | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
index 667dcd34b915..08b920f7e3fd 100644
--- a/pkgs/development/libraries/libint/default.nix
+++ b/pkgs/development/libraries/libint/default.nix
@@ -73,31 +73,19 @@ assert (eri2Deriv >= 0 && eri2Deriv <= 4);
 assert (eri3Deriv >= 0 && eri3Deriv <= 4);
 
 # Ensure valid arguments for generated angular momenta in ERI derivatives are used.
-assert (
-  builtins.length eriAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (builtins.map (a: a <= maxAm && a >= 0) eriAm)
-);
-assert (
-  builtins.length eri3Am == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (builtins.map (a: a <= maxAm && a >= 0) eri3Am)
-);
-assert (
-  builtins.length eri2Am == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (builtins.map (a: a <= maxAm && a >= 0) eri2Am)
-);
+assert (builtins.length eriAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eriAm);
+assert (builtins.length eri3Am == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri3Am);
+assert (builtins.length eri2Am == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri2Am);
 
 # Ensure valid arguments for generated angular momenta in optimised ERI derivatives are used.
 assert (
-  builtins.length eriOptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (builtins.map (a: a <= maxAm && a >= 0) eriOptAm)
+  builtins.length eriOptAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eriOptAm
 );
 assert (
-  builtins.length eri3OptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (builtins.map (a: a <= maxAm && a >= 0) eri3OptAm)
+  builtins.length eri3OptAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri3OptAm
 );
 assert (
-  builtins.length eri2OptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (builtins.map (a: a <= maxAm && a >= 0) eri2OptAm)
+  builtins.length eri2OptAm == eriDeriv + 1 && builtins.all (a: a <= maxAm && a >= 0) eri2OptAm
 );
 
 # Ensure a valid derivative order for one-electron integrals
