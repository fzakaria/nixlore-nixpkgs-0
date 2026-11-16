From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnglab: add shell completions and manpages
Date: Mon, 16 Nov 2026 22:48:02 +0000
Message-ID: <589216.patch.98516ad5a0fe@nixpkgs.nixlore.dev>
In-Reply-To: <589216@nixpkgs.nixlore.dev>
References: <589216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589216/commits/98516ad5a0fe651c994e8b1433fabcbb063c4132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91abf0aba35f1411100f4e036ed6c9165b8f4462)
---
 pkgs/by-name/dn/dnglab/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnglab/package.nix b/pkgs/by-name/dn/dnglab/package.nix
index f138a5d53f08..6471788b32c3 100644
--- a/pkgs/by-name/dn/dnglab/package.nix
+++ b/pkgs/by-name/dn/dnglab/package.nix
@@ -1,9 +1,10 @@
 {
   fetchFromGitHub,
+  installShellFiles,
   lib,
+  nix-update-script,
   rustPlatform,
   versionCheckHook,
-  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnglab";
@@ -23,8 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
     rm $out/bin/benchmark $out/bin/identify
+    installManPage bin/dnglab/manpages/*
+    installShellCompletion --zsh bin/dnglab/completions/_dnglab
+    installShellCompletion bin/dnglab/completions/dnglab.{fish,bash}
   '';
 
   passthru.updateScript = nix-update-script {
