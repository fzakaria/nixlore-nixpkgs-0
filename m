From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kompose: install fish shell completions
Date: Thu, 30 Oct 2025 18:22:07 +0000
Message-ID: <457056.patch.5a60c1b199b7@nixpkgs.nixlore.dev>
In-Reply-To: <457056@nixpkgs.nixlore.dev>
References: <457056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457056/commits/5a60c1b199b756d633255f24a848c4a8b5c7a461
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kompose/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ko/kompose/package.nix b/pkgs/by-name/ko/kompose/package.nix
index 45e6de428110..ed23efe96c56 100644
--- a/pkgs/by-name/ko/kompose/package.nix
+++ b/pkgs/by-name/ko/kompose/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
@@ -33,11 +34,11 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [ "-short" ];
 
-  postInstall = ''
-    for shell in bash zsh; do
-      $out/bin/kompose completion $shell > kompose.$shell
-      installShellCompletion kompose.$shell
-    done
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+      --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
+      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh) \
+      --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish)
   '';
 
   passthru.tests.version = testers.testVersion {
