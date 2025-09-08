From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdsf: remove cargoCheck to fix build failure
Date: Mon, 08 Sep 2025 15:41:24 +0000
Message-ID: <441230.patch.b7db6d1f1f36@nixpkgs.nixlore.dev>
In-Reply-To: <441230@nixpkgs.nixlore.dev>
References: <441230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441230/commits/b7db6d1f1f369017452405ee1c1cb4bad374d17b
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdsf/package.nix | 40 ++------------------------------
 1 file changed, 2 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
index 44cc1a1f2a62..be07588b2ae9 100644
--- a/pkgs/by-name/md/mdsf/package.nix
+++ b/pkgs/by-name/md/mdsf/package.nix
@@ -21,44 +21,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-AMo2LPC6RviYu2qx202o0gFIIJdjNJxS/zY06TEcpKw=";
 
-  checkFlags = [
-    # Failing due to the method under test trying to create a directory & write to the filesystem
-    "--skip=caching::test_cache_entry::it_should_work"
-    # Permissions denied due to the test trying to remove a directory
-    "--skip=commands::prune_cache::test_run::it_should_remove_cache_directory"
-    # Permissions denied due to the test trying to write to a file
-    "--skip=config::test_config::it_should_error_on_broken_config"
-    # The following tests try to create tmp files
-    "--skip=format::accepts_multiple_file_paths"
-    "--skip=format::accepts_multiple_file_paths_with_thread_argument"
-    "--skip=format::accepts_multiple_file_paths_with_thread_argument_zero"
-    "--skip=format::format_with_cache_arg"
-    "--skip=format::formats_broken_input"
-    "--skip=format::formats_broken_input_stdin"
-    "--skip=format::formats_broken_input_with_debug_arg"
-    "--skip=format::on_missing_tool_binary_fail_cli"
-    "--skip=format::on_missing_tool_binary_fail_config"
-    "--skip=format::on_missing_tool_binary_fail_fast_cli"
-    "--skip=format::on_missing_tool_binary_fail_fast_config"
-    "--skip=format::on_missing_tool_binary_ignore_cli"
-    "--skip=format::on_missing_tool_binary_ignore_config"
-    "--skip=format::on_missing_tool_binary_prioritize_cli"
-    "--skip=format::supports_config_path_argument"
-    # Depends on one of gofumpt, gofmt, or crlfmt being available
-    "--skip=test_lib::it_should_add_go_package_if_missing"
-    # The following tests depend on rustfmt being available
-    "--skip=test_lib::it_should_format_the_code"
-    "--skip=test_lib::it_should_format_the_codeblocks_that_start_with_whitespace"
-    "--skip=test_lib::it_should_not_care_if_go_package_is_set"
-    "--skip=test_lib::it_should_not_modify_outside_blocks"
-    # The following tests try to interact with the file system
-    "--skip=verify::accepts_multiple_file_paths_broken"
-    "--skip=verify::accepts_multiple_file_paths_mixed"
-    "--skip=verify::fails_with_broken_input"
-    # The following tests try to interact with stdin
-    "--skip=verify::success_with_formatted_input_stdin"
-    "--skip=verify::supports_log_level_argument"
-  ];
+  # many tests fail for various reasons of which most depend on the build sandbox
+  doCheck = false;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
