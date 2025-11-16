From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nose2: modernize
Date: Sun, 16 Nov 2025 20:33:04 +0000
Message-ID: <462366.patch.2855dc760460@nixpkgs.nixlore.dev>
In-Reply-To: <462366@nixpkgs.nixlore.dev>
References: <462366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462366/commits/2855dc7604600db082c72ac01736b2a9ca9c8185
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nose2/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nose2/default.nix b/pkgs/development/python-modules/nose2/default.nix
index 68e3032cd3e6..3ca80388a236 100644
--- a/pkgs/development/python-modules/nose2/default.nix
+++ b/pkgs/development/python-modules/nose2/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 
   # build-system
   setuptools,
@@ -19,17 +18,15 @@ buildPythonPackage rec {
   version = "0.15.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-NncPUZ31vs08v+C+5Ku/v5ufa0604DNh0oK378/E8N8=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   optional-dependencies = {
-    coverage = [ coverage ];
+    coverage_plugin = [ coverage ];
   };
 
   pythonImportsCheck = [ "nose2" ];
@@ -38,15 +35,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     unittestCheckHook
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
+  ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/nose-devs/nose2/blob/${version}/docs/changelog.rst";
     description = "Test runner for Python";
     mainProgram = "nose2";
     homepage = "https://github.com/nose-devs/nose2";
-    license = licenses.bsd0;
+    license = lib.licenses.bsd0;
     maintainers = [ ];
   };
 }
