From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] neocmakelsp: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 14:10:26 +0000
Message-ID: <584958.patch.5246ebb2dbfd@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958/commits/5246ebb2dbfd4e93cf24c0235cb28a8b6e01b3c3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ne/neocmakelsp/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neocmakelsp/package.nix b/pkgs/by-name/ne/neocmakelsp/package.nix
index aa2de64d1dae..d7a2acdf965f 100644
--- a/pkgs/by-name/ne/neocmakelsp/package.nix
+++ b/pkgs/by-name/ne/neocmakelsp/package.nix
@@ -3,16 +3,21 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  oniguruma,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neocmakelsp";
   version = "0.11.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "neocmakelsp";
     repo = "neocmakelsp";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AgwrIdEh2w92hr9SFnpOnsR48yTyInkD/6uaWeGc0mQ=";
   };
 
@@ -20,17 +25,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
   ];
 
+  buildInputs = [ oniguruma ];
+
   postInstall = ''
     installShellCompletion --bash completions/bash/neocmakelsp
     installShellCompletion --fish completions/fish/neocmakelsp.fish
     installShellCompletion --zsh completions/zsh/_neocmakelsp
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "CMake lsp based on tower-lsp and treesitter";
     homepage = "https://github.com/neocmakelsp/neocmakelsp";
+    changelog = "https://github.com/neocmakelsp/neocmakelsp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
