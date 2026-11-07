From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.geodatasets: 2026.10.0 -> 2026.11.0
Date: Sat, 07 Nov 2026 21:26:52 +0000
Message-ID: <584702.patch.8baca62aaeeb@nixpkgs.nixlore.dev>
In-Reply-To: <584702@nixpkgs.nixlore.dev>
References: <584702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584702/commits/8baca62aaeeb1af7539bc9dd88aa040513b4ae71
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geopandas/geodatasets/compare/2026.10.0...2026.11.0
---
 .../python-modules/geodatasets/default.nix    | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index d489f4508439..6713105ce53e 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -2,24 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
 
-  geopandas,
+  # build-system
+  setuptools-scm,
+
+  # dependencies
   pooch,
+
+  # tests
+  geopandas,
   pyogrio,
-  setuptools-scm,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "geodatasets";
-  version = "2026.10.0";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geodatasets";
-    tag = version;
-    hash = "sha256-Kh1Cvjlfq+GAPhYPjQCNt8mHJFeSrdUfg74NoSQm618=";
+    tag = finalAttrs.version;
+    hash = "sha256-TbDuFAJxaze/ehU3iuIPCRzlZsm6XwHokpawNtKU6EQ=";
   };
 
   build-system = [ setuptools-scm ];
@@ -30,12 +36,9 @@ buildPythonPackage rec {
     geopandas
     pyogrio
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTestMarks = [
     # disable tests which require network access
     "request"
@@ -49,4 +52,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     teams = [ lib.teams.geospatial ];
   };
-}
+})
