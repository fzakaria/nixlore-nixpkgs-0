From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylookyloo: 1.41.0 -> 1.41.2
Date: Mon, 31 Aug 2026 21:53:00 +0000
Message-ID: <558584.patch.137e149bc5ba@nixpkgs.nixlore.dev>
In-Reply-To: <558584@nixpkgs.nixlore.dev>
References: <558584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558584/commits/137e149bc5bacfcbf2ca63612ba9cc43f8ef2679
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lookyloo/PyLookyloo/compare/v1.41.0...v1.41.2

Changelog: https://github.com/Lookyloo/PyLookyloo/releases/tag/v1.41.2
---
 pkgs/development/python-modules/pylookyloo/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
index 351a21596246..12cbff2877f3 100644
--- a/pkgs/development/python-modules/pylookyloo/default.nix
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -2,27 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
   lookyloo-models,
+  poetry-core,
   pydantic,
+  pyprojectVersionPatchHook,
   requests,
   urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pylookyloo";
-  version = "1.41.0";
+  version = "1.41.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PyLookyloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xkT6Ih/J64TkaARqIZV6lxnI0JN4TFHhflrYVIVo6oU=";
+    hash = "sha256-37vABO+LWuvzHB6DiE68R24kLfVxyRYkmWmRE5ByYLk=";
   };
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     lookyloo-models
     pydantic
