From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rbtools: skip git-svn tests requiring svn checkout
Date: Mon, 18 May 2026 10:40:29 +0000
Message-ID: <521525.patch.57b570768aaa@nixpkgs.nixlore.dev>
In-Reply-To: <521525@nixpkgs.nixlore.dev>
References: <521525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521525/commits/57b570768aaac947b38d5d3382a8911fa925f49e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rbtools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
index 61e67de684d5..69ee8a2007a7 100644
--- a/pkgs/development/python-modules/rbtools/default.nix
+++ b/pkgs/development/python-modules/rbtools/default.nix
@@ -72,6 +72,7 @@ buildPythonPackage rec {
     "rbtools/diffs/tests/test_apple_diff_tool.py::AppleDiffToolTests::test_run_diff_file_with_text_differences" # AssertionError: b'---[38 chars]0000 +0000\n+++ /path2.txt\t2022-09-26 10:20:3[42 chars]ar\n' != b'---[38 chars]0000 -0700\n+++ /path2.txt\t2022-09-26 10:20:3[42 chars]ar\n'
     # rbtools.utils.process.RunProcessError: Unexpected error executing the command: svn co file:///build/source/rbtools/clients/tests/testdata/svn-repo /build/rbtools._bw2ih4g/working/svn-repo
     "rbtools/clients/tests/test_svn.py"
+    "rbtools/clients/tests/test_git.py::GitSubversionClientTests"
     "rbtools/utils/tests/test_source_tree.py"
     "rbtools/clients/tests/test_scanning.py::ScanningTests::test_scanning_nested_repos_1"
     "rbtools/clients/tests/test_scanning.py::ScanningTests::test_scanning_nested_repos_2"
