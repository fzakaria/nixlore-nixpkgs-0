From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just: 1.58.0 -> 1.59.0
Date: Sat, 17 Oct 2026 03:37:15 +0000
Message-ID: <575110.patch.453718f0c024@nixpkgs.nixlore.dev>
In-Reply-To: <575110@nixpkgs.nixlore.dev>
References: <575110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575110/commits/453718f0c024270e6c1213dc762adda4d16dffdb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/casey/just/blob/1.59.0/CHANGELOG.md
---
 pkgs/by-name/ju/just/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index 1cf17a6dcbcb..6f309d0fd0d6 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -16,12 +16,10 @@
   # run the compiled `generate-book` utility to prepare the files for mdbook
   withDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
-let
-  version = "1.58.0";
-in
-rustPlatform.buildRustPackage {
-  inherit version;
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "just";
+  version = "1.59.0";
   outputs = [
     "out"
   ]
@@ -35,11 +33,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "casey";
     repo = "just";
-    tag = version;
-    hash = "sha256-yAjirHM3/+Pv9AhcaW7Ab992vwQhh20axK42Gl2LNEA=";
+    tag = finalAttrs.version;
+    hash = "sha256-3VMa1BhVIstQNg9Vl0WsVwWe9OKoqGywWZvmdWJOiBM=";
   };
 
-  cargoHash = "sha256-zpP5XLmgQFH4+B97zMhh+iE6kS+PHTh9heH89rXCQo0=";
+  cargoHash = "sha256-eFHruoEJXQdyryoQMH88vfqo3gXfjdFqlcqq2usNPC8=";
 
   nativeBuildInputs =
     lib.optionals (installShellCompletions || installManPages) [ installShellFiles ]
@@ -81,6 +79,7 @@ rustPlatform.buildRustPackage {
     "--skip=config::tests::show_arguments" # interferes with JUST_CHOOSER being set
     "--skip=edit::editor_precedence" # trying to run "vim" fails as there's no /usr/bin/env or which in the sandbox to find vim and the dependency is not easily patched
     "--skip=shebang::run_shebang" # test case very rarely fails with "Text file busy"
+    "--skip=shebang::powershell_shebang_on_unix_has_no_bom" # requires powershell
   ];
 
   postInstall =
@@ -110,7 +109,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     homepage = "https://github.com/casey/just";
-    changelog = "https://github.com/casey/just/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/casey/just/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "Handy way to save and run project-specific commands";
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [
@@ -120,4 +119,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "just";
   };
-}
+})
