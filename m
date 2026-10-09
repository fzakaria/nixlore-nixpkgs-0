From: "Sander Muller" <github@scode.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: build and load the Turbo extension
Date: Fri, 09 Oct 2026 17:58:00 +0000
Message-ID: <572205.patch.abbbbe269908@nixpkgs.nixlore.dev>
In-Reply-To: <572205@nixpkgs.nixlore.dev>
References: <572205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572205/commits/abbbbe269908b05667865906a71404f2c3aa2516
X-GitHub-Login: SanderMuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHPStan Turbo is PHPStan's native extension. PHPStan uses it only when
its version matches the phar, and phpstan/turbo-ext has a tag for every
PHPStan release. Build it from the tag of the same release and load it
through the wrapped PHP. The update script passes --subpackage=turbo,
so nix-update updates both sources.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ph/phpstan/package.nix | 54 +++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 748b6d127d94..03caed83ab54 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -5,6 +5,7 @@
   php,
   versionCheckHook,
   makeBinaryWrapper,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,20 +23,53 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
-  postInstall = ''
-    install -D ./phpstan.phar $out/libexec/phpstan/phpstan.phar
-    makeWrapper ${lib.getExe php} $out/bin/phpstan \
-      --add-flags "$out/libexec/phpstan/phpstan.phar" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          php
-        ]
-      }
-  '';
+  postInstall =
+    let
+      # PHPStan Turbo needs PHP 8.3 or newer
+      phpWithTurbo =
+        if lib.versionAtLeast php.version "8.3" then
+          php.withExtensions ({ enabled, ... }: enabled ++ [ finalAttrs.passthru.turbo ])
+        else
+          php;
+    in
+    ''
+      install -D ./phpstan.phar $out/libexec/phpstan/phpstan.phar
+      makeWrapper ${lib.getExe phpWithTurbo} $out/bin/phpstan \
+        --add-flags "$out/libexec/phpstan/phpstan.phar" \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            phpWithTurbo
+          ]
+        }
+    '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru = {
+    # PHPStan's native extension. PHPStan uses it only when its version
+    # matches the phar, so it is built from the tag of the same release.
+    turbo = php.buildPecl {
+      pname = "phpstan_turbo";
+      inherit (finalAttrs) version;
+
+      src = fetchFromGitHub {
+        owner = "phpstan";
+        repo = "turbo-ext";
+        tag = finalAttrs.version;
+        hash = "sha256-IpZ71u6WzhRD0uNAGf0K5GoiuSj0+l3pkHrKBQyiJ8k=";
+      };
+
+      meta = {
+        description = "Native extension that speeds up PHPStan";
+        homepage = "https://github.com/phpstan/turbo-ext";
+        license = lib.licenses.mit;
+      };
+    };
+
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=turbo" ]; };
+  };
+
   meta = {
     changelog = "https://github.com/phpstan/phpstan/releases/tag/${finalAttrs.version}";
     description = "PHP Static Analysis Tool";
