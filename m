From: "Tristan Partin" <tristan@partin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-auth: add shell completions
Date: Mon, 21 Sep 2026 04:23:03 +0000
Message-ID: <565411.patch.73271e846faa@nixpkgs.nixlore.dev>
In-Reply-To: <565411@nixpkgs.nixlore.dev>
References: <565411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565411/commits/73271e846faac446e683a729eae46f31d50554bc
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-auth supports completions for bash, zsh, fish, and powershell.

Signed-off-by: Tristan Partin <tristan@partin.io>
---
 pkgs/by-name/ni/nix-auth/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ni/nix-auth/package.nix b/pkgs/by-name/ni/nix-auth/package.nix
index 2b75b21afbf5..662cf1af7649 100644
--- a/pkgs/by-name/ni/nix-auth/package.nix
+++ b/pkgs/by-name/ni/nix-auth/package.nix
@@ -1,7 +1,9 @@
 {
+  stdenv,
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
@@ -28,6 +30,18 @@ buildGoModule (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd nix-auth \
+      --bash <($out/bin/nix-auth completion bash) \
+      --fish <($out/bin/nix-auth completion fish) \
+      --zsh <($out/bin/nix-auth completion zsh)
+
+    mkdir -p $out/share/powershell
+    $out/bin/nix-auth completion powershell > $out/share/powershell/nix-auth.Completion.ps1
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
