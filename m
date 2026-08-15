From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hexyl: Add shell completions to output
Date: Sat, 15 Aug 2026 20:22:25 +0000
Message-ID: <553097.patch.5cb6e97002d8@nixpkgs.nixlore.dev>
In-Reply-To: <553097@nixpkgs.nixlore.dev>
References: <553097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553097/commits/5cb6e97002d87599a94b3f9806888f00d9d9d2f4
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexyl/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hexyl/package.nix b/pkgs/by-name/he/hexyl/package.nix
index cc32109056fb..335370686dd9 100644
--- a/pkgs/by-name/he/hexyl/package.nix
+++ b/pkgs/by-name/he/hexyl/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
@@ -19,11 +21,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-/+0oRyA9gfucfBTdkN9Q5eUZOWNDIAOj634yAc7Hzn0=";
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    installShellFiles
+  ];
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd hexyl \
+      --bash <($out/bin/hexyl --completion bash) \
+      --fish <($out/bin/hexyl --completion fish) \
+      --zsh <($out/bin/hexyl --completion zsh)
+  '';
+
   meta = {
     description = "Command-line hex viewer";
     longDescription = ''
