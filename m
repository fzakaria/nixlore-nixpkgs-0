From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: add shell completions
Date: Wed, 24 Sep 2025 01:42:45 +0000
Message-ID: <445682.patch.670565df12bd@nixpkgs.nixlore.dev>
In-Reply-To: <445682@nixpkgs.nixlore.dev>
References: <445682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445682/commits/670565df12bdfdcc45c95d60970da1871d8f0e37
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Version 0.6.9 of `tombi` added the ability to generate completions for
shells (see https://github.com/tombi-toml/tombi/releases/tag/v0.6.9).

- This commit adds the generated shell completions to the derivation
  output.

- Resolves issue 445228.
---
 pkgs/by-name/to/tombi/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index 1c98e19275f3..09aa173775c2 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -1,8 +1,10 @@
 {
+  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,9 +28,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'version = "0.0.0-dev"' 'version = "${finalAttrs.version}"'
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tombi \
+      --bash <($out/bin/tombi completion bash) \
+      --fish <($out/bin/tombi completion fish) \
+      --zsh <($out/bin/tombi completion zsh)
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+
   doInstallCheck = true;
 
   meta = {
