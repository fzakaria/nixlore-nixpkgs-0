From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-cli: allow building in the sandbox on Darwin
Date: Fri, 27 Nov 2026 18:02:21 +0000
Message-ID: <594284.patch.2b9f8fb5a850@nixpkgs.nixlore.dev>
In-Reply-To: <594284@nixpkgs.nixlore.dev>
References: <594284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594284/commits/2b9f8fb5a8503394dfcb4d91dcc87dd02fb0089f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 4ec8f6aaeeac..3aebd0a5b591 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -137,6 +137,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Long macOS tmpdir path gets wrapped mid-assertion
     "test_output_file_missing_parent_raises"
+
+    # AssertionError: assert 'None' == '2'
+    # (it's a race)
+    "test_executing_command_sends_project_definition_in_telemetry_data"
   ];
 
   disabledTestPaths = [
@@ -183,6 +187,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --zsh <($out/bin/snow --show-completion zsh)
   '';
 
+  # Required for testing in the sandbox
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/snowflakedb/snowflake-cli/blob/${finalAttrs.src.tag}/RELEASE-NOTES.md";
     homepage = "https://docs.snowflake.com/en/developer-guide/snowflake-cli-v2/index";
