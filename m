From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usql: install shell completions
Date: Tue, 06 Oct 2026 05:17:50 +0000
Message-ID: <570756.patch.575fc558f604@nixpkgs.nixlore.dev>
In-Reply-To: <570756@nixpkgs.nixlore.dev>
References: <570756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570756/commits/575fc558f604f5c310d1f929c2f3f67e7628b450
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/us/usql/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/us/usql/package.nix b/pkgs/by-name/us/usql/package.nix
index b1d2b029517e..11fb1264cb02 100644
--- a/pkgs/by-name/us/usql/package.nix
+++ b/pkgs/by-name/us/usql/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
   fetchFromGitHub,
+  installShellFiles,
+  stdenv,
   buildGo126Module,
   unixodbc,
   icu,
@@ -20,6 +22,8 @@ buildGo126Module (finalAttrs: {
     hash = "sha256-GBCu2zPQNRMuP6uispht9Cuff+e1lpQuu+qG1Ndzc9M=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [
     unixodbc
     icu
@@ -57,6 +61,13 @@ buildGo126Module (finalAttrs: {
   # All the checks currently require docker instances to run the databases.
   doCheck = false;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd usql \
+      --bash <($out/bin/usql completion bash) \
+      --fish <($out/bin/usql completion fish) \
+      --zsh <($out/bin/usql completion zsh)
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
     tests.version = testers.testVersion {
