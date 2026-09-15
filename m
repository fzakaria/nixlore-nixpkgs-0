From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: 3.3.1 -> 3.3.2
Date: Tue, 15 Sep 2026 08:43:21 +0000
Message-ID: <563513.patch.a6ed59416053@nixpkgs.nixlore.dev>
In-Reply-To: <563513@nixpkgs.nixlore.dev>
References: <563513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563513/commits/a6ed59416053baa37458cced90f54892f927ffef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/rel-3.3.1...rel-3.3.2

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.3.2
---
 .../python-modules/pytensor/default.nix           | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 39ac15f88137..04ffd6befea6 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -28,12 +28,13 @@
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 
+  # passthru
   nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.3.1";
+  version = "3.3.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -44,25 +45,15 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-pUI9E76LeCzs1Y51YM0z6awTQIj/WumIqJIgrLYKYEQ=";
+    hash = "sha256-tUHBpMyArqM61X3LqNbQQioD1Fe38bQj9jqkHDojVwU=";
   };
 
-  # DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no longer in use as of
-  # SciPy 1.18.0 and will be removed in SciPy 1.20.0
-  postPatch = ''
-    substituteInPlace pytensor/link/numba/dispatch/linalg/decomposition/qr.py \
-      --replace-fail "lwork=lwork," ""
-  '';
-
   build-system = [
     setuptools
     cython
     versioneer
   ];
 
-  pythonRelaxDeps = [
-    "numba"
-  ];
   dependencies = [
     cons
     etuples
