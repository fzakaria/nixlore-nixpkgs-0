From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-cli: 2.0.9 -> 2.0.11
Date: Thu, 19 Nov 2026 23:07:24 +0000
Message-ID: <590654.patch.0c0dc0c434f7@nixpkgs.nixlore.dev>
In-Reply-To: <590654@nixpkgs.nixlore.dev>
References: <590654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590654/commits/0c0dc0c434f752451846b8f6e336cae3c9e4f985
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT 6.2 Sol)
---
 pkgs/by-name/mo/mongodb-cli/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
index 18df38f16a63..a6c1ea5cf711 100644
--- a/pkgs/by-name/mo/mongodb-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-cli/package.nix
@@ -9,28 +9,27 @@
 
 buildGoModule (finalAttrs: {
   pname = "mongodb-cli";
-  version = "2.0.9";
+  version = "2.0.11";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-cli";
-    tag = "mongocli/v${finalAttrs.version}";
-    hash = "sha256-0d4sWiq7/fPxuaiNyPmbmCsbSkAUyxM9rbcncCReSfg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ECR2o4CafGnpAzMvLcYjBBEvMkU3xrbdFIa3hRyjzH4=";
   };
 
-  vendorHash = "sha256-F+WP6/QCQTb19b8LX1CnOJuPSJMmbY3HIgyPQfjVrKE=";
+  vendorHash = "sha256-0bZ/JfNtFr26UvMnXPMSf36I7TBA53nzPig7MUzOOEI=";
 
   subPackages = [ "cmd/mongocli" ];
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd mongocli \
-      --bash <($out/bin/mongocli completion bash) \
-      --fish <($out/bin/mongocli completion fish) \
-      --zsh <($out/bin/mongocli completion zsh)
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd mongocli "--$shell" <("$out/bin/mongocli" completion "$shell")
+    done
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=mongocli/v(.+)" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Manage your MongoDB via ops manager and cloud manager";
