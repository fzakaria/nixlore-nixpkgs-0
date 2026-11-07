From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air-formatter: fix build with system libs
Date: Sat, 07 Nov 2026 06:01:29 +0000
Message-ID: <584295.patch.99eba594e17c@nixpkgs.nixlore.dev>
In-Reply-To: <584295@nixpkgs.nixlore.dev>
References: <584295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584295/commits/99eba594e17c04609898df579ae409f3aa748a35
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ai/air-formatter/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
index cef19fd6ca4e..0a6f5f4aa231 100644
--- a/pkgs/by-name/ai/air-formatter/package.nix
+++ b/pkgs/by-name/ai/air-formatter/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
   installShellFiles,
+  libgit2,
+  pkg-config,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "air-formatter";
@@ -33,14 +36,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  nativeBuildInputs = [ installShellFiles ];
-  # TODO: Upstream also provides Elvish and PowerShell completions,
-  # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
-  postInstall = ''
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ libgit2 ];
+
+  # TODO: Upstream also provides Elvish completions,
+  # but `installShellCompletion` only has support for Bash, Zsh, Powershell and Fish at the moment.
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd air-formatter \
       --bash <($out/bin/air generate-shell-completion bash) \
       --fish <($out/bin/air generate-shell-completion fish) \
-      --zsh  <($out/bin/air generate-shell-completion zsh)
+      --zsh  <($out/bin/air generate-shell-completion zsh) \
+      --powershell <($out/bin/air generate-shell-completion powershell)
   '';
 
   meta = {
