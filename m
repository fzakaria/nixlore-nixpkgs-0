From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reader: install shell completions
Date: Tue, 06 Oct 2026 05:17:54 +0000
Message-ID: <570757.patch.86c3966d3009@nixpkgs.nixlore.dev>
In-Reply-To: <570757@nixpkgs.nixlore.dev>
References: <570757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570757/commits/86c3966d300927a411752e6cb18a78d2ff3fa515
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/reader/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 47c0264530b2..68e7ffbff3d5 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  installShellFiles,
+  stdenv,
 }:
 buildGoModule (finalAttrs: {
   pname = "reader";
@@ -16,6 +18,15 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-xs8zNXTYhbj6Ilhmf1IRyQUwV95Em7qwV/V3+IXRxFI=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd reader \
+      --bash <($out/bin/reader completion bash) \
+      --fish <($out/bin/reader completion fish) \
+      --zsh <($out/bin/reader completion zsh)
+  '';
+
   meta = {
     description = "Lightweight tool offering better readability of web pages on the CLI";
     homepage = "https://github.com/mrusme/reader";
