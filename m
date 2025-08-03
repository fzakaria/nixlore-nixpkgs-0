From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.findpython: 0.6.3 -> 0.7.0
Date: Sun, 03 Aug 2025 20:49:03 +0000
Message-ID: <430749.patch.5bd95ba66258@nixpkgs.nixlore.dev>
In-Reply-To: <430749@nixpkgs.nixlore.dev>
References: <430749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430749/commits/5bd95ba6625805d711312730f7b789d6e26063cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/frostming/findpython/releases/tag/0.7.0
---
 .../python-modules/findpython/default.nix          | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/findpython/default.nix b/pkgs/development/python-modules/findpython/default.nix
index b755709b553a..3e768e82c861 100644
--- a/pkgs/development/python-modules/findpython/default.nix
+++ b/pkgs/development/python-modules/findpython/default.nix
@@ -9,6 +9,7 @@
 
   # runtime
   packaging,
+  platformdirs,
 
   # tests
   pytestCheckHook,
@@ -16,22 +17,25 @@
 
 let
   pname = "findpython";
-  version = "0.6.3";
+  version = "0.7.0";
 in
 buildPythonPackage {
   inherit pname version;
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WGPqVVVtiq3Gk0gaFKxPNiSVJxnvwcVZGrsLSp6WXJQ=";
+    hash = "sha256-izFkfHY1J3mjwaCAZpm2jmp73AtcLd2a8qB6DUDGc9w=";
   };
 
-  nativeBuildInputs = [ pdm-backend ];
+  build-system = [ pdm-backend ];
 
-  propagatedBuildInputs = [ packaging ];
+  dependencies = [
+    packaging
+    platformdirs
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
