From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mods: improve installation of man pages and shell completions
Date: Wed, 16 Jul 2025 10:04:27 +0000
Message-ID: <425744.patch.08745440f432@nixpkgs.nixlore.dev>
In-Reply-To: <425744@nixpkgs.nixlore.dev>
References: <425744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425744/commits/08745440f4328c81c001a43d030587ab5e02d671
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Introduce `installManPages` and `installShellCompletions` flags to control
  installation of man pages and shell completions based on platform capability.
- Conditionally include `installShellFiles` in `nativeBuildInputs` only if either
  man pages or shell completions are enabled.
- Update `postInstall` to optionally install man pages and shell completions using
  the new flags, improving flexibility and platform compatibility.
---
 pkgs/by-name/mo/mods/package.nix | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
index ef78cb7061bf..68228565eb93 100644
--- a/pkgs/by-name/mo/mods/package.nix
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -1,11 +1,14 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   installShellFiles,
   fetchFromGitHub,
   gitUpdater,
   testers,
   mods,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 
 buildGoModule (finalAttrs: {
@@ -21,7 +24,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-L+4vkh7u6uMm5ICMk8ke5RVY1oYeKMYWVYYq9YqpKiw=";
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals (installManPages || installShellCompletions) [
     installShellFiles
   ];
 
@@ -46,16 +49,20 @@ buildGoModule (finalAttrs: {
     };
   };
 
-  postInstall = ''
-    export HOME=$(mktemp -d)
-    $out/bin/mods man > mods.1
-    $out/bin/mods completion bash > mods.bash
-    $out/bin/mods completion fish > mods.fish
-    $out/bin/mods completion zsh > mods.zsh
-
-    installManPage mods.1
-    installShellCompletion mods.{bash,fish,zsh}
-  '';
+  postInstall =
+    ''
+      export HOME=$(mktemp -d)
+    ''
+    + lib.optionalString installManPages ''
+      $out/bin/mods man > ./mods.1
+      installManPage ./mods.1
+    ''
+    + lib.optionalString installShellCompletions ''
+      installShellCompletion --cmd mods \
+        --bash <($out/bin/mods completion bash) \
+        --fish <($out/bin/mods completion fish) \
+        --zsh <($out/bin/mods completion zsh)
+    '';
 
   meta = {
     description = "AI on the command line";
