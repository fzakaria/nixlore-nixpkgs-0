From: "Tatu Argillander" <tatu.argillander@kouralabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtsls: use node 26
Date: Mon, 02 Nov 2026 17:47:16 +0000
Message-ID: <582328.patch.8b6499d4ede4@nixpkgs.nixlore.dev>
In-Reply-To: <582328@nixpkgs.nixlore.dev>
References: <582328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582328/commits/8b6499d4ede4d1c9890715d17e97991f90e84c62
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtsls/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
index e780472e5b27..6c95c6397564 100644
--- a/pkgs/by-name/vt/vtsls/package.nix
+++ b/pkgs/by-name/vt/vtsls/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  nodejs-slim_22,
+  nodejs-slim_26,
   gitMinimal,
   gitSetupHook,
   pnpm_11,
@@ -13,7 +13,7 @@
   runCommand,
 }:
 let
-  pnpm' = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
+  pnpm' = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtsls";
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs-slim_22
+    nodejs-slim_26
     # patches are applied with git during build
     gitMinimal
     gitSetupHook
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm'
   ];
 
-  buildInputs = [ nodejs-slim_22 ];
+  buildInputs = [ nodejs-slim_26 ];
 
   pnpmWorkspaces = [
     "@vtsls/language-server"
