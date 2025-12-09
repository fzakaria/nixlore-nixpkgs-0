From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crocoddyl: 3.1.0 -> 3.2.0
Date: Tue, 09 Dec 2025 16:17:34 +0000
Message-ID: <469333.patch.052dd99e06c6@nixpkgs.nixlore.dev>
In-Reply-To: <469333@nixpkgs.nixlore.dev>
References: <469333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469333/commits/052dd99e06c669b8a8b57c719569d54d5af38870
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/loco-3d/crocoddyl/compare/v3.1.0...v3.2.0
---
 pkgs/by-name/cr/crocoddyl/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index 5810ea69a711..8dbcf7d3f087 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -4,7 +4,7 @@
   doxygen,
   example-robot-data,
   fetchFromGitHub,
-  fetchpatch,
+  ffmpeg,
   ipopt,
   lapack,
   lib,
@@ -15,24 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crocoddyl";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "loco-3d";
     repo = "crocoddyl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m7UiCa8ydjsAIhsFiShTi3/JaKgq2TCQ1XYAMyTNg1U=";
+    hash = "sha256-EYvakM81Ot/AtXElJbcQNo7IydBtRgy+8a0cY06CzQ8=";
   };
 
-  patches = [
-    # ref. https://github.com/loco-3d/crocoddyl/pull/1440 merged upstream
-    (fetchpatch {
-      name = "add-missing-include.patch";
-      url = "https://github.com/loco-3d/crocoddyl/commit/6994bea7bb3ae6027f5b611ef1635768538150fd.patch";
-      hash = "sha256-XbQKRWpWm5Rk4figoA2swId4Pz2xKDpU4NFP46p8WO0=";
-    })
-  ];
-
   outputs = [
     "out"
     "doc"
@@ -54,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     pinocchio
   ];
 
+  checkInputs = [
+    ffmpeg
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_EXAMPLES" false)
@@ -72,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Crocoddyl optimal control library";
     homepage = "https://github.com/loco-3d/crocoddyl";
+    changelog = "https://github.com/loco-3d/crocoddyl/blob/devel/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       nim65s
