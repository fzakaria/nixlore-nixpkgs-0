From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] phpPackages.psalm: 7.12.0 -> 7.22.1
Date: Fri, 27 Nov 2026 15:22:28 +0000
Message-ID: <594224.patch.b308b7de8dca@nixpkgs.nixlore.dev>
In-Reply-To: <594224@nixpkgs.nixlore.dev>
References: <594224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594224/commits/b308b7de8dca85087693af2b3a2119d78ff4d44f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd3d46dad06fec36817833d91fe6008473044e92)
---
 pkgs/development/php-packages/psalm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 0f9874826f9b..991ff88a9fec 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "psalm";
-  version = "7.12.0";
+  version = "7.22.1";
 
   src = fetchFromGitHub {
     owner = "vimeo";
     repo = "psalm";
     tag = finalAttrs.version;
-    hash = "sha256-XKGOK/tY+MG2VdWFOy0OW5zuVJpYrdX6bBbckfR+c14=";
+    hash = "sha256-5MfhrUfZlIjz1VFz2R8HCAxSxGaFZsvLhcXFuelCbek=";
   };
 
   composerLock = runCommand "composer.lock" { } ''
     ${lib.getExe php} -r '$phar = new Phar("${finalAttrs.passthru.psalm-phar}"); $phar->extractTo(".", "composer.lock");'
     cp composer.lock $out
   '';
-  vendorHash = "sha256-VBfc+jBfem/yCaj38UdV4aBkcvC9nZQ1qZEmOVt1WlE=";
+  vendorHash = "sha256-hKlPZ0YLG7BD50KE3VgQ7HDr1HFKMOyugbfRaokOtxs=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -32,7 +32,7 @@ php.buildComposerProject2 (finalAttrs: {
     # The PHAR file is only required to get the `composer.lock` file
     psalm-phar = fetchurl {
       url = "https://github.com/vimeo/psalm/releases/download/${finalAttrs.version}/psalm.phar";
-      hash = "sha256-bWMkQ1N6ONcImYPRaxTX55hDSleOUB3YNC81ZWE20Xs=";
+      hash = "sha256-ifOV3N/cBT6UpyIZ6OrwaA81zdYK+FJTCAhU3dCITJc=";
     };
     updateScript = nix-update-script {
       extraArgs = [
