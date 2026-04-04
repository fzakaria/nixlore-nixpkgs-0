From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beans: add shell completions
Date: Sat, 04 Apr 2026 13:23:45 +0000
Message-ID: <506621.patch.72cb6d9d1107@nixpkgs.nixlore.dev>
In-Reply-To: <506621@nixpkgs.nixlore.dev>
References: <506621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506621/commits/72cb6d9d1107e295fe23bc63fe6b5f581143a2ec
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beans/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
index d2d7854b7d35..a4f5c26930e3 100644
--- a/pkgs/by-name/be/beans/package.nix
+++ b/pkgs/by-name/be/beans/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -18,6 +20,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-TprfPZ/clb7PLMAkxF0y78bCef4XarhgHlIhIPn1nQA=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   ldflags = [
     "-s"
     "-X github.com/hmans/beans/cmd.version=${finalAttrs.version}"
@@ -25,6 +29,13 @@ buildGoModule (finalAttrs: {
     "-X github.com/hmans/beans/cmd.date=unknown"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd beans \
+      --bash <($out/bin/beans completion bash) \
+      --fish <($out/bin/beans completion fish) \
+      --zsh <($out/bin/beans completion zsh)
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
