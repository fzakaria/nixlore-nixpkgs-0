From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] notation: provide completions when cross-compiling
Date: Thu, 13 Nov 2025 15:04:37 +0000
Message-ID: <461273.patch.6d2c02483fe1@nixpkgs.nixlore.dev>
In-Reply-To: <461273@nixpkgs.nixlore.dev>
References: <461273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461273/commits/6d2c02483fe13fd567fdf5b5ff4408de72675d31
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notation/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
index c765e172377b..21cef5758c2b 100644
--- a/pkgs/by-name/no/notation/package.nix
+++ b/pkgs/by-name/no/notation/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
   testers,
+
+  stdenv,
+  buildPackages,
 }:
 
 buildGoModule (finalAttrs: {
@@ -36,12 +38,20 @@ buildGoModule (finalAttrs: {
     "-X github.com/notaryproject/notation/internal/version.BuildMetadata="
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd notation \
-      --bash <($out/bin/notation completion bash) \
-      --fish <($out/bin/notation completion fish) \
-      --zsh <($out/bin/notation completion zsh)
-  '';
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"
+        else
+          lib.getExe buildPackages.notation;
+    in
+    ''
+      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
