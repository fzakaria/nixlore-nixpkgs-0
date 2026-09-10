From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jarl: Add shell completion for supported shells
Date: Thu, 10 Sep 2026 20:17:56 +0000
Message-ID: <561991.patch.466eea70787e@nixpkgs.nixlore.dev>
In-Reply-To: <561991@nixpkgs.nixlore.dev>
References: <561991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561991/commits/466eea70787edf6bcbb3772ae588f3632623353d
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/ja/jarl/package.nix

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>

Format
---
 pkgs/by-name/ja/jarl/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
index 3055d2718c03..2b98dcedbb70 100644
--- a/pkgs/by-name/ja/jarl/package.nix
+++ b/pkgs/by-name/ja/jarl/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   git,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-TnpkGOs8/IFJ1trzMijOTmX3BR2P3GsBhyv0GVCwHsc=";
 
   # integrations test require git at build time (jarl >= 0.5.0)
-  nativeBuildInputs = [ git ];
+  nativeBuildInputs = [
+    git
+    installShellFiles
+  ];
 
   # Don't run integration_tests for jarl-lsp, because it doesn't see
   # the CARGO_BIN_EXE_jarl env var even if exported in preCheck
@@ -40,8 +45,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
+  # TODO: Upstream also provides Elvish and PowerShell completions,
+  # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
   postInstall = ''
     rm $out/bin/xtask_codegen
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd jarl \
+      --bash <(COMPLETE=bash $out/bin/jarl) \
+      --fish <(COMPLETE=fish $out/bin/jarl) \
+      --zsh <(COMPLETE=zsh $out/bin/jarl) \
   '';
 
   meta = {
