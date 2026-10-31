From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cspell: 9.7.0 -> 10.4.0
Date: Sat, 31 Oct 2026 20:35:16 +0000
Message-ID: <581522.patch.032bf7283587@nixpkgs.nixlore.dev>
In-Reply-To: <581522@nixpkgs.nixlore.dev>
References: <581522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581522/commits/032bf72835879a0a3d837e7386ddd2228dbc324e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/streetsidesoftware/cspell/releases/tag/v10.4.0

Breaking change in 10.0.0: Node.js 20 support was dropped, Node.js
>= 22.18.0 is now required (nixpkgs ships a newer nodejs, so no impact).

Switch to pnpm_12 with fetcherVersion = 5 (upstream uses pnpm 12 and
fetcherVersion 3 is not supported with pnpm >= 11), build the internal
tsdown config explicitly since its postinstall script is not run, and
fetch the @internal/scripts workspace needed to build the cspell-types
schema.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/cs/cspell/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
index f08cdbd5bca9..bfa5032dc588 100644
--- a/pkgs/by-name/cs/cspell/package.nix
+++ b/pkgs/by-name/cs/cspell/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   nodejs,
-  pnpm_10,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
@@ -11,16 +11,19 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cspell";
-  version = "9.7.0";
+  version = "10.4.0";
 
   src = fetchFromGitHub {
     owner = "streetsidesoftware";
     repo = "cspell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WT2MlBtFazi7vC7+2Dx1Y0Z5B3j0tFT6jUajyqhxlDw=";
+    hash = "sha256-YrX0LPepN+nO/abqMFQpN9uuBnwrL5/ne/AznExi7yI=";
   };
 
-  pnpmWorkspaces = [ "cspell..." ];
+  pnpmWorkspaces = [
+    "cspell..."
+    "@internal/scripts"
+  ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -29,15 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-eQ9KiRSwWmfhCinYVP4ulQdAG6SOd9yyyOUWSwc5TV8=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-R2PlFAZPnt0L2Zvpbp8UTjqigbGHm+rvY5w6yTGZ9Qk=";
   };
 
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
   ];
 
   buildInputs = [
@@ -48,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # Build the internal tsdown config first, upstream does it in a postinstall script
+    pnpm --filter "@internal/tsdown" build
     pnpm --filter "cspell..." build
 
     runHook postBuild
@@ -64,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Re-install only production dependencies
     rm -rf node_modules packages/*/node_modules scripts/node_modules
-    pnpm config set nodeLinker hoisted
-    pnpm config set preferSymlinkedExecutables false
+    export pnpm_config_node_linker=hoisted
+    export pnpm_config_prefer_symlinked_executables=false
     pnpm --filter="cspell..." --offline --prod install
 
     mv ./package.json ./packages ./bin.mjs ./node_modules $out/lib/node_modules/cspell
