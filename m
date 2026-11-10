From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miller: install shell completion files
Date: Tue, 10 Nov 2026 09:36:49 +0000
Message-ID: <586019.patch.96d7e35cd4de@nixpkgs.nixlore.dev>
In-Reply-To: <586019@nixpkgs.nixlore.dev>
References: <586019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586019/commits/96d7e35cd4de83c3e0c394213960b12ff94a6413
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miller/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/miller/package.nix b/pkgs/by-name/mi/miller/package.nix
index 3d1209fa5a3c..a70340a50502 100644
--- a/pkgs/by-name/mi/miller/package.nix
+++ b/pkgs/by-name/mi/miller/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGoModule,
   installShellFiles,
@@ -29,6 +30,12 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     installManPage man/mlr.1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion \
+      --cmd mlr \
+      --bash <($out/bin/mlr completion bash) \
+      --zsh <($out/bin/mlr completion zsh)
   '';
 
   meta = {
