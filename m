From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-cli: avoid php.ini collision with PHP packages
Date: Wed, 08 Jul 2026 17:07:28 +0000
Message-ID: <539673.patch.ccbba3146b47@nixpkgs.nixlore.dev>
In-Reply-To: <539673@nixpkgs.nixlore.dev>
References: <539673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539673/commits/ccbba3146b47b7d577b2fda3f248d771bceb0fa5
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install wp-cli's private php.ini under share/wp-cli and point the wrapper
there, so buildEnv can combine wp-cli with PHP packages that also provide
etc/php.ini.

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/wp/wp-cli/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wp-cli/package.nix b/pkgs/by-name/wp/wp-cli/package.nix
index a5858c44d159..9b83cfba98ee 100644
--- a/pkgs/by-name/wp/wp-cli/package.nix
+++ b/pkgs/by-name/wp/wp-cli/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   formats,
+  buildEnv,
   installShellFiles,
   makeWrapper,
   versionCheckHook,
@@ -56,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm444 ${finalAttrs.src} $out/share/wp-cli/wp-cli.phar
-    install -Dm444 ${ini}            $out/etc/${ini.name}
+    install -Dm444 ${ini}            $out/share/wp-cli/${ini.name}
     installShellCompletion --bash --name wp ${completion}
 
     makeWrapper ${lib.getExe php} $out/bin/${finalAttrs.meta.mainProgram} \
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       --run 'export WP_CLI_CONFIG_PATH=''${WP_CLI_CONFIG_PATH-"$XDG_CONFIG_HOME/wp-cli"}' \
       --run 'export WP_CLI_PACKAGES_DIR=''${WP_CLI_PACKAGES_DIR-"$XDG_DATA_HOME/wp-cli"}' \
       --run 'export WP_CLI_CACHE_DIR=''${WP_CLI_CACHE_DIR-"$XDG_CACHE_HOME/wp-cli"}' \
-      --add-flags "-c $out/etc/${ini.name}" \
+      --add-flags "-c $out/share/wp-cli/${ini.name}" \
       --add-flags "-f $out/share/wp-cli/wp-cli.phar" \
       --add-flags "--"
 
@@ -83,6 +84,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit completion;
+
+    tests.with-php = buildEnv {
+      name = "wp-cli-with-php";
+      paths = [
+        finalAttrs.finalPackage
+        php
+      ];
+    };
+
     updateScript = writeScript "update-wp-cli" ''
       ${lib.getExe nix-update}
       version=$(nix-instantiate --eval -E "with import ./. {}; wp-cli.version or (lib.getVersion wp-cli)" | tr -d '"')
