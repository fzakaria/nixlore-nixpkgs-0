From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papis: 0.15.0 -> 0.16.0
Date: Tue, 18 Aug 2026 11:42:34 +0000
Message-ID: <553891.patch.7e0adccf6176@nixpkgs.nixlore.dev>
In-Reply-To: <553891@nixpkgs.nixlore.dev>
References: <553891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553891/commits/7e0adccf6176c47b34e3d9c719c19eb678fa6f78
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump `papis` version to `0.16`

Remove patches that were targeting previous release, and already
included in the new one.
---
 .../python-modules/papis/default.nix          | 28 +++----------------
 1 file changed, 4 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 4eb60b37b24d..3d41accd86ff 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
 
   # build-system
   hatchling,
@@ -16,11 +15,11 @@
   dominate,
   filetype,
   habanero,
+  lark,
   lxml,
   platformdirs,
   prompt-toolkit,
   pygments,
-  pyparsing,
   python-doi,
   python-slugify,
   pyyaml,
@@ -48,14 +47,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "papis";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "papis";
     repo = "papis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G+ryUMBUEbGxUG+u2YwZbT04IAzOmajtIPXP12MaXsY=";
+    hash = "sha256-ZDGcuOCmddPaX6CldPf7YGHyIZfrG62ZQ6NXzFPDVAM=";
   };
 
   build-system = [ hatchling ];
@@ -69,11 +68,11 @@ buildPythonPackage (finalAttrs: {
     dominate
     filetype
     habanero
+    lark
     lxml
     platformdirs
     prompt-toolkit
     pygments
-    pyparsing
     python-doi
     python-slugify
     pyyaml
@@ -122,25 +121,6 @@ buildPythonPackage (finalAttrs: {
     "test_csl_style_download"
   ];
 
-  # Until a release >0.15.0 (that would already contain these commits)
-  patches = [
-    # Commit 44c6463: chore: move isbnlib to optional dependencies
-    (fetchpatch2 {
-      url = "https://github.com/papis/papis/commit/44c6463f79cbc3a09adb541ae7df4e00a194b86b.patch?full_index=1";
-      hash = "sha256-3E18cyzkiZsNvgH/X8dZu+3tGGpbBsaQ3nIoDuIYFqw=";
-    })
-    # Commit 7518e53: chore: remove isbn dependency
-    (fetchpatch2 {
-      url = "https://github.com/papis/papis/commit/7518e53e5d485e3cec1e202af6cb4921b9976b5b.patch?full_index=1";
-      hash = "sha256-iBqlvHfH+6fyhi2C7lpwI1O59DKrKp7p45x29kzPRR0=";
-    })
-    # Commit 15cae59: test: skip tests if missing isbnlib
-    (fetchpatch2 {
-      url = "https://github.com/papis/papis/commit/15cae5986ae9dec75c7d103757adbd73c39feb89.patch?full_index=1";
-      hash = "sha256-kuVZdOd+H99TinM7yAs7NJrfw7rOPyxDlSaT0P2NeC4=";
-    })
-  ];
-
   meta = {
     description = "Powerful command-line document and bibliography manager";
     mainProgram = "papis";
