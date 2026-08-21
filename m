From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.tt-flash: relax pyluwen
Date: Fri, 21 Aug 2026 07:18:36 +0000
Message-ID: <554963.patch.c7c777c24e2d@nixpkgs.nixlore.dev>
In-Reply-To: <554963@nixpkgs.nixlore.dev>
References: <554963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554963/commits/c7c777c24e2d6735e5319e7ff66a1e136f6423d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tt-flash/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tt-flash/default.nix b/pkgs/development/python-modules/tt-flash/default.nix
index e0b496081b13..3b44f1e2d50f 100644
--- a/pkgs/development/python-modules/tt-flash/default.nix
+++ b/pkgs/development/python-modules/tt-flash/default.nix
@@ -15,10 +15,12 @@
   # tests
   pytestCheckHook,
 }:
+
 buildPythonPackage (finalAttrs: {
   pname = "tt-flash";
   version = "3.10.0";
   pyproject = true;
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,14 +30,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-wE8qDgoXiYeUbrcGY46JnPVT4neNGu3U5DTXlMuewjc=";
   };
 
-  build-system = [
-    setuptools
-  ];
-
   pythonRelaxDeps = [
     "pyyaml"
     "tabulate"
+    "pyluwen"
   ];
+
+  build-system = [ setuptools ];
+
   dependencies = [
     tabulate
     pyyaml
@@ -45,9 +47,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "tt_flash" ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Tenstorrent Firmware Update Utility";
