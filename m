From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: 1.18.1 -> 1.19.0
Date: Tue, 29 Sep 2026 08:57:16 +0000
Message-ID: <568185.patch.aa2a312d09f1@nixpkgs.nixlore.dev>
In-Reply-To: <568185@nixpkgs.nixlore.dev>
References: <568185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568185/commits/aa2a312d09f154d1f8dd69d2d21c8c4943628978
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gleam-lang/gleam/blob/v1.19.0/changelog/v1.9.md

In `1.19.0` the `echo` tests module was renamed to `output`.

Also updated `meta.description` since Gleam gained another target
in the last seven years.
---
 pkgs/by-name/gl/gleam/package.nix | 41 ++++++++++++++++---------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 432b248bd0a2..dd99cb910aec 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
-  version = "1.18.1";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "gleam-lang";
     repo = "gleam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-974B+22Lvd7KB9M0yuuxkolLtRmg42NrAX5CIrIc3Ac=";
+    hash = "sha256-uMD1ZI8A0gdQbIFvJ9q9CVSJ+jvxJiCzdJ1d2r/BHys=";
   };
 
-  cargoHash = "sha256-as+2oyOpGA71oPDGTuZhfPccr8AjsUZJFtnRLYRxFOI=";
+  cargoHash = "sha256-TZWaKlgdKKM7IUjYu96rbgWsNjHW16E+UKleB68yIh0=";
 
   nativeBuildInputs = [
     pkg-config
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [
     # These tests make network requests
-    "--skip=tests::echo::echo_dict"
+    "--skip=tests::output::echo_dict"
     "--skip=tests::escript_success_with_dependency"
     # checks files that would be gitignored, but we're not in a git repo
     "--skip=tests::all_files_have_copyright_notice"
@@ -58,21 +58,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Snapshot tests fail because a warning is shown on stdout
     # warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
     #   https://github.com/oven-sh/bun/releases/download/bun-v1.3.1/bun-darwin-x64-baseline.zip
-    "--skip=tests::echo::echo_bitarray"
-    "--skip=tests::echo::echo_bool"
-    "--skip=tests::echo::echo_charlist"
-    "--skip=tests::echo::echo_circular_reference"
-    "--skip=tests::echo::echo_custom_type"
-    "--skip=tests::echo::echo_float"
-    "--skip=tests::echo::echo_function"
-    "--skip=tests::echo::echo_importing_module_named_inspect"
-    "--skip=tests::echo::echo_int"
-    "--skip=tests::echo::echo_list"
-    "--skip=tests::echo::echo_nil"
-    "--skip=tests::echo::echo_singleton"
-    "--skip=tests::echo::echo_string"
-    "--skip=tests::echo::echo_tuple"
-    "--skip=tests::echo::echo_with_message"
+    "--skip=tests::output::echo_bitarray"
+    "--skip=tests::output::echo_bool"
+    "--skip=tests::output::echo_charlist"
+    "--skip=tests::output::echo_circular_reference"
+    "--skip=tests::output::echo_custom_type"
+    "--skip=tests::output::echo_float"
+    "--skip=tests::output::echo_function"
+    "--skip=tests::output::echo_importing_module_named_inspect"
+    "--skip=tests::output::echo_int"
+    "--skip=tests::output::echo_list"
+    "--skip=tests::output::echo_nil"
+    "--skip=tests::output::echo_singleton"
+    "--skip=tests::output::echo_string"
+    "--skip=tests::output::echo_tuple"
+    "--skip=tests::output::echo_with_message"
   ];
 
   doInstallCheck = true;
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Statically typed language for the Erlang VM";
+    description = "Statically typed language for the Erlang VM and JavaScript";
     mainProgram = "gleam";
     homepage = "https://gleam.run/";
     changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/changelog/v${lib.versions.majorMinor finalAttrs.version}.md";
@@ -89,6 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       philtaken
       llakala
+      ginkogruen
     ];
     teams = [ lib.teams.beam ];
   };
