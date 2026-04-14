From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.xarray: 2026.02.0 -> 2026.04.0
Date: Tue, 14 Apr 2026 09:04:59 +0000
Message-ID: <509866.patch.afaaf934d2fa@nixpkgs.nixlore.dev>
In-Reply-To: <509866@nixpkgs.nixlore.dev>
References: <509866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509866/commits/afaaf934d2fab2f30ceca950b23d6d2ac1bbc4b7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydata/xarray/compare/v2026.02.0...v2026.04.0

Changelog: https://github.com/pydata/xarray/blob/v2026.04.0/doc/whats-new.rst
---
 pkgs/development/python-modules/xarray/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 823d1bcada2e..84b5816a76cc 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "xarray";
-  version = "2026.02.0";
+  version = "2026.04.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydata";
     repo = "xarray";
     tag = "v${version}";
-    hash = "sha256-g1cKI0Et3RToWOxn+bELtT5jAaB8e1N+k9doCU+OgfY=";
+    hash = "sha256-BsgL+Xo9fTMLLdz5AfScnKGuBa76cE85LuUzB4ZNLiY=";
   };
 
   postPatch = ''
@@ -99,12 +99,6 @@ buildPythonPackage rec {
     scipy
   ];
 
-  disabledTestPaths = [
-    # https://github.com/pydata/xarray/issues/11183
-    "xarray/tests/test_dataarray.py::TestDataArray::test_curvefit_helpers" # Failed: DID NOT RAISE <class 'ValueError'>
-    "xarray/tests/test_variable.py::TestIndexVariable::test_concat_periods" # ValueError: Could not convert <xarray.IndexVariable 't' (t: 5)> Size: 40B
-  ];
-
   pythonImportsCheck = [ "xarray" ];
 
   meta = {
