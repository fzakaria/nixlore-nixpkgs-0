From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: add shell completions
Date: Mon, 26 Jan 2026 21:20:03 +0000
Message-ID: <484154.patch.71afd373b18a@nixpkgs.nixlore.dev>
In-Reply-To: <484154@nixpkgs.nixlore.dev>
References: <484154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484154/commits/71afd373b18a5018b6d725442b4004ddd61c79a2
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://prek.j178.dev/installation/#shell-completion
---
 pkgs/by-name/pr/prek/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index c4b42b2ce913..b12fa0ad8c44 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
+  installShellFiles,
   git,
   uv,
   python312,
@@ -22,6 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-KOpQ3P9cmcWYT3bPKtKpzHPagX4b9hH0EiWGpt98NnE=";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   nativeCheckInputs = [
     git
     python312
@@ -174,6 +180,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "version_info"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd prek \
+      --bash <(COMPLETE=bash $out/bin/prek) \
+      --fish <(COMPLETE=fish $out/bin/prek) \
+      --zsh <(COMPLETE=zsh $out/bin/prek)
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
