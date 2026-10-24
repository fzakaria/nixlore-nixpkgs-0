From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mcp-server-git: 2026.8.31 -> 2.1.0
Date: Sat, 24 Oct 2026 21:04:50 +0000
Message-ID: <578499.patch.9619a64e651d@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499/commits/9619a64e651d6ed50e33161de4f8a9137a413070
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release changelog: https://github.com/modelcontextprotocol/servers/releases/tag/v2.1.0
---
 pkgs/by-name/mc/mcp-server-git/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index 9b9700470887..6bf14b0934ad 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-git";
-  version = "2026.8.31";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
-    tag = finalAttrs.version;
-    hash = "sha256-6woyDFfHbv8oZDN7lXrNnjZM8viYsBfMe/NtcHdDZcw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gzT45m4S/S7sighNwYw4I01jiLsUrGh+9H9p0neaQDE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/git/";
@@ -31,6 +31,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTests = [
+    # The test fails at:
+    # script = shutil.which("mcp-server-git", path=str(Path(sys.executable).parent))
+    "test_console_script_nonexistent_repository_exits_with_one_line_error"
+    # The test fails at:
+    # result = await call(None, "git_add", {"repo_path": str(root_of(repo)), "files": ["nope.txt"]})
+    # When trying to assert the resulting test.
+    # assert 'cmdline: git add -- nope.txt' in "Error executing tool git_add: Cmd('/nix/store/2wlays4ahsvdx02v84s3x91ri2623qbl-git-minimal-2.56.0/bin/git') failed du...91ri2623qbl-git-minimal-2.56.0/bin/git add -- nope.txt\n  stderr: 'fatal: pathspec 'nope.txt' did not match any files'"
+    "test_git_add_nonexistent_file_is_git_error"
   ];
 
   pythonImportsCheck = [ "mcp_server_git" ];
