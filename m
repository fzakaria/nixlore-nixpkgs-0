From: "Lily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stakk: install completions
Date: Wed, 09 Sep 2026 21:16:20 +0000
Message-ID: <561734.patch.fd436e7c3be3@nixpkgs.nixlore.dev>
In-Reply-To: <561734@nixpkgs.nixlore.dev>
References: <561734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561734/commits/fd436e7c3be354cec3399652b8d4c4e1d822a583
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stakk/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
index 70be756252a0..eb62a5131887 100644
--- a/pkgs/by-name/st/stakk/package.nix
+++ b/pkgs/by-name/st/stakk/package.nix
@@ -1,8 +1,10 @@
 {
+  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
   cacert,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
@@ -25,7 +27,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [ cacert ];
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    installShellFiles
+    versionCheckHook
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd stakk \
+      --bash <($out/bin/stakk completions bash) \
+      --fish <($out/bin/stakk completions fish) \
+      --zsh <($out/bin/stakk completions zsh) \
+  '';
 
   passthru.updateScript = nix-update-script { };
   __structuredAttrs = true;
