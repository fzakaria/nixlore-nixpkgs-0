From: "Jonas Gloning" <34194370+jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osc: install shell completions
Date: Mon, 02 Nov 2026 08:16:34 +0000
Message-ID: <582132.patch.bace3c5b4859@nixpkgs.nixlore.dev>
In-Reply-To: <582132@nixpkgs.nixlore.dev>
References: <582132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582132/commits/bace3c5b4859fb3fd6c66b39444a87f1410acddf
X-GitHub-Login: jonasgloning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6 Astra / gpt-6-astra)
---
 pkgs/by-name/os/osc/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
index d4aceda6abc3..12e707444e01 100644
--- a/pkgs/by-name/os/osc/package.nix
+++ b/pkgs/by-name/os/osc/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,6 +19,15 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-k+4m9y7oAZqTr8S0zldJk5FeI3+/nN9RggKIfiyxzDI=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd osc \
+      --bash <($out/bin/osc completion bash) \
+      --fish <($out/bin/osc completion fish) \
+      --zsh <($out/bin/osc completion zsh)
+  '';
+
   meta = {
     description = "Command line tool to access the system clipboard from anywhere using the ANSI OSC52 sequence";
     longDescription = ''
