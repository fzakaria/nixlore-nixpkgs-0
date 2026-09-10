From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcad: add aarch64-darwin support
Date: Thu, 10 Sep 2026 19:46:26 +0000
Message-ID: <561986.patch.8c0f40d19ed7@nixpkgs.nixlore.dev>
In-Reply-To: <561986@nixpkgs.nixlore.dev>
References: <561986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561986/commits/8c0f40d19ed72040bd10e8ca071d1c29a320c553
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: formatting
---
 pkgs/by-name/mi/microcad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
index b731861af064..d772e1b81630 100644
--- a/pkgs/by-name/mi/microcad/package.nix
+++ b/pkgs/by-name/mi/microcad/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromCodeberg,
   rustPlatform,
   pkg-config,
@@ -7,7 +8,6 @@
   cmake,
   ninja,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microcad";
   version = "0.5.0";
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ninja
     pkg-config
   ];
-  buildInputs = [ wayland ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ wayland ];
   cargoBuildFlags = [
     "-p"
     "microcad-viewer"
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     mainProgram = "microcad";
     donationPage = "https://opencollective.com/microcad/donate";
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ fred441a ];
   };
 })
