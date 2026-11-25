From: "Jakob Lechner" <mail@jalr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: 2.20.0 -> 2.32.0
Date: Wed, 25 Nov 2026 14:04:57 +0000
Message-ID: <593085.patch.8b52d581dad8@nixpkgs.nixlore.dev>
In-Reply-To: <593085@nixpkgs.nixlore.dev>
References: <593085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593085/commits/8b52d581dad8be05b4e19346729b7370043eb912
X-GitHub-Login: jalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build on master, which failed in pythonRuntimeDepsCheck:
pycryptodomex~=3.23.0 not satisfied by version 3.24.1.

- add altair and polars to dependencies
- drop disabledTestPaths for the polars tests, as polars is now packaged
- drop the completion test deselects that are no longer needed
- update the bash completion deselect path (test/ -> mycli_test/)
---
 pkgs/by-name/my/mycli/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index bbe91377222d..9163450c529f 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mycli";
-  version = "2.20.0";
+  version = "2.32.0";
   pyproject = true;
 
   # test_ssh_tunnel.py binds to localhost to find a free port; the darwin
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "dbcli";
     repo = "mycli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jbEbyY5N6IY344sLiY9cjhPbwzHtNUJK4+SXkXU2lqM=";
+    hash = "sha256-3Di1YoLR2x87Fjswi2h4trewYgi2gCsSx5fdu1eThYc=";
   };
 
   pythonRelaxDeps = [
@@ -42,6 +42,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies =
     with python3Packages;
     [
+      altair
       cli-helpers
       click
       clickdc
@@ -50,6 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jinja2
       keyring
       llm
+      polars
       prompt-toolkit
       pycryptodomex
       pygments
@@ -72,20 +74,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest-random-order
   ]);
 
-  disabledTestPaths = [
-    # require optional polars dependency (not packaged)
-    "test/pytests/test_polars_transform.py"
-    "test/pytests/test_polars_completion.py"
-  ];
-
   pytestFlags = [
-    # environment-specific completion keyword differences
-    "--deselect=test/pytests/test_smart_completion_public_schema_only.py::test_backticked_column_completion_three_character"
-    "--deselect=test/pytests/test_smart_completion_public_schema_only.py::test_backticked_column_completion_two_character"
-    "--deselect=test/pytests/test_naive_completion.py::test_function_name_completion"
     # bash completion harness is sensitive to the system bash version and
     # exercises only the static completion script, not the packaged code
-    "--deselect=test/pytests/test_bash_completion.py::test_bash_completion_matches_mycli_completion_behavior"
+    "--deselect=mycli_test/pytests/test_bash_completion.py::test_bash_completion_matches_mycli_completion_behavior"
   ];
 
   meta = {
