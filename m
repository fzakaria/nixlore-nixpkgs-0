From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: enable turbo extension
Date: Sun, 15 Nov 2026 22:34:38 +0000
Message-ID: <588782.patch.58e40bdc6491@nixpkgs.nixlore.dev>
In-Reply-To: <588782@nixpkgs.nixlore.dev>
References: <588782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588782/commits/58e40bdc64910f96bc5e857e65065f19e3cbb677
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sander Muller <github@scode.nl>
---
 pkgs/by-name/ph/phpstan/package.nix | 52 +++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 0b1089339984..3a137325ae46 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -5,6 +5,8 @@
   php,
   versionCheckHook,
   makeBinaryWrapper,
+  nix-update-script,
+  withTurbo ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,11 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install -D ./phpstan.phar $out/libexec/phpstan/phpstan.phar
-    makeWrapper ${lib.getExe php} $out/bin/phpstan \
+    makeWrapper ${lib.getExe finalAttrs.passthru.php} $out/bin/phpstan \
       --add-flags "$out/libexec/phpstan/phpstan.phar" \
       --prefix PATH : ${
         lib.makeBinPath [
-          php
+          finalAttrs.passthru.php
         ]
       }
   '';
@@ -36,6 +38,52 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru = {
+    # Each PHPStan release accepts exactly one turbo-ext build, its tags mirror
+    # the PHPStan versions. Built here only for the PHP PHPStan runs on.
+    # A version override has to override this one as well, e.g.
+    # passthru = old.passthru // {
+    #   turboSrc = old.passthru.turboSrc.override { tag = "…"; hash = "…"; };
+    # };
+    # or disable the extension with `phpstan.override { withTurbo = false; }`.
+    turboSrc = fetchFromGitHub {
+      owner = "phpstan";
+      repo = "turbo-ext";
+      tag = finalAttrs.version;
+      hash = "sha256-5pF3XK4NyjOltAQvHFK4rhghpaxoNwbAmwrd26FA8jY=";
+    };
+
+    turbo = php.buildPecl {
+      pname = "phpstan_turbo";
+      inherit (finalAttrs) version;
+      src = finalAttrs.passthru.turboSrc;
+
+      doCheck = false;
+
+      meta = {
+        broken = lib.versionOlder php.version "8.3";
+        description = "Native PHP extension that makes PHPStan faster";
+        homepage = "https://github.com/phpstan/turbo-ext";
+        license = lib.licenses.mit;
+        inherit (finalAttrs.meta) maintainers;
+      };
+    };
+
+    # PHPStan runs without the extension on a PHP it does not support
+    php =
+      if withTurbo && !finalAttrs.passthru.turbo.meta.broken then
+        php.withExtensions ({ enabled, ... }: enabled ++ [ finalAttrs.passthru.turbo ])
+      else
+        php;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "turbo"
+      ];
+    };
+  };
+
   meta = {
     changelog = "https://github.com/phpstan/phpstan/releases/tag/${finalAttrs.version}";
     description = "PHP Static Analysis Tool";
