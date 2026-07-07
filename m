From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebrowser: add shell completions
Date: Tue, 07 Jul 2026 19:08:48 +0000
Message-ID: <539356.patch.5f168212c482@nixpkgs.nixlore.dev>
In-Reply-To: <539356@nixpkgs.nixlore.dev>
References: <539356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539356/commits/5f168212c4828e71475044dfafef4d2fc9709d72
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index a96b6f9c3803..d93bf831e01f 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
   buildGoModule,
@@ -8,6 +9,7 @@
   pnpmBuildHook,
   nodejs-slim,
   pnpm_10,
+  installShellFiles,
   nix-update-script,
   nixosTests,
 }:
@@ -64,6 +66,15 @@ buildGoModule {
 
   vendorHash = "sha256-WXbXD75acK4woS7UC0G73pY48aGmp1l0spDc3sGYXMg=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd filebrowser \
+      --bash <($out/bin/filebrowser completion bash) \
+      --fish <($out/bin/filebrowser completion fish) \
+      --zsh  <($out/bin/filebrowser completion zsh )
+  '';
+
   excludedPackages = [ "tools" ];
 
   preBuild = ''
