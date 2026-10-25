From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sasdata: fix build
Date: Sun, 25 Oct 2026 22:34:29 +0000
Message-ID: <579004.patch.44e5d1686772@nixpkgs.nixlore.dev>
In-Reply-To: <579004@nixpkgs.nixlore.dev>
References: <579004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579004/commits/44e5d168677216440e49d1e7a899ff814de7933d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sasdata/default.nix        | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sasdata/default.nix b/pkgs/development/python-modules/sasdata/default.nix
index d2e83b2c3289..fb3cb12d1f14 100644
--- a/pkgs/development/python-modules/sasdata/default.nix
+++ b/pkgs/development/python-modules/sasdata/default.nix
@@ -1,15 +1,16 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   hatch-requirements-txt,
   hatch-sphinx,
   hatch-vcs,
   h5py,
   lxml,
+  matplotlib,
   numpy,
-  columnize,
+  scipy,
   pytestCheckHook,
 }:
 
@@ -21,9 +22,11 @@ buildPythonPackage {
   inherit pname version;
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-WwSvM1XelSRj9VmXPMdVwkFAN0Yytz6N7/hVW9L1ATg=";
+  src = fetchFromGitHub {
+    owner = "SasView";
+    repo = "sasdata";
+    tag = "v${version}";
+    hash = "sha256-InPiX2+ypjgFjxN8CgUtHskL4SSRDb/8crLgexvQw8U=";
   };
 
   build-system = [
@@ -31,13 +34,16 @@ buildPythonPackage {
     hatch-requirements-txt
     hatch-sphinx
     hatch-vcs
+  ];
+
+  dependencies = [
     h5py
     lxml
+    matplotlib
     numpy
+    scipy
   ];
 
-  dependencies = [ columnize ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   # need network
