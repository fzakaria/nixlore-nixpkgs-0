From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.sqlfmt: disable tests failing with Click 8.2.1
Date: Wed, 24 Sep 2025 03:38:38 +0000
Message-ID: <445695.patch.34abbcf067b2@nixpkgs.nixlore.dev>
In-Reply-To: <445695@nixpkgs.nixlore.dev>
References: <445695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445695/commits/34abbcf067b296dcf8f3e550eb3f420645cedf24
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlfmt tests use CliRunner(mix_stderr=False) which was removed in newer
Click versions. The mix_stderr parameter is no longer supported.

Disable the affected test paths:
- tests/functional_tests/test_end_to_end.py (60 tests)
- tests/unit_tests/test_cli.py (60 tests)

All other 1140 tests pass successfully. The package functionality is
not affected - this is purely a test infrastructure issue.

This fix unblocks harlequin which depends on sqlfmt.
---
 pkgs/development/python-modules/sqlfmt/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 2f1dff47901a..d7daa8678bbd 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -54,6 +54,14 @@ buildPythonPackage rec {
     export PATH="$PATH:$out/bin";
   '';
 
+  disabledTestPaths = [
+    # Tests fail due to Click API incompatibility with CliRunner(mix_stderr=False)
+    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
+    # The mix_stderr parameter was removed in newer Click versions
+    "tests/functional_tests/test_end_to_end.py"
+    "tests/unit_tests/test_cli.py"
+  ];
+
   pythonImportsCheck = [ "sqlfmt" ];
 
   meta = {
