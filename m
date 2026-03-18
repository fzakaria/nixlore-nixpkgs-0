From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pop: use shellCompletionHook
Date: Wed, 18 Mar 2026 04:45:45 +0000
Message-ID: <500925.patch.a18b51794f31@nixpkgs.nixlore.dev>
In-Reply-To: <500925@nixpkgs.nixlore.dev>
References: <500925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500925/commits/a18b51794f313ca264ef0cda274553aa7683c1cf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/po/pop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pop/package.nix b/pkgs/by-name/po/pop/package.nix
index f0445d40328c..f740ad1f5b38 100644
--- a/pkgs/by-name/po/pop/package.nix
+++ b/pkgs/by-name/po/pop/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   installShellFiles,
   fetchFromGitHub,
+  shellCompletionHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -23,6 +24,9 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+  ]
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    shellCompletionHook
   ];
 
   ldflags = [
@@ -34,10 +38,6 @@ buildGoModule (finalAttrs: {
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     $out/bin/pop man > pop.1
     installManPage pop.1
-    installShellCompletion --cmd pop \
-      --bash <($out/bin/pop completion bash) \
-      --fish <($out/bin/pop completion fish) \
-      --zsh <($out/bin/pop completion zsh)
   '';
 
   meta = {
