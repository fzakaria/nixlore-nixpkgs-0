From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: 0.4.5006 -> 0.4.5009; use pnpm 10
Date: Thu, 09 Jul 2026 17:23:56 +0000
Message-ID: <540061.patch.93faec9749f8@nixpkgs.nixlore.dev>
In-Reply-To: <540061@nixpkgs.nixlore.dev>
References: <540061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540061/commits/93faec9749f8745b7017aa8ddc8515a929de5c8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7b339a10ebc7eda8d36af425564ec06dc4f8209)
---
 pkgs/by-name/bl/bluesky-pds/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index 3b8b4081ba7d..c9db0432d2d5 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -4,7 +4,7 @@
   removeReferencesTo,
   srcOnly,
   python3,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
@@ -15,6 +15,7 @@
   lib,
   nix-update-script,
   cctools,
+  fetchpatch2,
 }:
 
 let
@@ -22,22 +23,30 @@ let
   nodejs = nodejs_24;
   nodeSources = srcOnly nodejs;
   pythonEnv = python3.withPackages (p: [ p.setuptools ]);
-  pnpm = pnpm_9;
+  pnpm = pnpm_10;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pds";
-  version = "0.4.5006";
+  version = "0.4.5009";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "pds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jb2qAB6P5KlRu4L99fcK/v0/Fspr8IFaFXuYg+PBxhM=";
+    hash = "sha256-3IEbVn7ThiVL7E2fXMHzsRSLT7Tm1eiX8bPQ88rJCvs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/service";
 
+  patchFlags = [ "-p2" ];
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/bluesky-social/pds/commit/f8de5f08900c42023b01a4d10995556f16d05145.patch?full_index=1";
+      hash = "sha256-E0mWvLWQ4lFjkFgqtmMIESpNH7PSAB/QpSqxIwsj6Q8=";
+    })
+  ];
+
   nativeBuildInputs = [
     makeBinaryWrapper
     nodejs
@@ -60,10 +69,12 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       sourceRoot
+      patchFlags
+      patches
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-YfwoUkTJJ2qANqwtSWKDGfFmahAtIDNyYFwCUE72oB0=";
+    hash = "sha256-BTSMmGhLpQ6KrI7/XfinRwe8ap7btIrPa55f6HB63M8=";
   };
 
   buildPhase = ''
