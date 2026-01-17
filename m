From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prek: 0.2.20 -> 0.2.30
Date: Sat, 17 Jan 2026 01:47:15 +0000
Message-ID: <480876.patch.fa9d9810bd60@nixpkgs.nixlore.dev>
In-Reply-To: <480876@nixpkgs.nixlore.dev>
References: <480876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480876/commits/fa9d9810bd60b8861ef5cd21a6c670163d676e8b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/j178/prek/blob/v0.2.30/CHANGELOG.md
---
 pkgs/by-name/pr/prek/package.nix | 38 ++++++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index cb2506ceea57..c4b42b2ce913 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -5,21 +5,22 @@
   git,
   uv,
   python312,
+  versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.2.20";
+  version = "0.2.30";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AZyYjgUd2dGnBUHwo/cPagFE8IJmzsgMLwebTypLAgE=";
+    hash = "sha256-IqFUJNFs7a/M9IUNEwW40EZTAh+6a5Ov37xg5c9iwRc=";
   };
 
-  cargoHash = "sha256-a1yBu4MuyR0veBSQAUdaE/9rB04i6RVJ/NdWNmpRzmM=";
+  cargoHash = "sha256-KOpQ3P9cmcWYT3bPKtKpzHPagX4b9hH0EiWGpt98NnE=";
 
   nativeCheckInputs = [
     git
@@ -45,7 +46,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useNextest = true;
 
   # some python tests use uv, which in turn needs python
-  UV_PYTHON = "${python312}/bin/python";
+  env = {
+    UV_PYTHON = "${python312}/bin/python";
+    UV_NO_MANAGED_PYTHON = true;
+    UV_SYSTEM_PYTHON = true;
+  };
+
+  cargoTestFlags = [ "--no-fail-fast" ];
 
   checkFlags = map (t: "--skip ${t}") [
     # these tests require internet access
@@ -67,6 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "rust::remote_hooks"
     "rust::remote_hooks_with_lib_deps"
     "unsupported::unsupported_language"
+    "remote_hook_non_workspace"
     # "meta_hooks"
     "reuse_env"
     "docker::docker"
@@ -145,8 +153,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "run_in_non_git_repo"
     # depends on locale
     "init_nonexistent_repo"
+    # https://github.com/astral-sh/uv/issues/8635
+    "alternate_config_file"
+    "basic_discovery"
+    "color"
+    "cookiecutter_template_directories_are_skipped"
+    "empty_entry"
+    "git_dir_respected"
+    "git_env_vars_not_leaked_to_pip_install"
+    "gitignore_respected"
+    "invalid_entry"
+    "local_python_hook"
+    "orphan_projects"
+    "run_with_selectors"
+    "run_with_stdin_closed"
+    "show_diff_on_failure"
+    "submodule_discovery"
+    "workspace_install_hooks"
+    # We don't have git info; we run versionCheckHook instead
+    "version_info"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
