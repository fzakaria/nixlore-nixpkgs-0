From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.psalm: 7.22.1 -> 7.24.0
Date: Sun, 29 Nov 2026 16:48:06 +0000
Message-ID: <595114.patch.139fb794e701@nixpkgs.nixlore.dev>
In-Reply-To: <595114@nixpkgs.nixlore.dev>
References: <595114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595114/commits/139fb794e701d2165a08e8339125a95f248b2fde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5e5ce26dddec2b229a2872c49c3ecf128ee754c)
---
 pkgs/development/php-packages/psalm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 40ff5a7e91e7..f893e4db4b0d 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "psalm";
-  version = "7.22.1";
+  version = "7.24.0";
 
   src = fetchFromGitHub {
     owner = "vimeo";
     repo = "psalm";
     tag = finalAttrs.version;
-    hash = "sha256-5MfhrUfZlIjz1VFz2R8HCAxSxGaFZsvLhcXFuelCbek=";
+    hash = "sha256-Vlxqdtd2t/SJ+znwIlImXZy9EMn3lsuyYgcvkGgCpEM=";
   };
 
   composerLock = runCommand "composer.lock" { } ''
     ${lib.getExe php} -r '$phar = new Phar("${finalAttrs.passthru.psalm-phar}"); $phar->extractTo(".", "composer.lock");'
     cp composer.lock $out
   '';
-  vendorHash = "sha256-hKlPZ0YLG7BD50KE3VgQ7HDr1HFKMOyugbfRaokOtxs=";
+  vendorHash = "sha256-m63nzrasVexzAy8fHpzqV1CElRctJdurAxusgxrmsEI=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -32,7 +32,7 @@ php.buildComposerProject2 (finalAttrs: {
     # The PHAR file is only required to get the `composer.lock` file
     psalm-phar = fetchurl {
       url = "https://github.com/vimeo/psalm/releases/download/${finalAttrs.version}/psalm.phar";
-      hash = "sha256-ifOV3N/cBT6UpyIZ6OrwaA81zdYK+FJTCAhU3dCITJc=";
+      hash = "sha256-ME1Sv7kL630MC2muRfJI6w0ecLkPQvB/rbe6pE0EVNg=";
     };
     updateScript = nix-update-script {
       extraArgs = [
