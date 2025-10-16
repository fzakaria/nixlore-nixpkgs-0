From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] witness: provide completions for cross-compile
Date: Thu, 16 Oct 2025 18:46:39 +0000
Message-ID: <452678.patch.f2b7d7b9c87c@nixpkgs.nixlore.dev>
In-Reply-To: <452678@nixpkgs.nixlore.dev>
References: <452678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452678/commits/f2b7d7b9c87c8cbf598d053771f25e16e6cdfe50
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already skipped to keep compatible with cross but now also
provide completions.
---
 pkgs/by-name/wi/witness/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wi/witness/package.nix b/pkgs/by-name/wi/witness/package.nix
index 8e1930bf8c81..01a474354757 100644
--- a/pkgs/by-name/wi/witness/package.nix
+++ b/pkgs/by-name/wi/witness/package.nix
@@ -3,11 +3,14 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  installShellFiles,
 
   # testing
   testers,
   witness,
+
+  installShellFiles,
+
+  buildPackages,
 }:
 
 buildGoModule rec {
@@ -42,12 +45,20 @@ buildGoModule rec {
     unset ldflags
   '';
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd witness \
-      --bash <($out/bin/witness completion bash) \
-      --fish <($out/bin/witness completion fish) \
-      --zsh <($out/bin/witness completion zsh)
-  '';
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/witness"
+        else
+          lib.getExe buildPackages.witness;
+    in
+    ''
+      installShellCompletion --cmd witness \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   passthru.tests.version = testers.testVersion {
     package = witness;
