From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astroquery: 0.4.10 -> 0.4.11
Date: Tue, 25 Nov 2025 23:19:02 +0000
Message-ID: <465084.patch.91afcb0bf774@nixpkgs.nixlore.dev>
In-Reply-To: <465084@nixpkgs.nixlore.dev>
References: <465084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465084/commits/91afcb0bf774f2bd014de3194dccf73b846987ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astropy/astroquery/compare/v0.4.10...v0.4.11

Changelog: https://github.com/astropy/astroquery/releases/tag/v0.4.11
---
 .../python-modules/astroquery/default.nix     | 28 ++++++-------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
index 7d7b6ee6240a..162984af6643 100644
--- a/pkgs/development/python-modules/astroquery/default.nix
+++ b/pkgs/development/python-modules/astroquery/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   astropy,
   boto3,
   requests,
@@ -15,33 +14,26 @@
   pytest-astropy,
   pytest-dependency,
   pytest-rerunfailures,
+  pytest-timeout,
   pytestCheckHook,
   pyvo,
   astropy-helpers,
   setuptools,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "astroquery";
-  version = "0.4.10";
+  version = "0.4.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "astroquery";
     tag = "v${version}";
-    hash = "sha256-5pNKV+XNfUQca7WoWboVphXffzyVIHCmfxwr4nBMaEk=";
+    hash = "sha256-BcdRBPnJfuW17p31xUhjBmP7Lv98CnmOTCO4aU0xpMM=";
   };
 
-  patches = [
-    # https://github.com/astropy/astroquery/pull/3311
-    (fetchpatch2 {
-      name = "setuptools-package-index.patch";
-      url = "https://github.com/astropy/astroquery/commit/9d43beb4b7bea424d73fff0b602ca90026155519.patch";
-      hash = "sha256-3QdOwP1rlWeScGxHT9ZVPmffE7S1XE0cbtnQ8T4bIYw=";
-    })
-  ];
-
   build-system = [
     astropy-helpers
     setuptools
@@ -71,23 +63,19 @@ buildPythonPackage rec {
     pytest-astropy
     pytest-dependency
     pytest-rerunfailures
+    pytest-timeout
+    writableTmpDirAsHomeHook
   ];
 
-  pytestFlags = [
-    # DeprecationWarning: 'cgi' is deprecated and slated for removal in Python 3.13
-    "-Wignore::DeprecationWarning"
-  ];
-
-  # Tests must be run in the build directory. The tests create files
-  # in $HOME/.astropy so we need to set HOME to $TMPDIR.
+  # Tests must be run in the build directory.
   preCheck = ''
-    export HOME=$TMPDIR
     cd build/lib
   '';
 
   pythonImportsCheck = [ "astroquery" ];
 
   meta = {
+    changelog = "https://github.com/astropy/astroquery/releases/tag/${src.tag}";
     description = "Functions and classes to access online data resources";
     homepage = "https://astroquery.readthedocs.io/";
     license = lib.licenses.bsd3;
