From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jarl: revert 0.5.0 -> 0.6.0-unstable-2026-08-30
Date: Wed, 21 Oct 2026 16:05:12 +0000
Message-ID: <576901.patch.dbd6e7ffcebc@nixpkgs.nixlore.dev>
In-Reply-To: <576901@nixpkgs.nixlore.dev>
References: <576901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576901/commits/dbd6e7ffcebc7edd3c39dde2f4b95107ec239740
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 25ba6913479b58bbfe6c91c68aa13acdf2d5bb7c.
---
 pkgs/by-name/ja/jarl/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
index 2b98dcedbb70..1b70e8ff0af3 100644
--- a/pkgs/by-name/ja/jarl/package.nix
+++ b/pkgs/by-name/ja/jarl/package.nix
@@ -5,17 +5,19 @@
   fetchFromGitHub,
   git,
   installShellFiles,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jarl";
-  version = "0.6.0-unstable-2026-08-30"; # TODO revert unstable with next version
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "etiennebacher";
     repo = "jarl";
-    rev = "0abcc17f335010419fa9cae463d746ad1343477e";
-    hash = "sha256-zUOCHL/AKDzOmWbnpP6BccEJ+tmtRvI1vQ+T/sCnXvY=";
+    tag = finalAttrs.version;
+    hash = "sha256-MFP1xMNnJ9mfHuUu6hqE9B7nRgI2HfXBpblo3sFnAwo=";
   };
 
   postPatch = ''
@@ -25,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                    '(?:/nix)?/(?:build)/(?:nix[\-0-9]+/)?'
   '';
 
-  cargoHash = "sha256-TnpkGOs8/IFJ1trzMijOTmX3BR2P3GsBhyv0GVCwHsc=";
+  cargoHash = "sha256-Rhv9Wku/bRl28nrXYof+6VAgl2K4ysILRQa1v19r0pU=";
 
   # integrations test require git at build time (jarl >= 0.5.0)
   nativeBuildInputs = [
@@ -43,6 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # "--test integration_tests"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
   # TODO: Upstream also provides Elvish and PowerShell completions,
@@ -57,6 +61,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <(COMPLETE=zsh $out/bin/jarl) \
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Just another R linter";
     homepage = "https://jarl.etiennebacher.com";
