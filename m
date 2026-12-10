From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] phpPackages.psalm: 7.24.0 -> 7.32.0
Date: Thu, 10 Dec 2026 17:36:25 +0000
Message-ID: <600436.patch.3ff9fbeddcd4@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/3ff9fbeddcd404eb6d4f7f7511d06059872245aa
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/psalm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index f893e4db4b0d..111d20cb6110 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "psalm";
-  version = "7.24.0";
+  version = "7.32.0";
 
   src = fetchFromGitHub {
     owner = "vimeo";
     repo = "psalm";
     tag = finalAttrs.version;
-    hash = "sha256-Vlxqdtd2t/SJ+znwIlImXZy9EMn3lsuyYgcvkGgCpEM=";
+    hash = "sha256-1yq+Bg1oySTRQ3kVAAl4U8bqe2Qu7Zztseyf8r8NTzY=";
   };
 
   composerLock = runCommand "composer.lock" { } ''
     ${lib.getExe php} -r '$phar = new Phar("${finalAttrs.passthru.psalm-phar}"); $phar->extractTo(".", "composer.lock");'
     cp composer.lock $out
   '';
-  vendorHash = "sha256-m63nzrasVexzAy8fHpzqV1CElRctJdurAxusgxrmsEI=";
+  vendorHash = "sha256-eViyvIXkFCH3vZXDKSuWOqa6TKPcFoZfqockuTBw4Lg=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -32,7 +32,7 @@ php.buildComposerProject2 (finalAttrs: {
     # The PHAR file is only required to get the `composer.lock` file
     psalm-phar = fetchurl {
       url = "https://github.com/vimeo/psalm/releases/download/${finalAttrs.version}/psalm.phar";
-      hash = "sha256-ME1Sv7kL630MC2muRfJI6w0ecLkPQvB/rbe6pE0EVNg=";
+      hash = "sha256-mxC0KtSwD2vvxynzUVkkB6EHsfT3q12952V0W9Cc80c=";
     };
     updateScript = nix-update-script {
       extraArgs = [
