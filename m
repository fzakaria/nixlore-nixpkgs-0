From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] scooter: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 14:10:30 +0000
Message-ID: <584958.patch.cf94609d4120@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958/commits/cf94609d41208c2a666c93aa3f3f47a8e75bcf81
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sc/scooter/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scooter/package.nix b/pkgs/by-name/sc/scooter/package.nix
index 6119860cd873..20ac59c0fbc0 100644
--- a/pkgs/by-name/sc/scooter/package.nix
+++ b/pkgs/by-name/sc/scooter/package.nix
@@ -2,21 +2,30 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  oniguruma,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scooter";
   version = "0.10.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "thomasschafer";
     repo = "scooter";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cUnHwwJHi/m/xm8fMMmdm4IkcC648BHPzK/QvKadz5o=";
   };
 
   cargoHash = "sha256-ktrGw48yzcjqbNgK48iPjYZMsUEPrXvyWMVS62Xt1rA=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
   # Ensure that only the `scooter` package is built (excluding `xtask`)
   cargoBuildFlags = [
     "--package"
@@ -26,10 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Many tests require filesystem writes which fail in Nix sandbox
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Interactive find and replace in the terminal";
     homepage = "https://github.com/thomasschafer/scooter";
-    changelog = "https://github.com/thomasschafer/scooter/commits/v${finalAttrs.version}";
+    changelog = "https://github.com/thomasschafer/scooter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felixzieger ];
     mainProgram = "scooter";
