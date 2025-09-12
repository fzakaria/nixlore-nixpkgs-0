From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/55] twitch-cli: add shell completions
Date: Fri, 12 Sep 2025 07:46:30 +0000
Message-ID: <442290.patch.1a6f744685c1@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/1a6f744685c104552800b30452dfb0da8e38761b
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-cli/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/tw/twitch-cli/package.nix b/pkgs/by-name/tw/twitch-cli/package.nix
index 225f33809928..6619393d7451 100644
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
