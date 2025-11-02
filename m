From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] piped: use stdenv, cleanup
Date: Sun, 02 Nov 2025 22:51:30 +0000
Message-ID: <457929.patch.2720054d06aa@nixpkgs.nixlore.dev>
In-Reply-To: <457929@nixpkgs.nixlore.dev>
References: <457929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457929/commits/2720054d06aa8ed31a11e17a3ccb8d01a977c8ba
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped/package.nix | 39 ++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index 0f5344adcef4..ac7d62d68ffe 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -1,16 +1,14 @@
 {
   lib,
-  buildNpmPackage,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
   pnpm_10,
-  fetchPnpmDeps,
   pnpmConfigHook,
-  fetchFromGitHub,
+  fetchPnpmDeps,
   nix-update-script,
 }:
-let
-  pnpm = pnpm_10;
-in
-buildNpmPackage rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "piped";
   version = "0-unstable-2026-09-11";
 
@@ -21,23 +19,36 @@ buildNpmPackage rec {
     hash = "sha256-dDdTUgxJb3/WXCf4os8Q2KzSljBGPXqKq2zOeyuT7pk=";
   };
 
-  nativeBuildInputs = [ pnpm ];
-  npmConfigHook = pnpmConfigHook;
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
-    cp dist $out -r
+
+    cp -r dist "$out"
+
     runHook postInstall
   '';
 
-  npmDeps = pnpmDeps;
+  strictDeps = true;
   pnpmDeps = fetchPnpmDeps {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
-      pnpm
       ;
+    pnpm = pnpm_10;
     fetcherVersion = 4;
     hash = "sha256-oEovHI8CcuOo6WaohMj3mEN/AbPOPUBGFE5q9NvCV0s=";
   };
@@ -53,4 +64,4 @@ buildNpmPackage rec {
     license = lib.licenses.agpl3Plus;
   };
 
-}
+})
