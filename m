From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jarl: 0.5.0 -> 0.6.0-unstable-2026-08-30
Date: Thu, 10 Sep 2026 20:17:55 +0000
Message-ID: <561991.patch.25ba6913479b@nixpkgs.nixlore.dev>
In-Reply-To: <561991@nixpkgs.nixlore.dev>
References: <561991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561991/commits/25ba6913479b58bbfe6c91c68aa13acdf2d5bb7c
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upgrade to a commit after 0.6.0 where Cargo.lock has no stale pins
that break the build
- Disable versioncheckhook
- Disable automatic upgrades
---
 pkgs/by-name/ja/jarl/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
index d5ea61807399..3055d2718c03 100644
--- a/pkgs/by-name/ja/jarl/package.nix
+++ b/pkgs/by-name/ja/jarl/package.nix
@@ -3,19 +3,17 @@
   rustPlatform,
   fetchFromGitHub,
   git,
-  versionCheckHook,
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jarl";
-  version = "0.5.0";
+  version = "0.6.0-unstable-2026-08-30"; # TODO revert unstable with next version
 
   src = fetchFromGitHub {
     owner = "etiennebacher";
     repo = "jarl";
-    tag = finalAttrs.version;
-    hash = "sha256-MFP1xMNnJ9mfHuUu6hqE9B7nRgI2HfXBpblo3sFnAwo=";
+    rev = "0abcc17f335010419fa9cae463d746ad1343477e";
+    hash = "sha256-zUOCHL/AKDzOmWbnpP6BccEJ+tmtRvI1vQ+T/sCnXvY=";
   };
 
   postPatch = ''
@@ -25,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                    '(?:/nix)?/(?:build)/(?:nix[\-0-9]+/)?'
   '';
 
-  cargoHash = "sha256-Rhv9Wku/bRl28nrXYof+6VAgl2K4ysILRQa1v19r0pU=";
+  cargoHash = "sha256-TnpkGOs8/IFJ1trzMijOTmX3BR2P3GsBhyv0GVCwHsc=";
 
   # integrations test require git at build time (jarl >= 0.5.0)
   nativeBuildInputs = [ git ];
@@ -40,16 +38,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # "--test integration_tests"
   ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
   postInstall = ''
     rm $out/bin/xtask_codegen
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Just another R linter";
     homepage = "https://jarl.etiennebacher.com";
