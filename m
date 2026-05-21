From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/nuclear & nixos/tests/nuclear: remove maintainer from package and test as requested
Date: Thu, 21 May 2026 17:57:42 +0000
Message-ID: <522744.patch.def7dd394fa2@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/def7dd394fa286828b924d3bd60df71286ad9a54
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/tests/nuclear.nix             | 6 +++---
 pkgs/by-name/nu/nuclear/package.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/nuclear.nix b/nixos/tests/nuclear.nix
index 44bd7a3abb1d..82f35a698330 100644
--- a/nixos/tests/nuclear.nix
+++ b/nixos/tests/nuclear.nix
@@ -1,5 +1,7 @@
-{ lib, pkgs, ... }:
+{ pkgs, ... }:
 {
+  meta.maintainers = [ ];
+
   name = "nuclear";
 
   nodes.machine =
@@ -19,8 +21,6 @@
       fonts.packages = with pkgs; [ dejavu_fonts.minimal ];
     };
 
-  meta.maintainers = with lib.maintainers; [ NotAShelf ];
-
   enableOCR = true;
 
   testScript = ''
diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 8a14dd7fbbfa..4f4d74749c81 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
       jq '.bundle.createUpdaterArtifacts = false' ${tauriConfJson} | sponge ${tauriConfJson}
     ''
-    # disable Tauri's built-in codesigning
+    # Disable Tauri's built-in codesigning
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       jq '.bundle.macOS.signingIdentity = null' ${tauriConfJson} | sponge ${tauriConfJson}
     '';
@@ -87,7 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Streaming music player that finds free music for you";
     homepage = "https://nuclear.js.org/";
     license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.NotAShelf ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "nuclear-music-player";
   };
