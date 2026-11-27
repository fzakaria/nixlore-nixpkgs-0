From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] phpPackages.psalm: add update script
Date: Fri, 27 Nov 2026 15:22:27 +0000
Message-ID: <594224.patch.744297d7eef5@nixpkgs.nixlore.dev>
In-Reply-To: <594224@nixpkgs.nixlore.dev>
References: <594224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594224/commits/744297d7eef5212361261b8086b8af38054d73f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5780aeed810f5b15c902d030f22d683d8c9f8bc)
---
 .../php-packages/psalm/default.nix            | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 44a8f19b67fe..0f9874826f9b 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -5,20 +5,12 @@
   php,
   versionCheckHook,
   runCommand,
+  nix-update-script,
 }:
 
-let
-  version = "7.12.0";
-
-  # The PHAR file is only required to get the `composer.lock` file
-  psalm-phar = fetchurl {
-    url = "https://github.com/vimeo/psalm/releases/download/${version}/psalm.phar";
-    hash = "sha256-bWMkQ1N6ONcImYPRaxTX55hDSleOUB3YNC81ZWE20Xs=";
-  };
-in
 php.buildComposerProject2 (finalAttrs: {
   pname = "psalm";
-  inherit version;
+  version = "7.12.0";
 
   src = fetchFromGitHub {
     owner = "vimeo";
@@ -28,7 +20,7 @@ php.buildComposerProject2 (finalAttrs: {
   };
 
   composerLock = runCommand "composer.lock" { } ''
-    ${lib.getExe php} -r '$phar = new Phar("${psalm-phar}"); $phar->extractTo(".", "composer.lock");'
+    ${lib.getExe php} -r '$phar = new Phar("${finalAttrs.passthru.psalm-phar}"); $phar->extractTo(".", "composer.lock");'
     cp composer.lock $out
   '';
   vendorHash = "sha256-VBfc+jBfem/yCaj38UdV4aBkcvC9nZQ1qZEmOVt1WlE=";
@@ -36,6 +28,21 @@ php.buildComposerProject2 (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru = {
+    # The PHAR file is only required to get the `composer.lock` file
+    psalm-phar = fetchurl {
+      url = "https://github.com/vimeo/psalm/releases/download/${finalAttrs.version}/psalm.phar";
+      hash = "sha256-bWMkQ1N6ONcImYPRaxTX55hDSleOUB3YNC81ZWE20Xs=";
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage=psalm-phar"
+        # nix-update looks up the hash position of a fetchurl in fetchurl itself
+        "--override-filename=pkgs/development/php-packages/psalm/default.nix"
+      ];
+    };
+  };
+
   meta = {
     changelog = "https://github.com/vimeo/psalm/releases/tag/${finalAttrs.version}";
     description = "Static analysis tool for finding errors in PHP applications";
