From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-cli: add shell completions
Date: Fri, 12 Sep 2025 10:15:23 +0000
Message-ID: <442328.patch.9dd33108c92e@nixpkgs.nixlore.dev>
In-Reply-To: <442328@nixpkgs.nixlore.dev>
References: <442328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442328/commits/9dd33108c92e9bb685d434dd798e1a350a0d1b36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da3226176434262cfad48976dde0acfc4c1948bb)
---
 pkgs/by-name/tw/twitch-cli/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/tw/twitch-cli/package.nix b/pkgs/by-name/tw/twitch-cli/package.nix
index 6d97656a1ffd..9f67ff22c5e3 100644
--- a/pkgs/by-name/tw/twitch-cli/package.nix
+++ b/pkgs/by-name/tw/twitch-cli/package.nix
@@ -1,6 +1,8 @@
 {
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
   lib,
   testers,
   twitch-cli,
@@ -33,6 +35,18 @@ buildGoModule rec {
     export HOME=$(mktemp -d)
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/twitch-cli completion bash > twitch-cli.bash
+    $out/bin/twitch-cli completion fish > twitch-cli.fish
+    $out/bin/twitch-cli completion zsh > _twitch-cli
+    installShellCompletion --cmd twitch-cli \
+      --bash twitch-cli.bash \
+      --fish twitch-cli.fish \
+      --zsh _twitch-cli
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   passthru.tests.version = testers.testVersion {
