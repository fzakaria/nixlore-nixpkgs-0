From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llama-swap: 249 -> 262
Date: Thu, 03 Sep 2026 16:02:41 +0000
Message-ID: <559567.patch.7fd1437f4cc2@nixpkgs.nixlore.dev>
In-Reply-To: <559567@nixpkgs.nixlore.dev>
References: <559567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559567/commits/7fd1437f4cc23da94c86f2e74b685fde22527022
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mostlygeek/llama-swap/releases/tag/v262
---
 pkgs/by-name/ll/llama-swap/package.nix | 12 +++++++-----
 pkgs/by-name/ll/llama-swap/ui.nix      |  4 ++--
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index 85cae79471c4..b77befa28d4c 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
 
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
 
@@ -19,9 +19,9 @@
 let
   canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 in
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "249";
+  version = "262";
 
   outputs = [
     "out"
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7wXOL8XtcKV6Abdxar25C85ODQ34RYOAGYCTaCXxPpY=";
+    hash = "sha256-DAYaR+N7alGbdLsGlaiDlsHiqxOMg65069i/vHOkLKk=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -45,7 +45,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-MhR8B2+Yb/xqrTlIxaVHLoQf1eTOO49c65l72IAuZyU=";
+  vendorHash = "sha256-yelob7FlaGymASUP0DAUkALQm5vnXZnN5ThbnSkH2Ak=";
 
   # Upstream only embeds the UI when this build tag is set.
   tags = lib.optionals withUI [ "embed_ui" ];
@@ -68,6 +68,8 @@ buildGoModule (finalAttrs: {
   postPatch = ''
     substituteInPlace internal/process/process_command_forking_test.go \
       --replace-fail "#!/bin/bash" "#!${lib.getExe bash}"
+    substituteInPlace cmd/vllm-wrapper/main_test.go \
+      --replace-fail "#!/bin/bash" "#!${lib.getExe bash}"
   '';
 
   preBuild = ''
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index a8871af6532a..135daeb4599e 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -7,14 +7,14 @@
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
   inherit (llama-swap) version src;
-  npmDepsHash = "sha256-6MPXQtmaz97D9PUU2Nn5DH/2HZNP/rnAWVSck/FiCyk=";
+  npmDepsHash = "sha256-lmhRJ8275PIQ+7vHdr9aZ31lYeXUkXrWnlvuwOadjRQ=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
       --replace-fail "../internal/server/ui_dist" "${placeholder "out"}/ui_dist"
   '';
 
-  sourceRoot = "${finalAttrs.src.name}/ui-svelte";
+  sourceRoot = "${finalAttrs.src.name}/ui";
 
   # bundled "ui_dist" doesn't need node_modules
   postInstall = ''
