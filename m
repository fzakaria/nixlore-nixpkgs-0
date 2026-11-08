From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] shore: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 14:10:31 +0000
Message-ID: <584958.patch.7eb4b330b968@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958/commits/7eb4b330b96823772cfba9e378c4fb21b7f837af
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sh/shore/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shore/package.nix b/pkgs/by-name/sh/shore/package.nix
index 0ecf8b259904..9664182b93f5 100644
--- a/pkgs/by-name/sh/shore/package.nix
+++ b/pkgs/by-name/sh/shore/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  oniguruma,
+  sqlite,
   versionCheckHook,
 }:
 
@@ -11,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shore";
   version = "0.1.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "MoonKraken";
     repo = "shore";
@@ -20,20 +24,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-HYdTODIHA1TGhu6BKrKFkvBlGtqVt89wYX9Ehn0EOC0=";
 
-  env.OPENSSL_NO_VENDOR = true;
-
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
     openssl
+    oniguruma
+    sqlite
   ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   meta = {
     description = "CLI-based frontend for inference providers with vim inspired keybindings";
