From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.valetudo-map-parser: 0.3.5 -> 0.3.6, enable tests
Date: Thu, 19 Nov 2026 18:04:15 +0000
Message-ID: <590540.patch.194c0fdeff85@nixpkgs.nixlore.dev>
In-Reply-To: <590540@nixpkgs.nixlore.dev>
References: <590540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590540/commits/194c0fdeff850163be354fe437ecd25d405ebd59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sca075/Python-package-valetudo-map-parser/compare/v0.3.5...v0.3.6

Changelog: https://github.com/sca075/Python-package-valetudo-map-parser/releases/tag/v0.3.6
---
 .../python-modules/valetudo-map-parser/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/valetudo-map-parser/default.nix b/pkgs/development/python-modules/valetudo-map-parser/default.nix
index 8bf90819db6a..d76ac96f74c7 100644
--- a/pkgs/development/python-modules/valetudo-map-parser/default.nix
+++ b/pkgs/development/python-modules/valetudo-map-parser/default.nix
@@ -6,19 +6,22 @@
   numpy,
   pillow,
   poetry-core,
+  psutil,
+  pytest-asyncio,
+  pytestCheckHook,
   scipy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "valetudo-map-parser";
-  version = "0.3.5";
+  version = "0.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sca075";
     repo = "Python-package-valetudo-map-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9u7LnACkj6LiIFQ+JktqCTbiB4yw7Y31NwuEJlZ1FNE=";
+    hash = "sha256-NZlWON+1H+sgYXQmzwj6q8P7O+04+GBah3BiNQk+ZD0=";
   };
 
   build-system = [ poetry-core ];
@@ -30,8 +33,11 @@ buildPythonPackage (finalAttrs: {
     scipy
   ];
 
-  # The upstream's test suite is not well maintained
-  doCheck = false;
+  nativeCheckInputs = [
+    psutil
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "valetudo_map_parser"
