From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zet: install shell completions
Date: Tue, 01 Dec 2026 23:41:12 +0000
Message-ID: <596341.patch.e0020f989067@nixpkgs.nixlore.dev>
In-Reply-To: <596341@nixpkgs.nixlore.dev>
References: <596341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596341/commits/e0020f989067e520a13f6021cf3207b23a5d0172
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ze/zet/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ze/zet/package.nix b/pkgs/by-name/ze/zet/package.nix
index 0ab7d29759ea..b6e1fe7a8da2 100644
--- a/pkgs/by-name/ze/zet/package.nix
+++ b/pkgs/by-name/ze/zet/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +25,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.RUSTFLAGS = "-Amismatched_lifetime_syntaxes";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd zet \
+      --bash <($out/bin/zet completions bash) \
+      --fish <($out/bin/zet completions fish) \
+      --zsh <($out/bin/zet completions zsh)
+  '';
+
   meta = {
     description = "CLI utility to find the union, intersection, set difference, etc of files considered as sets of lines";
     mainProgram = "zet";
