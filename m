From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] papis: fix build failure with upstream commits
Date: Fri, 31 Jul 2026 17:33:17 +0000
Message-ID: <547844.patch.f947523dbed3@nixpkgs.nixlore.dev>
In-Reply-To: <547844@nixpkgs.nixlore.dev>
References: <547844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547844/commits/f947523dbed3605eb843b77697869a2cabad5a64
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These commits remove `isbnlib` dependency which is currently causing
build failure on our pipeline. Until the next release from upstream
fetch those commits as patches to fix the build failure.

Additionally, remove `stevedore` dependency following upstream. This was
overseen in the last version bump, papis removed `stevedore` dependency
on version `v0.15.0` [1].

Finally, consolidate disabled test entries to a single list.

[1]: https://github.com/papis/papis/blob/bafba509c36b211540594a78f3d2a678e6728079/CHANGELOG.md#L105-L106
---
 .../python-modules/papis/default.nix          | 33 ++++++++++++-------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 6fbfbac761cc..67274ffa93b1 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   hatchling,
@@ -15,7 +16,6 @@
   dominate,
   filetype,
   habanero,
-  isbnlib,
   lxml,
   platformdirs,
   prompt-toolkit,
@@ -25,7 +25,6 @@
   python-slugify,
   pyyaml,
   requests,
-  stevedore,
 
   # optional dependencies
   chardet,
@@ -70,7 +69,6 @@ buildPythonPackage (finalAttrs: {
     dominate
     filetype
     habanero
-    isbnlib
     lxml
     platformdirs
     prompt-toolkit
@@ -80,7 +78,6 @@ buildPythonPackage (finalAttrs: {
     python-slugify
     pyyaml
     requests
-    stevedore
   ]
   ++ lib.optionals withOptDeps finalAttrs.passthru.optional-dependencies.complete;
 
@@ -111,27 +108,39 @@ buildPythonPackage (finalAttrs: {
     "tests"
   ];
 
-  disabledTestPaths = [
-    # Require network access
-    "tests/downloaders"
-    "papis/downloaders/usenix.py"
-  ];
-
   disabledTests = [
     # Require network access
     "test_add_folder_name_cli"
     "test_add_link_cli"
+    "test_download_document"
     "test_get_matching_importers_by_name"
     "test_matching_importers_by_uri"
     "test_yaml_unicode_dump"
-    # FileNotFoundError: Command not found: 'init'
-    "test_git_cli"
   ]
   ++ lib.optionals withOptDeps [
     # Require network access
     "test_csl_style_download"
   ];
 
+  # Until a release >0.15.0 (that would already contain these commits)
+  patches = [
+    # Commit 44c6463: chore: move isbnlib to optional dependencies
+    (fetchpatch2 {
+      url = "https://github.com/papis/papis/commit/44c6463f79cbc3a09adb541ae7df4e00a194b86b.patch?full_index=1";
+      hash = "sha256-3E18cyzkiZsNvgH/X8dZu+3tGGpbBsaQ3nIoDuIYFqw=";
+    })
+    # Commit 7518e53: chore: remove isbn dependency
+    (fetchpatch2 {
+      url = "https://github.com/papis/papis/commit/7518e53e5d485e3cec1e202af6cb4921b9976b5b.patch?full_index=1";
+      hash = "sha256-iBqlvHfH+6fyhi2C7lpwI1O59DKrKp7p45x29kzPRR0=";
+    })
+    # Commit 15cae59: test: skip tests if missing isbnlib
+    (fetchpatch2 {
+      url = "https://github.com/papis/papis/commit/15cae5986ae9dec75c7d103757adbd73c39feb89.patch?full_index=1";
+      hash = "sha256-kuVZdOd+H99TinM7yAs7NJrfw7rOPyxDlSaT0P2NeC4=";
+    })
+  ];
+
   meta = {
     description = "Powerful command-line document and bibliography manager";
     mainProgram = "papis";
