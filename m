From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gluonts: 0.16.2 -> 0.17.0
Date: Sat, 31 Oct 2026 01:43:03 +0000
Message-ID: <581221.patch.fcd6250fcc0a@nixpkgs.nixlore.dev>
In-Reply-To: <581221@nixpkgs.nixlore.dev>
References: <581221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581221/commits/fcd6250fcc0affed4e2f531c84d6e8ac696a0023
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/561896 to address CVE-2026-100308 (https://github.com/NixOS/nixpkgs/issues/568633).
Removed the Pandas 3 compatibility patch from the backport since 26.05 has Pandas 2.x.

Diff: https://github.com/awslabs/gluonts/compare/v0.16.2...v0.17.0

Changelog: https://github.com/awslabs/gluonts/releases/tag/v0.17.0
(cherry picked from commit 90cdc4ad06fefc622be0b13fd31e2fbf771b17a9)
---
 .../python-modules/gluonts/default.nix        | 36 +++++++------------
 1 file changed, 13 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
index 66ddba75f804..55d8cd176cee 100644
--- a/pkgs/development/python-modules/gluonts/default.nix
+++ b/pkgs/development/python-modules/gluonts/default.nix
@@ -3,11 +3,10 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pythonAtLeast,
 
   # build-system
-  setuptools,
+  hatchling,
 
   # dependencies
   numpy,
@@ -15,6 +14,7 @@
   pydantic,
   tqdm,
   toolz,
+  typing-extensions,
 
   # optional dependencies (torch)
   torch,
@@ -33,39 +33,34 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gluonts";
-  version = "0.16.2";
+  version = "0.17.0";
   pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "gluonts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h0+RYgGMz0gPchiKGIu0/NGcWBky5AWNTJKzoupn/iQ=";
+    hash = "sha256-9X+cTwaoCsAgrjaZtWjDYDjYZO6MNPuBt0oGQUH8/nc=";
   };
 
-  # pydantic.v1.errors.ConfigError: unable to infer type for attribute "target"
-  disabled = pythonAtLeast "3.14";
-
-  patches = [
-    # Fixes _pickle.UnpicklingError: Weights only load failed.
-    # https://github.com/awslabs/gluonts/pull/3269
-    (fetchpatch {
-      name = "fix-torch-load_from_checkpoint";
-      url = "https://github.com/awslabs/gluonts/pull/3269/commits/6420e75cfbeabcd94e2ff09dfed3b2eeb4881710.patch";
-      hash = "sha256-UeLjgKra+Y3uPoTBle+YCxD0a1ahu6d5anrMHn4HH2I=";
-    })
-  ];
-
   build-system = [
-    setuptools
+    hatchling
   ];
 
+  pythonRelaxDeps = [
+    "pandas"
+    "toolz"
+  ];
   dependencies = [
     numpy
     pandas
     pydantic
     tqdm
     toolz
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -76,11 +71,6 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  pythonRelaxDeps = [
-    "numpy"
-    "toolz"
-  ];
-
   pythonImportsCheck = [
     "gluonts"
     "gluonts.core"
