From: "m3l6h" <8094643+M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] mdsf: 0.5.1 -> 0.10.4
Date: Wed, 20 Aug 2025 16:40:08 +0000
Message-ID: <435318.patch.ec4a2c8e6d03@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/ec4a2c8e6d03575a3c36b61c9567cc377e6d65da
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hougesen/mdsf/blob/v0.10.4/CHANGELOG.md#v0104
---
 pkgs/by-name/md/mdsf/package.nix | 49 ++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
index 0637d345e27b..c9bdd1c25159 100644
--- a/pkgs/by-name/md/mdsf/package.nix
+++ b/pkgs/by-name/md/mdsf/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   pname = "mdsf";
-  version = "0.5.1";
+  version = "0.10.4";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -16,17 +16,48 @@ rustPlatform.buildRustPackage {
     owner = "hougesen";
     repo = "mdsf";
     tag = "v${version}";
-    hash = "sha256-KHTWE3ENRc/VHrgwAag6DsnEU3c8Nqw15jR5jWlNrk4=";
+    hash = "sha256-NH3DE6ef1HuS5ADVFros+iDQMZVVgG8V9OuFzzkig8g=";
   };
 
-  cargoHash = "sha256-kgqRwYjDc/eV9wv1G6aAhfrGpoYDPCFfqaTm+T2p7uw=";
+  cargoHash = "sha256-dGqFRXezzqOpHA74fnLUGQAI8KgbPmWIL46UP0wza40=";
 
   checkFlags = [
-    "--skip=tests::it_should_add_go_package_if_missing"
-    "--skip=tests::it_should_format_the_code"
-    "--skip=tests::it_should_format_the_codeblocks_that_start_with_whitespace"
-    "--skip=tests::it_should_not_care_if_go_package_is_set"
-    "--skip=tests::it_should_not_modify_outside_blocks"
+    # Failing due to the method under test trying to create a directory & write to the filesystem
+    "--skip=caching::test_cache_entry::it_should_work"
+    # Permissions denied due to the test trying to remove a directory
+    "--skip=commands::prune_cache::test_run::it_should_remove_cache_directory"
+    # Permissions denied due to the test trying to write to a file
+    "--skip=config::test_config::it_should_error_on_broken_config"
+    # The following tests try to create tmp files
+    "--skip=format::accepts_multiple_file_paths"
+    "--skip=format::accepts_multiple_file_paths_with_thread_argument"
+    "--skip=format::accepts_multiple_file_paths_with_thread_argument_zero"
+    "--skip=format::format_with_cache_arg"
+    "--skip=format::formats_broken_input"
+    "--skip=format::formats_broken_input_stdin"
+    "--skip=format::formats_broken_input_with_debug_arg"
+    "--skip=format::on_missing_tool_binary_fail_cli"
+    "--skip=format::on_missing_tool_binary_fail_config"
+    "--skip=format::on_missing_tool_binary_fail_fast_cli"
+    "--skip=format::on_missing_tool_binary_fail_fast_config"
+    "--skip=format::on_missing_tool_binary_ignore_cli"
+    "--skip=format::on_missing_tool_binary_ignore_config"
+    "--skip=format::on_missing_tool_binary_prioritize_cli"
+    "--skip=format::supports_config_path_argument"
+    # Depends on one of gofumpt, gofmt, or crlfmt being available
+    "--skip=test_lib::it_should_add_go_package_if_missing"
+    # The following tests depend on rustfmt being available
+    "--skip=test_lib::it_should_format_the_code"
+    "--skip=test_lib::it_should_format_the_codeblocks_that_start_with_whitespace"
+    "--skip=test_lib::it_should_not_care_if_go_package_is_set"
+    "--skip=test_lib::it_should_not_modify_outside_blocks"
+    # The following tests try to interact with the file system
+    "--skip=verify::accepts_multiple_file_paths_broken"
+    "--skip=verify::accepts_multiple_file_paths_mixed"
+    "--skip=verify::fails_with_broken_input"
+    # The following tests try to interact with stdin
+    "--skip=verify::success_with_formatted_input_stdin"
+    "--skip=verify::supports_log_level_argument"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -34,7 +65,7 @@ rustPlatform.buildRustPackage {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Tool for formatting a linting markdown code snippets using language specific tools";
+    description = "Format markdown code blocks using your favorite tools";
     homepage = "https://github.com/hougesen/mdsf";
     changelog = "https://github.com/hougesen/mdsf/releases";
     license = lib.licenses.mit;
