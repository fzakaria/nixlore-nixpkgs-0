From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] ferium: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:01 +0000
Message-ID: <585126.patch.901288120684@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/9012881206840d1353a5deac79459800dad28c2a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fe/ferium/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/ferium/package.nix b/pkgs/by-name/fe/ferium/package.nix
index c5390afec1eb..2a6db31ff517 100644
--- a/pkgs/by-name/fe/ferium/package.nix
+++ b/pkgs/by-name/fe/ferium/package.nix
@@ -3,16 +3,21 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  pkg-config,
+  zstd,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ferium";
   version = "4.7.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "gorilla-devs";
     repo = "ferium";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eeQjezB6pRdnPADLgDLo8b+bUSP12gfBhFNt/uYCwHU=";
   };
 
@@ -24,7 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Requires an internet connection
   doCheck = false;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ zstd ];
 
   postInstall = ''
     for shell in bash fish zsh; do
@@ -33,10 +43,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Fast and multi-source CLI program for managing Minecraft mods and modpacks from Modrinth, CurseForge, and GitHub Releases";
     mainProgram = "ferium";
     homepage = "https://github.com/gorilla-devs/ferium";
+    changelog = "https://github.com/gorilla-devs/ferium/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       leo60228
