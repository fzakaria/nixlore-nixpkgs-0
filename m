From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shh: move to finalAttrs pattern
Date: Mon, 22 Sep 2025 12:48:52 +0000
Message-ID: <445216.patch.27d705e47a2a@nixpkgs.nixlore.dev>
In-Reply-To: <445216@nixpkgs.nixlore.dev>
References: <445216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445216/commits/27d705e47a2a243a7b06becb40f8cbf1668fd19b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shh/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
index 1cb931aad653..0b76ce44c34f 100644
--- a/pkgs/by-name/sh/shh/package.nix
+++ b/pkgs/by-name/sh/shh/package.nix
@@ -16,14 +16,14 @@ let
   isNativeDocgen =
     (stdenv.buildPlatform.canExecute stdenv.hostPlatform) && enableDocumentationFeature;
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shh";
   version = "2025.9.22";
 
   src = fetchFromGitHub {
     owner = "desbma";
     repo = "shh";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Esb6IR49YtGWvLmGLtviAyMLjoWZLQka2igC6yKJ3A0=";
   };
 
@@ -85,9 +85,9 @@ rustPlatform.buildRustPackage rec {
 
     installManPage target/mangen/*
 
-    installShellCompletion --cmd ${pname} \
-      target/shellcomplete/${pname}.{bash,fish} \
-      --zsh target/shellcomplete/_${pname}
+    installShellCompletion --cmd ${finalAttrs.pname} \
+      target/shellcomplete/${finalAttrs.pname}.{bash,fish} \
+      --zsh target/shellcomplete/_${finalAttrs.pname}
   '';
 
   # RUST_BACKTRACE = 1;
@@ -99,11 +99,11 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/desbma/shh";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    changelog = "https://github.com/desbma/shh/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/desbma/shh/blob/v${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "shh";
     maintainers = with lib.maintainers; [
       erdnaxe
       kuflierl
     ];
   };
-}
+})
