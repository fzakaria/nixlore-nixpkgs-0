From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: 216 -> 224
Date: Thu, 11 Jun 2026 09:31:05 +0000
Message-ID: <530668.patch.d5107931b19f@nixpkgs.nixlore.dev>
In-Reply-To: <530668@nixpkgs.nixlore.dev>
References: <530668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530668/commits/d5107931b19fcba457e207645992e20d20dcf028
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/mostlygeek/llama-swap/releases

Additional changes:

1. One of the tests now creates a bash script, so we need to fix said
bash script's shebang.
2. The embedded UI has moved.

(cherry picked from commit c8fec47e784018896fbae9d1291d41e26680a314)
---
 pkgs/by-name/ll/llama-swap/package.nix | 17 ++++++++++++-----
 pkgs/by-name/ll/llama-swap/ui.nix      |  2 +-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index 59758a573257..94762b624033 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -8,6 +8,8 @@
 
   callPackage,
 
+  bash,
+
   nixosTests,
   nix-update-script,
 }:
@@ -17,7 +19,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "llama-swap";
-  version = "216";
+  version = "224";
 
   outputs = [
     "out"
@@ -28,7 +30,7 @@ buildGoModule (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PHSY4z2h406xL+EcIYyrzr4s28txO7SCsWm8hrXf+2U=";
+    hash = "sha256-IblAaM9FBdI2Y9rg36SWpclQ0jV6Y93RC+N+cXWEO94=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -41,7 +43,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-QysQ7YdwJcLTziwL25j73n3tQVvzVQIFxN4GkTU8JZg=";
+  vendorHash = "sha256-b+RreafBMCWT/jbWTlXaiDRzA4DRe76WaCEbrfRxV/4=";
 
   passthru.ui = callPackage ./ui.nix { llama-swap = finalAttrs.finalPackage; };
 
@@ -58,13 +60,18 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  postPatch = ''
+    substituteInPlace internal/process/process_command_forking_test.go \
+      --replace "#!/bin/bash" "#!${lib.getExe bash}"
+  '';
+
   preBuild = ''
     # ldflags based on metadata from git and source
     ldflags+=" -X main.commit=$(cat COMMIT)"
     ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
 
-    # copy for go:embed in proxy/ui_embed.go
-    cp -r ${finalAttrs.passthru.ui}/ui_dist proxy/
+    # copy for go:embed in internal/server/ui_embed.go
+    cp -r ${finalAttrs.passthru.ui}/ui_dist internal/server/
   '';
 
   excludedPackages = [
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index 15a326366bff..9d43a142c60d 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -11,7 +11,7 @@ buildNpmPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace vite.config.ts \
-      --replace-fail "../proxy/ui_dist" "${placeholder "out"}/ui_dist"
+      --replace-fail "../internal/server/ui_dist" "${placeholder "out"}/ui_dist"
   '';
 
   sourceRoot = "${finalAttrs.src.name}/ui-svelte";
