From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrad: 2.4-unstable-2025-12-02 -> 2.5.4
Date: Sat, 14 Feb 2026 22:47:15 +0000
Message-ID: <490527.patch.855fa05852aa@nixpkgs.nixlore.dev>
In-Reply-To: <490527@nixpkgs.nixlore.dev>
References: <490527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490527/commits/855fa05852aa57961f83e9aa0054c30a896854db
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyradius/pyrad/compare/56649fc522faeb4bc105ac6d0f95b080e97c89aa..2.5.4
---
 .../python-modules/pyrad/default.nix          | 41 +++++++++++++------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
index a17339abd7cd..19b7d5eb1832 100644
--- a/pkgs/development/python-modules/pyrad/default.nix
+++ b/pkgs/development/python-modules/pyrad/default.nix
@@ -3,36 +3,51 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  unittestCheckHook,
-  poetry-core,
+  setuptools,
+  netaddr,
+  pytestCheckHook,
+  sphinxHook,
+  sphinx-rtd-theme,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pyrad";
-  version = "2.4-unstable-2025-12-02";
+  version = "2.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyradius";
     repo = "pyrad";
-    rev = "56649fc522faeb4bc105ac6d0f95b080e97c89aa";
-    hash = "sha256-F+6ejSvIJDcLLb1o3m6r1es/PObB8H6eeSkAETJaftc=";
+    tag = finalAttrs.version;
+    hash = "sha256-94BjJRzCSJu/bVuYYKFlJkBcOVcQjmbDJ8QG+JwVpxY=";
   };
 
+  build-system = [ setuptools ];
+
+  dependencies = [ netaddr ];
+
+  # Upstream doesn't exclude docs, example, and pyrad.tests from package
+  # discovery, causing them to be installed into site-packages.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'repository =' 'Repository ='
+      --replace-fail 'exclude = ["tests*"]' 'exclude = ["docs*", "example*", "pyrad.tests*"]'
   '';
 
-  nativeBuildInputs = [ poetry-core ];
+  outputs = [
+    "out"
+    "doc"
+  ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeBuildInputs = [
+    sphinxHook
+    sphinx-rtd-theme
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pyrad" ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Python RADIUS Implementation";
@@ -40,4 +55,4 @@ buildPythonPackage {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ drawbu ];
   };
-}
+})
