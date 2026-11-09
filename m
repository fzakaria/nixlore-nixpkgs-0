From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.swh-core: 4.6.2 -> 5.0.2
Date: Mon, 09 Nov 2026 21:27:10 +0000
Message-ID: <585705.patch.8f55057d8edb@nixpkgs.nixlore.dev>
In-Reply-To: <585705@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705/commits/8f55057d8edbd9899db3e3b51a34c6c6f5304828
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-core/default.nix       | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 60c3cfe9833d..2e7b6113fb0d 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -6,8 +6,9 @@
   pythonAtLeast,
 
   # build-system
-  setuptools,
-  setuptools-scm,
+  hatchling,
+  hatch-requirements-txt,
+  hatch-vcs,
 
   # dependencies
   backports-entry-points-selectable,
@@ -51,7 +52,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-core";
-  version = "4.6.2";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -60,17 +61,13 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CMTdRP1S9m2d9TiZEr491fcN5zpJtJ3N4hfpVTHfrnY=";
+    hash = "sha256-0k+erTXt/GyJXQN+v5qzlNg+BUl1185MLOZ6U8ySi7U=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  pythonRelaxDeps = [
-    # we patched click 8.2.1
-    "click"
+    hatchling
+    hatch-requirements-txt
+    hatch-vcs
   ];
 
   dependencies = [
@@ -126,9 +123,19 @@ buildPythonPackage (finalAttrs: {
     "swh/core/tests/test_cli_nar.py"
     "swh/core/tests/test_nar.py"
     "swh/core/tests/test_tarball.py"
+    # Most of the tests are failing for different reasons (e.g., it cannot find psql)
+    "swh/core/db/tests/test_db_utils.py"
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # <Result AssertionError("assert {'test': {'cl...23043/tests'}} == {}\n  \n  Left contains 1 more item:\n  \x1b[0m{\x1b[...stgres@127.0.0.1:23043/tests\x1b[39;49;00m\x1b[33m'\x1b[39;49;00m}}\x1b[90m\x1b[39;49;00m\n  Use -v to get more diff")>
+    "test_config_file"
+    # AssertionError: assert {'backend': {...23043/tests'}} == {'backend': {'cls': 'memory'}}
+    "test_config_overload"
+    # psql not found
+    "test_cli_swh_db_shell"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # FileExistsError: [Errno 17] File exists:
     "test_uncompress_upper_archive_extension"
     # AssertionError: |500 - 632.1152460000121| not within 100
