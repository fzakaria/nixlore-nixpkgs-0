From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] cosmic-files: 1.8.0 -> 1.9.0
Date: Fri, 25 Sep 2026 01:55:56 +0000
Message-ID: <566696.patch.d32e20959f60@nixpkgs.nixlore.dev>
In-Reply-To: <566696@nixpkgs.nixlore.dev>
References: <566696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566696/commits/d32e20959f601464a788815980ef88a899f8f68b
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-files/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index 990e50771fb0..2943433a6520 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-files";
-  version = "1.8.0";
+  version = "1.9.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-files";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-AHb+DIoQ4LKE//QSFKxTbmmse1D9C6VYQ0vhiqnbFaY=";
+    hash = "sha256-QtCiyTkPPnN2fWTlX0y4Pxn43sn3djYN9IIv+O9ihKs=";
   };
 
-  cargoHash = "sha256-wO4tci+Ocd9sIwp2lQN7RNKc+XeqvlSJGdViQ+lVt4Q=";
+  cargoHash = "sha256-cqDRvByVLR3pcoTvQUeEjtAx+E2NSJQoZRlp6jOkfoI=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -59,6 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargoBuildFlags="$defaultCargoBuildFlags --package cosmic-files"
     runHook cargoBuildHook
 
+    cargoBuildFlags="$defaultCargoBuildFlags --package cosmic-files-thumbnailer"
+    runHook cargoBuildHook
+
     cargoBuildFlags="$defaultCargoBuildFlags --package cosmic-files-applet"
     runHook cargoBuildHook
 
@@ -73,6 +76,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargoTestFlags="$defaultCargoTestFlags --package cosmic-files"
     runHook cargoCheckHook
 
+    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files-thumbnailer"
+    runHook cargoCheckHook
+
     cargoTestFlags="$defaultCargoTestFlags --package cosmic-files-applet"
     runHook cargoCheckHook
 
