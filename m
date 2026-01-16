From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.awkward: 2.8.11 -> 2.9.0
Date: Fri, 16 Jan 2026 14:04:06 +0000
Message-ID: <480703.patch.8296d97be0d0@nixpkgs.nixlore.dev>
In-Reply-To: <480703@nixpkgs.nixlore.dev>
References: <480703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480703/commits/8296d97be0d0e0971f7f6bf827aec81521cec0c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/awkward/compare/v2.8.11...v2.9.0

Changelog: https://github.com/scikit-hep/awkward/releases/tag/v2.9.0
---
 .../python-modules/awkward-cpp/default.nix         | 14 +++++++++-----
 .../development/python-modules/awkward/default.nix | 12 ++++++------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
index 2e5393c32117..0437f48df198 100644
--- a/pkgs/development/python-modules/awkward-cpp/default.nix
+++ b/pkgs/development/python-modules/awkward-cpp/default.nix
@@ -2,22 +2,26 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
   cmake,
   ninja,
   pybind11,
   scikit-build-core,
+
+  # dependencies
   numpy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "awkward-cpp";
-  version = "51";
+  version = "52";
   pyproject = true;
 
   src = fetchPypi {
     pname = "awkward_cpp";
-    inherit version;
-    hash = "sha256-jHTo+fslAXZtGw+fLrh3fjhEEdM1NKj6Zn1WWZIjoEs=";
+    inherit (finalAttrs) version;
+    hash = "sha256-7xQesgVE3yYblzyYbPrle+MpAiBhvoaBdQat1nZZcnU=";
   };
 
   build-system = [
@@ -39,4 +43,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 276d23220712..4287184b7408 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -22,16 +22,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "awkward";
-  version = "2.8.11";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "awkward";
-    tag = "v${version}";
-    hash = "sha256-76DeL/KIna8Hd9eukCzuRXKO+awkbpc4trCeKTSfGmA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ovbhCPTNxyfL7tkvBCiHF0kZt0l0oMSpdsE4E9S4JJY=";
   };
 
   build-system = [
@@ -68,8 +68,8 @@ buildPythonPackage rec {
   meta = {
     description = "Manipulate JSON-like data with NumPy-like idioms";
     homepage = "https://github.com/scikit-hep/awkward";
-    changelog = "https://github.com/scikit-hep/awkward/releases/tag/${src.tag}";
+    changelog = "https://github.com/scikit-hep/awkward/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
