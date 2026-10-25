From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-slugify: 8.0.4 -> 9.1.3
Date: Sun, 25 Oct 2026 10:34:35 +0000
Message-ID: <578741.patch.148c8237a9bb@nixpkgs.nixlore.dev>
In-Reply-To: <578741@nixpkgs.nixlore.dev>
References: <578741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578741/commits/148c8237a9bbddf23d670415d1a5fd3ca935a856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/un33k/python-slugify/blob/v9.1.3/CHANGELOG.md
---
 .../python-modules/python-slugify/default.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-slugify/default.nix b/pkgs/development/python-modules/python-slugify/default.nix
index ebc6ccf96c6b..f926375edff1 100644
--- a/pkgs/development/python-modules/python-slugify/default.nix
+++ b/pkgs/development/python-modules/python-slugify/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  anyascii,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -8,38 +9,37 @@
   unidecode,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-slugify";
-  version = "8.0.4";
+  version = "9.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "python-slugify";
-    tag = "v${version}";
-    hash = "sha256-zReUMIkItnDot3XyYCoPUNHrrAllbClWFYcxdTy3A30=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bCOsExVFv+R4T6HQcJK3biyIHOXf5Ax8ZA9jQfno8v4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ text-unidecode ];
+  dependencies = [ text-unidecode ];
 
   optional-dependencies = {
+    anyascii = [ anyascii ];
     unidecode = [ unidecode ];
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  enabledTestPaths = [ "test.py" ];
-
   pythonImportsCheck = [ "slugify" ];
 
   meta = {
     description = "Python Slugify application that handles Unicode";
-    mainProgram = "slugify";
     homepage = "https://github.com/un33k/python-slugify";
-    changelog = "https://github.com/un33k/python-slugify/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/un33k/python-slugify/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
+    mainProgram = "slugify";
   };
-}
+})
