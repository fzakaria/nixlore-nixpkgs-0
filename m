From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stripe-cli: fix completion when cross-compiling
Date: Thu, 02 Oct 2025 16:47:55 +0000
Message-ID: <448032.patch.6d17d94fa766@nixpkgs.nixlore.dev>
In-Reply-To: <448032@nixpkgs.nixlore.dev>
References: <448032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448032/commits/6d17d94fa766a606e9145a9fe487330da0c0819e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stripe-cli/package.nix | 30 +++++++++++++++-----------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/st/stripe-cli/package.nix b/pkgs/by-name/st/stripe-cli/package.nix
index db34eda2e1a7..47f1e6039b2b 100644
--- a/pkgs/by-name/st/stripe-cli/package.nix
+++ b/pkgs/by-name/st/stripe-cli/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+
+  buildPackages,
 }:
 
 buildGoModule (finalAttrs: {
@@ -54,19 +56,21 @@ buildGoModule (finalAttrs: {
         rm pkg/plugins/plugin_test.go
       '';
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd stripe \
-      --bash <($out/bin/stripe completion --write-to-stdout --shell bash) \
-      --zsh <($out/bin/stripe completion --write-to-stdout --shell zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/stripe --help
-    $out/bin/stripe --version | grep "${finalAttrs.version}"
-    runHook postInstallCheck
-  '';
+  postInstall =
+    let
+      inherit (finalAttrs.meta) mainProgram;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/${mainProgram}"
+        else
+          lib.getExe buildPackages.stripe-cli;
+    in
+    ''
+      # only outputs bash and zsh completion
+      installShellCompletion --cmd ${mainProgram} \
+        --bash <(${exe} completion --write-to-stdout --shell bash) \
+        --zsh <(${exe} completion --write-to-stdout --shell zsh)
+    '';
 
   meta = {
     homepage = "https://stripe.com/docs/stripe-cli";
