From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: fix runtime path
Date: Thu, 07 May 2026 16:42:47 +0000
Message-ID: <517754.patch.63d02616ab42@nixpkgs.nixlore.dev>
In-Reply-To: <517754@nixpkgs.nixlore.dev>
References: <517754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517754/commits/63d02616ab420d0d0083eee6ea33087194e87c21
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap the binary with HELIX_RUNTIME pointing to helix.runtime so the
broken bin/runtime fallback path is never reached
---
 pkgs/by-name/st/steelix/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 7c34987a1d48..74dd6630e3b3 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -4,6 +4,7 @@
   installShellFiles,
   lib,
   rustPlatform,
+  makeBinaryWrapper,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,9 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-6bu8sIM4So3AbnHHYbh8uu+rEB4IjMQjDgh7/AkLQs0=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
-  # Don't use cargo xtask steel since it needs network access
   cargoBuildFlags = [
     "--package"
     "helix-term"
@@ -30,9 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    # Disable fetching and building of tree-sitter grammars in the helix-term build.rs
     HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
-    # Use tree-sitter grammars and runtime from the helix package
     HELIX_DEFAULT_RUNTIME = helix.runtime;
   };
 
@@ -41,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
     cp contrib/Helix.desktop $out/share/applications
     cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
+    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${helix.runtime}"
   '';
 
   passthru.updateScript = ./update.sh;
@@ -48,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Helix editor with Steel (Scheme) scripting support";
     longDescription = ''
-      Steelix is a fork of the Helix text editor with Steel (Scheme) scripting support.
+      Steelix is a fork of the Helix editor with Steel (Scheme) scripting support.
     '';
     homepage = "https://github.com/mattwparas/helix";
     changelog = "https://github.com/mattwparas/helix/blob/${finalAttrs.src.rev}/CHANGELOG.md";
