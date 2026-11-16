From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnglab: add shell completions and manpages
Date: Mon, 16 Nov 2026 15:41:24 +0000
Message-ID: <589067.patch.91abf0aba35f@nixpkgs.nixlore.dev>
In-Reply-To: <589067@nixpkgs.nixlore.dev>
References: <589067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589067/commits/91abf0aba35f1411100f4e036ed6c9165b8f4462
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
