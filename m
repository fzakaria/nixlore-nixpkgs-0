From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.pyannote-core: 5.0.1 -> 6.0.1
Date: Sun, 02 Nov 2025 15:28:51 +0000
Message-ID: <457825.patch.fd4a14663e78@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/fd4a14663e788c66b5a2e09577a47cbe2aa6ac5c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyannote/pyannote-core/compare/5.0.1...6.0.1

Changelog: https://github.com/pyannote/pyannote-core/releases/tag/6.0.1
---
 .../python-modules/pyannote-core/default.nix  | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-core/default.nix b/pkgs/development/python-modules/pyannote-core/default.nix
index 8dd3885a3742..6081244212fb 100644
--- a/pkgs/development/python-modules/pyannote-core/default.nix
+++ b/pkgs/development/python-modules/pyannote-core/default.nix
@@ -2,57 +2,53 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
   numpy,
   pandas,
-  pytestCheckHook,
-  scipy,
-  setuptools,
   sortedcontainers,
-  typing-extensions,
-  versioneer,
+
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyannote-core";
-  version = "5.0.1";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-core";
     tag = version;
-    hash = "sha256-28LVgI5bDFv71co/JsSrPrAcdugXiMRe6T1Jp0CO0XY=";
+    hash = "sha256-r5NkOAzrQGcb6LPi4/DA0uT9R0ELiYuwQkbT1l6R8Mw=";
   };
 
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
   build-system = [
-    setuptools
-    versioneer
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
-    sortedcontainers
     numpy
-    scipy
-    typing-extensions
+    pandas
+    sortedcontainers
   ];
 
   nativeCheckInputs = [
-    pandas
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "pyannote.core" ];
 
-  meta = with lib; {
+  meta = {
     description = "Advanced data structures for handling temporal segments with attached labels";
     homepage = "https://github.com/pyannote/pyannote-core";
     changelog = "https://github.com/pyannote/pyannote-core/releases/tag/${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
