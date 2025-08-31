From: "Joel Pepper" <pepper@bronze-deer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobra-cli: install shell completions for bash, zsh, and fish
Date: Sun, 31 Aug 2025 09:34:42 +0000
Message-ID: <438840.patch.e9951f327759@nixpkgs.nixlore.dev>
In-Reply-To: <438840@nixpkgs.nixlore.dev>
References: <438840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438840/commits/e9951f3277592ea70ea21352b5a6dd65a43335e1
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobra-cli/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cobra-cli/package.nix b/pkgs/by-name/co/cobra-cli/package.nix
index 11b8b80e98c1..4d9c064288a9 100644
--- a/pkgs/by-name/co/cobra-cli/package.nix
+++ b/pkgs/by-name/co/cobra-cli/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   makeWrapper,
+  installShellFiles,
   go,
 }:
 
@@ -19,7 +20,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-vrtGPQzY+NImOGaSxV+Dvch+GNPfL9XfY4lfCHTGXwY=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   allowGoReference = true;
 
@@ -35,6 +39,13 @@ buildGoModule rec {
       --prefix PATH : ${go}/bin
   '';
 
+  postInstall = ''
+    installShellCompletion --cmd cobra-cli \
+      --bash <($out/bin/cobra-cli completion bash) \
+      --fish <($out/bin/cobra-cli completion fish) \
+      --zsh <($out/bin/cobra-cli completion zsh) \
+  '';
+
   meta = {
     description = "Cobra CLI tool to generate applications and commands";
     mainProgram = "cobra-cli";
