From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] terragrunt: provide fish completion
Date: Fri, 21 Aug 2026 16:09:26 +0000
Message-ID: <555124.patch.3d40725c3b06@nixpkgs.nixlore.dev>
In-Reply-To: <555124@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124/commits/3d40725c3b0629fdcdfdfe951ab295dccc693add
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other completions aren't possible for us to generate without adjusting
upstream code.
---
 pkgs/by-name/te/terragrunt/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 9429b69c0759..d000eadba10f 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -1,14 +1,19 @@
 {
   lib,
+  stdenv,
 
   buildGoModule,
   fetchFromGitHub,
 
+  installShellFiles,
+
   gitMinimal,
   gitSetupHook,
   opentofu,
   writableTmpDirAsHomeHook,
 
+  buildPackages,
+
   versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
@@ -29,6 +34,10 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-eqoT9On/nGwJIbWug4RQVmibbsqbTRa5MzOoFXgGmxc=";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   excludedPackages = [
     # utility for identifying flakey tests
     "test/flake"
@@ -94,6 +103,29 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+
+  postInstall =
+    let
+      cmd = finalAttrs.meta.mainProgram;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/${cmd}"
+        else
+          lib.getExe buildPackages.terragrunt;
+    in
+    ''
+      # terragrunt will only directly install completions
+      # completion install looks for expected file paths for a shell or it wont do an install
+      # provide the fish dir it looks for
+      mkdir -p ./completion/fish
+      export COMPLETION_DIR="$PWD/completion"
+
+      # go's os/user.Current which looks in /etc/passwd with no $HOME override
+      XDG_CONFIG_HOME="$COMPLETION_DIR" ${exe} --install-autocomplete
+      installShellCompletion --cmd ${cmd} \
+        --fish "$COMPLETION_DIR/fish/completions/${cmd}.fish"
+    '';
+
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
