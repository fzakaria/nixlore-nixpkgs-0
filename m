From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] d-seams: add cage count test
Date: Fri, 16 Oct 2026 04:56:37 +0000
Message-ID: <574701.patch.09da22c12470@nixpkgs.nixlore.dev>
In-Reply-To: <574701@nixpkgs.nixlore.dev>
References: <574701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574701/commits/09da22c12470a1128deac3be18be4bff8a77aaf9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run seams on upstream's GenIce sI and sII unit cells and check the
textbook cage counts: 2 small cages for sI, 16 small and 8 large
for sII.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/d-/d-seams/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/d-/d-seams/package.nix b/pkgs/by-name/d-/d-seams/package.nix
index fb62d88736de..1e7456fb9efe 100644
--- a/pkgs/by-name/d-/d-seams/package.nix
+++ b/pkgs/by-name/d-/d-seams/package.nix
@@ -10,6 +10,7 @@
   lapack,
   catch2_3,
   minimage,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,6 +58,25 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dwith_minimage=enabled"
   ];
 
+  # A clathrate unit cell has a known number of cages: sI has 2 small (5^12),
+  # sII has 16 small and 8 large (5^12 6^4).
+  passthru.tests.cages =
+    runCommand "d-seams-test-cages" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+      ''
+        traj=${finalAttrs.src}/input/traj
+
+        check() {
+          echo "$1"
+          [[ "$1" == *"cages $2 "* ]] || { echo "expected $2 cages"; exit 1; }
+        }
+
+        check "$(seams cages $traj/genice_sI.lammpstrj --graph cutoff --signature 512)" 2
+        check "$(seams cages $traj/genice_sII.lammpstrj --graph cutoff --signature 512)" 16
+        check "$(seams cages $traj/genice_sII.lammpstrj --graph cutoff --signature 51264)" 8
+
+        touch $out
+      '';
+
   meta = {
     description = "Deferred Structural Elucidation Analysis for Molecular Simulations";
     homepage = "https://dseams.info";
