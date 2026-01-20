From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plopp: disable failing test on python>=3.14
Date: Tue, 20 Jan 2026 23:18:52 +0000
Message-ID: <482111.patch.341801019f11@nixpkgs.nixlore.dev>
In-Reply-To: <482111@nixpkgs.nixlore.dev>
References: <482111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482111/commits/341801019f1193ee088e074c4a9da98e85955852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plopp/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index 95eabf349b2e..0971ed49002a 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -33,7 +34,7 @@
   fetchurl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "plopp";
   version = "25.11.0";
   pyproject = true;
@@ -41,7 +42,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "plopp";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-3vmHRPjv7iUd6ky7XzfdChpAI++ELh6vwmtELK7dwaE=";
   };
 
@@ -73,6 +74,11 @@ buildPythonPackage rec {
     xarray
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # RuntimeError: There is no current event loop in thread 'MainThread'
+    "test_move_cut"
+  ];
+
   env = {
     # See: https://github.com/scipp/plopp/blob/25.05.0/src/plopp/data/examples.py
     PLOPP_DATA_DIR =
@@ -114,4 +120,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
