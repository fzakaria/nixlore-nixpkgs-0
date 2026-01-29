From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jj-pre-push: install shell completion files
Date: Thu, 29 Jan 2026 21:52:45 +0000
Message-ID: <485151.patch.a75a80b7b0b1@nixpkgs.nixlore.dev>
In-Reply-To: <485151@nixpkgs.nixlore.dev>
References: <485151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485151/commits/a75a80b7b0b1d262497530634f2871c04aaac9c0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-pre-push/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 2a7d58086192..628a905620b3 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -24,6 +26,14 @@ python3Packages.buildPythonApplication rec {
     typer-slim
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd jj-pre-push \
+      --bash <($out/bin/jj-pre-push --show-completion bash) \
+      --fish <($out/bin/jj-pre-push --show-completion fish) \
+      --zsh <($out/bin/jj-pre-push --show-completion zsh)
+  '';
+
   pythonImportsCheck = [
     "jj_pre_push"
   ];
