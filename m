From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: 2026.09 -> 2026.10
Date: Thu, 05 Nov 2026 21:44:03 +0000
Message-ID: <583795.patch.32b00813de91@nixpkgs.nixlore.dev>
In-Reply-To: <583795@nixpkgs.nixlore.dev>
References: <583795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583795/commits/32b00813de918d55797c0003963f331f48cf1c0c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/squidowl/halloy/releases/tag/2026.10
diff: https://github.com/squidowl/halloy/compare/2026.9...2026.10
---
 pkgs/by-name/ha/halloy/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 409ef994a296..cb8da689d8d4 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -8,6 +8,7 @@
   makeBinaryWrapper,
   nix-update-script,
   openssl,
+  sqlite,
   pkg-config,
   rustPlatform,
   vulkan-loader,
@@ -21,16 +22,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "halloy";
-  version = "2026.9";
+  version = "2026.10";
 
   src = fetchFromGitHub {
     owner = "squidowl";
     repo = "halloy";
     tag = finalAttrs.version;
-    hash = "sha256-rIrmhrnM4UWZeDZVOyDu13WiTROcQWsDBztqeQzRbuQ=";
+    hash = "sha256-DgyS7uoLxXoH7NkcEohW9xbuWnm6VBbjIODBW3IGSUA=";
   };
 
-  cargoHash = "sha256-pyRh6zSle4ZCGUsf2R7YIhcBOT53WKBFA0JHWGA3Z5s=";
+  cargoHash = "sha256-S/6JHaAbT6aylj9qx40YEiMpN7Am8RFy2EpoYkbaWl4=";
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
