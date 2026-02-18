From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.nicegui-highcharts: 3.1.0 -> 3.2.0
Date: Wed, 18 Feb 2026 09:39:12 +0000
Message-ID: <491698.patch.c7c3c28ab2b4@nixpkgs.nixlore.dev>
In-Reply-To: <491698@nixpkgs.nixlore.dev>
References: <491698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491698/commits/c7c3c28ab2b487c0b2db31691ab008f81c12ef47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zauberzeug/nicegui-highcharts/releases/tag/v3.2.0
---
 .../nicegui-highcharts/default.nix            | 36 ++++++-------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui-highcharts/default.nix b/pkgs/development/python-modules/nicegui-highcharts/default.nix
index 592a43d467c9..bd78ac6d19b5 100644
--- a/pkgs/development/python-modules/nicegui-highcharts/default.nix
+++ b/pkgs/development/python-modules/nicegui-highcharts/default.nix
@@ -1,43 +1,27 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-  setuptools,
-
-  # dependencies
   docutils,
+  fetchFromGitHub,
   nicegui,
+  hatchling,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nicegui-highcharts";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui-highcharts";
-    tag = "v${version}";
-    hash = "sha256-xfZtEAwHIbSI55V9GR9E1c2bbC+RQFiBW9zZ1f3e+vk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ihPWk/FnOAJzO3kWM4dV0ZbbDgBfGb4o+6zkVEb6wrA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=30.3.0,<50" "setuptools"
-  '';
+  pythonRelaxDeps = [ "docutils" ];
 
-  pythonRelaxDeps = [
-    "docutils"
-    "nicegui"
-  ];
-
-  build-system = [
-    poetry-core
-    setuptools
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
     docutils
@@ -52,8 +36,8 @@ buildPythonPackage rec {
   meta = {
     description = "NiceGUI with support for Highcharts";
     homepage = "https://github.com/zauberzeug/nicegui-highcharts";
-    changelog = "https://github.com/zauberzeug/nicegui-highcharts/releases/tag/v${version}";
+    changelog = "https://github.com/zauberzeug/nicegui-highcharts/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
