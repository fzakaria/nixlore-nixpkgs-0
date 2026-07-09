From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: add shell completions
Date: Thu, 09 Jul 2026 09:01:04 +0000
Message-ID: <539871.patch.f939fcebbafb@nixpkgs.nixlore.dev>
In-Reply-To: <539871@nixpkgs.nixlore.dev>
References: <539871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539871/commits/f939fcebbafb83070b5f93de6dd1055e0ae8d977
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dua/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index 98373690e108..60685251dcf5 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -1,9 +1,11 @@
 {
+  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,6 +40,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # TODO: Upstream also provides Elvish and PowerShell completions,
+    # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
+      installShellCompletion --cmd dua \
+        --bash <($out/bin/dua completions bash) \
+        --fish <($out/bin/dua completions fish) \
+        --zsh  <($out/bin/dua completions zsh)
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
