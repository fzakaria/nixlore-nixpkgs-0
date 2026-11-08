From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] presenterm: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 07:34:30 +0000
Message-ID: <584850.patch.e33426f236dc@nixpkgs.nixlore.dev>
In-Reply-To: <584850@nixpkgs.nixlore.dev>
References: <584850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584850/commits/e33426f236dc32e6cc62ee3c77c951fa9643e165
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pr/presenterm/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
index c4df31937611..b7833ee2d68c 100644
--- a/pkgs/by-name/pr/presenterm/package.nix
+++ b/pkgs/by-name/pr/presenterm/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
+  pkg-config,
+  oniguruma,
   versionCheckHook,
   nix-update-script,
 }:
@@ -11,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "presenterm";
   version = "0.16.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mfontanini";
     repo = "presenterm";
@@ -18,10 +22,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-mIJktrgBweaaLD2YaRcs0vP5hKRy/kMN/HEnwO323DA=";
   };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeBinaryWrapper
   ];
 
+  buildInputs = [ oniguruma ];
+
   cargoHash = "sha256-OlZXf8Wg32mXGDGbavLVf1ELoqqSmc8z9DNpvGOfAJ8=";
 
   checkFlags = [
