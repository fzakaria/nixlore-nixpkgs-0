From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.1.6 -> 0.2.1
Date: Sun, 14 Sep 2025 21:24:56 +0000
Message-ID: <443004.patch.77f6b6239414@nixpkgs.nixlore.dev>
In-Reply-To: <443004@nixpkgs.nixlore.dev>
References: <443004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443004/commits/77f6b623941429a81e266f42a060e12b2211ec63
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a huge milestone release that introduces Workspace Mode — first‑class monorepo support.

Release notes: https://github.com/j178/prek/releases/tag/v0.2.0
Release notes: https://github.com/j178/prek/releases/tag/v0.2.1
---
 pkgs/by-name/pr/prek/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index dbd0b8db832c..700ffd30869a 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.1.6";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MVdd67ssP64aEV6rjNA3fxypqKn0lJe/UN2waCEkLJM=";
+    hash = "sha256-pnAyyCvPCObW5NrMY72XsX5SqcnmIKCrQW5v3nyFCcU=";
   };
 
-  cargoHash = "sha256-XW8na9kXgn7gKaN7OYlEGTv8cgtzKXggj1uXlvQh4N4=";
+  cargoHash = "sha256-hSmlWPhR5wt2JIwNnRKX1zkOks5G+SSepIRVTWsu6bo=";
 
   preBuild = ''
     version312_str=$(${python312}/bin/python -c 'import sys; print(sys.version_info[:3])')
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # "meta_hooks"
     "reuse_env"
     "docker::docker"
+    "docker::workspace_docker"
     "docker_image::docker_image"
     "pygrep::basic_case_sensitive"
     "pygrep::case_insensitive"
@@ -95,6 +96,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "subdirectory"
     "check_yaml_hook"
     "check_yaml_multiple_document"
+    "builtin_hooks_workspace_mode"
+    "fix_byte_order_marker_hook"
+    "fix_byte_order_marker"
     # does not properly use TMP
     "hook_impl"
   ];
@@ -102,6 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/j178/prek";
     description = "Better `pre-commit`, re-engineered in Rust ";
+    mainProgram = "prek";
     changelog = "https://github.com/j178/prek/releases/tag/${finalAttrs.src.tag}";
     license = [ lib.licenses.mit ];
     maintainers = [ lib.maintainers.knl ];
