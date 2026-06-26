From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.print-color: 0.4.6 -> 0.4.7
Date: Fri, 26 Jun 2026 13:25:37 +0000
Message-ID: <535659.patch.8d97abee44f8@nixpkgs.nixlore.dev>
In-Reply-To: <535659@nixpkgs.nixlore.dev>
References: <535659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535659/commits/8d97abee44f802a1b116239343aa087e824a9936
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xy3/print-color/compare/v0.4.7...v0.4.7

Changelog: https://github.com/xy3/print-color/releases/tag/v0.4.7
---
 .../python-modules/print-color/default.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/print-color/default.nix b/pkgs/development/python-modules/print-color/default.nix
index 2f5c76086d0f..245d0c369d54 100644
--- a/pkgs/development/python-modules/print-color/default.nix
+++ b/pkgs/development/python-modules/print-color/default.nix
@@ -2,23 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "print-color";
-  version = "0.4.6";
+  version = "0.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xy3";
     repo = "print-color";
-    tag = "v${version}";
-    hash = "sha256-PHPbzzWG7smEsoTFYFT2tgXfCxUYjevpB9rxG2bZVy4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bVmJiRFYThAwNz25DKvBl1k1mdqwQ5FB2vuaYvuf4kg=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -27,11 +27,11 @@ buildPythonPackage rec {
   meta = {
     description = "Module to print color messages in the terminal";
     homepage = "https://github.com/xy3/print-color";
-    changelog = "https://github.com/xy3/print-color/releases/tag/v${version}";
+    changelog = "https://github.com/xy3/print-color/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       asl20
       mit
     ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
