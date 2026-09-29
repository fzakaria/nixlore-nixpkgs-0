From: "Zorgosto" <zorgosto@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nym-vpn: update to 2026.13.0
Date: Tue, 29 Sep 2026 20:02:56 +0000
Message-ID: <568366.patch.1169ff6e5291@nixpkgs.nixlore.dev>
In-Reply-To: <568366@nixpkgs.nixlore.dev>
References: <568366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568366/commits/1169ff6e52916eca802824796276b5f95092665e
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nym-vpn/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ny/nym-vpn/package.nix b/pkgs/by-name/ny/nym-vpn/package.nix
index fe902746c08f..ac7520a12a65 100644
--- a/pkgs/by-name/ny/nym-vpn/package.nix
+++ b/pkgs/by-name/ny/nym-vpn/package.nix
@@ -28,13 +28,13 @@
 }:
 
 let
-  version = "2026.12.4";
+  version = "2026.13.0";
 
   src = fetchFromGitHub {
     owner = "nymtech";
     repo = "nym-vpn-client";
     tag = "nym-vpn-v${version}";
-    hash = "sha256-4zjoQRJ/IEdNoBf75B71XPDE3Kvih0lC8KiG6m7exP0=";
+    hash = "sha256-HmysMM4nt6bG6wScNF/a5XBbyJ50a25zlUpm0JGs6iE=";
   };
 
   app = rustPlatform.buildRustPackage (finalAttrs: {
@@ -44,14 +44,14 @@ let
     cargoRoot = "nym-vpn-app/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
 
-    cargoHash = "sha256-wJy6zF8SDPGP/jutCXivlNF80ML6i9R1ny0rW95dWi8=";
+    cargoHash = "sha256-FK7nx/I1yZz1BxMHbgC2abSZDCR85KltV73hJEFyeT0=";
 
     npmRoot = "nym-vpn-app";
 
     npmDeps = fetchNpmDeps {
       inherit (finalAttrs) src;
       sourceRoot = "${finalAttrs.src.name}/nym-vpn-app";
-      hash = "sha256-59MY02gMKhIulxjck5woQjvCz0s0yJHlODwIq/IYr/k=";
+      hash = "sha256-k2m8wPWwFe553tLMAQyfVqBKYzc6n8iKzZELExhrjrY=";
     };
 
     postPatch = ''
@@ -113,7 +113,7 @@ let
     cargoRoot = "nym-vpn-core";
     buildAndTestSubdir = finalAttrs.cargoRoot;
 
-    cargoHash = "sha256-CTz0OZlQYoA7J+ZzOJEj+ZV5dKpjH+C7fMgyNiKEGkY=";
+    cargoHash = "sha256-i4dx/+YPZuRN7NJqAPB65G8vbUpjOrf5Co9v57jv/d4=";
 
     cargoBuildFlags = [
       "--package"
