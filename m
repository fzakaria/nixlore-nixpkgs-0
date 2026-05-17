From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.scikit-build-core: 0.11.6 -> 0.12.2
Date: Sun, 17 May 2026 21:11:09 +0000
Message-ID: <521373.patch.3f544ddd49d6@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/3f544ddd49d65aadaea5fa53ee65bd1c1c129a6f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scikit-build/scikit-build-core/blob/v0.12.2/docs/about/changelog.md
---
 .../scikit-build-core/default.nix              | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index c0ee37ecae8e..61cd4585d23c 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -28,27 +28,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-build-core";
-  version = "0.11.6";
+  version = "0.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-build";
     repo = "scikit-build-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zBTDacTkeclz+/X0SUl1xkxLz4zsfeLOD4Ew0V1Y1iU=";
+    hash = "sha256-JE6z44u1FLfI+Gguhd2rVUvY8tyEoo/WviGJmPRT8kc=";
   };
 
   patches = [
-    # Backport an upstream commit to fix the tests on Darwin.
     (fetchpatch {
-      url = "https://github.com/scikit-build/scikit-build-core/commit/c30f52a3b2bd01dc05f23d3b89332c213006afe0.patch";
-      excludes = [ ".github/workflows/ci.yml" ];
-      hash = "sha256-5E9QfF5UcSNY1wzHzieEEHEPYzPjUTb66CKCodYb9vo=";
+      name = "setuptools-scm-10-compat.patch";
+      url = "https://github.com/scikit-build/scikit-build-core/commit/1b870c538bf7ca679fc4a6e0cbba301c98d9ac35.patch";
+      hash = "sha256-JUxBvKiAHpDlIIFkvU+CflTNA6m/auxW5wd5cVYpvcM=";
     })
   ];
 
-  postPatch = "";
-
   build-system = [
     hatch-vcs
     hatchling
@@ -84,6 +81,11 @@ buildPythonPackage (finalAttrs: {
     "network"
   ];
 
+  disabledTests = [
+    # wheel tags generated with wrong system name/version
+    "test_wheel_tag"
+  ];
+
   disabledTestPaths = [
     # store permissions issue in Nix:
     "tests/test_editable.py"
