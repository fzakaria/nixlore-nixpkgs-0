From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.esphome-glyphsets: 0.2.0 -> 0.2.1
Date: Sat, 07 Nov 2026 09:17:47 +0000
Message-ID: <584343.patch.253cff3cfcc0@nixpkgs.nixlore.dev>
In-Reply-To: <584343@nixpkgs.nixlore.dev>
References: <584343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584343/commits/253cff3cfcc0ff55162e48fb788303a14dd022ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../esphome-glyphsets/default.nix             | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/esphome-glyphsets/default.nix b/pkgs/development/python-modules/esphome-glyphsets/default.nix
index 191e9762cb90..7995c49ef921 100644
--- a/pkgs/development/python-modules/esphome-glyphsets/default.nix
+++ b/pkgs/development/python-modules/esphome-glyphsets/default.nix
@@ -2,24 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-cov-stub,
+  pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "esphome-glyphsets";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome-libs";
     repo = "esphome-glyphsets";
-    tag = "v${version}";
-    hash = "sha256-nM8omtLIWwIY6AGVqVR2/4twmMlOj21+9cSuyXzAAXY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cjyw08VONBAwSa7yrSHuno2sMcuheOni6mrgfX39f5A=";
     fetchSubmodules = true;
   };
 
   build-system = [ setuptools ];
 
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "esphome_glyphsets"
   ];
@@ -27,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Lightweight version of glyphsets for ESPHome";
     homepage = "https://github.com/esphome-libs/esphome-glyphsets";
-    changelog = "https://github.com/esphome-libs/esphome-glyphsets/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/esphome-libs/esphome-glyphsets/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
