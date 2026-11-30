From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Mon, 30 Nov 2026 10:49:23 +0000
Message-ID: <595508.patch.1f0105f0b082@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508/commits/1f0105f0b0829b2ea34d3162c67bccc43cc57cb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://git.madhouse-project.org/iocaine/nam-shub-of-enki/compare/951fd3d6f9700bc87639f82551d0c2c1e6b7e8b3...e520001663ac99fc7ec2d37c7da9193d95e5c3f4
(cherry picked from commit 6d785ad1d0a1426caaaa91d354a5a41d1e28fa3a)
---
 pkgs/by-name/na/nam-shub-of-enki/package.nix | 47 +++++++++++++++-----
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
index 4d9c7f134852..7e8f27523b94 100644
--- a/pkgs/by-name/na/nam-shub-of-enki/package.nix
+++ b/pkgs/by-name/na/nam-shub-of-enki/package.nix
@@ -1,27 +1,47 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitea,
+  fetchFromForgejo,
+  rustPlatform,
   emacs,
   emacsPackagesFor,
   iocaine,
   just,
+  _experimental-update-script-combinators,
   unstableGitUpdater,
+  nix-update-script,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nam-shub-of-enki";
-  version = "0-unstable-2026-08-16";
+  version = "0-unstable-2026-11-13";
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
+  src = fetchFromForgejo {
     domain = "git.madhouse-project.org";
     owner = "iocaine";
     repo = "nam-shub-of-enki";
-    rev = "951fd3d6f9700bc87639f82551d0c2c1e6b7e8b3";
-    hash = "sha256-cJkmtIsSz/pxNkqgjUUjfbUcxZ9OV2EIRKpukEC8sFc=";
+    rev = "e520001663ac99fc7ec2d37c7da9193d95e5c3f4";
+    hash = "sha256-BPBE1FukoVNE5fCvYS54qMSBvtRvpt3Kuq2L+yOiJPs=";
+  };
+
+  pgpgpg = rustPlatform.buildRustPackage {
+    pname = "pgpgpg";
+    version = "0-unstable-2026-05-27";
+
+    __structuredAttrs = true;
+
+    src = fetchFromForgejo {
+      domain = "git.madhouse-project.org";
+      owner = "algernon";
+      repo = "pgpgpg";
+      rev = "84da504e55c4860a7d72b2c121b7a0ecc5b118ca";
+      hash = "sha256-FSbxmuFerb6hs24Ety1/YCQd876oDe4wo3Fbjh3Mcoo=";
+    };
+
+    cargoHash = "sha256-Askh1l/tt32JoWuwjE3vKy1/5q20v/5B/PlPQTTX2pA=";
   };
 
   nativeBuildInputs =
@@ -38,11 +58,10 @@ stdenvNoCC.mkDerivation {
     [
       just
       emacs'
+      finalAttrs.pgpgpg
     ];
 
-  nativeCheckInputs = [
-    iocaine
-  ];
+  nativeCheckInputs = [ iocaine ];
 
   doCheck = true;
 
@@ -55,7 +74,13 @@ stdenvNoCC.mkDerivation {
     cp -prd out/* $out/
   '';
 
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (unstableGitUpdater { hardcodeZeroVersion = true; })
+    (nix-update-script {
+      attrPath = "nam-shub-of-enki.pgpgpg";
+      extraArgs = [ "--version=branch" ];
+    })
+  ];
 
   meta = {
     description = "Bot detection and classification module for Iocaine";
@@ -79,4 +104,4 @@ stdenvNoCC.mkDerivation {
     inherit (iocaine.meta) platforms;
     homepage = "https://git.madhouse-project.org/iocaine/nam-shub-of-enki";
   };
-}
+})
