From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.rich-click: 1.9.8 -> 1.9.9
Date: Mon, 14 Sep 2026 21:48:17 +0000
Message-ID: <563349.patch.29facbb676db@nixpkgs.nixlore.dev>
In-Reply-To: <563349@nixpkgs.nixlore.dev>
References: <563349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563349/commits/29facbb676db8415c21a70d5dfbcf9e409d54c47
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ewels/rich-click/compare/v1.9.8...v1.9.9

Changelog: https://github.com/ewels/rich-click/blob/v1.9.9/CHANGELOG.md
---
 .../python-modules/rich-click/default.nix     | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rich-click/default.nix b/pkgs/development/python-modules/rich-click/default.nix
index 963fd89bd650..28454499bfe8 100644
--- a/pkgs/development/python-modules/rich-click/default.nix
+++ b/pkgs/development/python-modules/rich-click/default.nix
@@ -1,23 +1,31 @@
 {
   lib,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
-  rich,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  click,
+  rich,
   typing-extensions,
+
+  # tests
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "rich-click";
-  version = "1.9.8";
+  version = "1.9.9";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ewels";
     repo = "rich-click";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FjtwlWYFqI7vQ7JtpCtTIi90mbEkmHSKH8SROy9d+vU=";
+    hash = "sha256-vFwsaqgue5IKBnBeHMa4jXFPqT7kI/WT0NieaAgtUjM=";
   };
 
   build-system = [ setuptools ];
@@ -28,8 +36,10 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
-  # Module has no test
-  doCheck = false;
+  # No python tests
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
 
   pythonImportsCheck = [ "rich_click" ];
 
