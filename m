From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tytanic: improve package file structure
Date: Sat, 31 Jan 2026 17:09:46 +0000
Message-ID: <485667.patch.dc61f59cc011@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667/commits/dc61f59cc01179d73c9212b386ce89cc1f8fb489
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tytanic/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
index 067f6f0b96ef..e15520c79856 100644
--- a/pkgs/by-name/ty/tytanic/package.nix
+++ b/pkgs/by-name/ty/tytanic/package.nix
@@ -1,12 +1,12 @@
 {
-  lib,
-  stdenv,
-  rustPlatform,
   fetchFromGitHub,
   installShellFiles,
-  pkg-config,
-  openssl,
+  lib,
   nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
   testers,
   tytanic,
   versionCheckHook,
@@ -15,6 +15,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tytanic";
   version = "0.4.1";
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    OPENSSL_NO_VENDOR = true;
+    OPENSSL_NO_VENDOR = true; # From the typst package.
   };
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -54,7 +55,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
@@ -65,19 +68,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/typst-community/tytanic/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/typst-community/tytanic/releases";
     description = "Test runner for Typst projects";
     longDescription = ''
       Tytanic is a test runner for Typst projects. It helps you worry less about
       regressions and speeds up your development.
     '';
     homepage = "https://typst-community.github.io/tytanic/";
-    changelog = "https://github.com/typst-community/tytanic/releases/tag/v${finalAttrs.version}";
-    downloadPage = "https://github.com/typst-community/tytanic/releases";
     license = with lib.licenses; [
-      mit
       asl20
+      mit
     ];
     mainProgram = "tt";
-    maintainers = with lib.maintainers; [ apcamargo ];
+    maintainers = with lib.maintainers; [
+      apcamargo
+    ];
   };
 })
