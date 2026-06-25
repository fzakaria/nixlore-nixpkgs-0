From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] alcom: migrate to finalAttrs
Date: Thu, 25 Jun 2026 16:08:54 +0000
Message-ID: <535321.patch.bc04f02413de@nixpkgs.nixlore.dev>
In-Reply-To: <535321@nixpkgs.nixlore.dev>
References: <535321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535321/commits/bc04f02413de2400eb123847fdf7f7b8495c1cbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b83f400a0fceccdf95877d109370b0dfe12e87d2)
---
 pkgs/by-name/al/alcom/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 3a6fb61495a3..30268c8c0e23 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -17,21 +17,18 @@
   webkitgtk_4_1,
 }:
 let
+  subdir = "vrc-get-gui";
+in
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alcom";
   version = "1.1.6";
-
   src = fetchFromGitHub {
     owner = "vrc-get";
     repo = "vrc-get";
-    tag = "gui-v${version}";
+    tag = "gui-v${finalAttrs.version}";
     hash = "sha256-TpVHE3e3dMdBOtPVKomKvg5tQf42QWik18k5oVD2Hms=";
   };
 
-  subdir = "vrc-get-gui";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version src;
-
   nativeBuildInputs = [
     cargo-about
     cargo-tauri.hook
@@ -56,8 +53,8 @@ rustPlatform.buildRustPackage {
   buildAndTestSubdir = subdir;
 
   npmDeps = fetchNpmDeps {
-    inherit src;
-    sourceRoot = "${src.name}/${subdir}";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/${subdir}";
     hash = "sha256-VyA2c2659Kg1DjLmmtvSAivltdraSBNArIu1XGENGmQ=";
   };
   npmRoot = subdir;
@@ -70,4 +67,4 @@ rustPlatform.buildRustPackage {
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "ALCOM";
   };
-}
+})
