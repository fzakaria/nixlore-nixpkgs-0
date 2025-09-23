From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hpccm: 23.11.0 -> 25.9.0
Date: Tue, 23 Sep 2025 13:15:32 +0000
Message-ID: <445540.patch.51bc4688ff70@nixpkgs.nixlore.dev>
In-Reply-To: <445540@nixpkgs.nixlore.dev>
References: <445540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445540/commits/51bc4688ff7073e08ce8768e10ca942ac1bcd523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/hpc-container-maker/compare/v23.11.0...v25.9.0

Changelog: https://github.com/NVIDIA/hpc-container-maker/blob/v25.9.0/CHANGELOG.md
---
 .../python-modules/hpccm/default.nix          | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
index 3e51d6e57573..2970e654c3f3 100644
--- a/pkgs/development/python-modules/hpccm/default.nix
+++ b/pkgs/development/python-modules/hpccm/default.nix
@@ -3,25 +3,23 @@
   archspec,
   buildPythonPackage,
   fetchFromGitHub,
+  packaging,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   six,
 }:
 
 buildPythonPackage rec {
   pname = "hpccm";
-  version = "23.11.0";
+  version = "25.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "hpc-container-maker";
     tag = "v${version}";
-    hash = "sha256-uB2+1Nc+SgPzB5hJI1L6yD8gn0hGOkIZF6rejq4rYg8=";
+    hash = "sha256-/R1GieioesZmVt2Dh5WmOZn8Vv4qgin2WsPI3jpZYtA=";
   };
 
   build-system = [ setuptools ];
@@ -29,6 +27,7 @@ buildPythonPackage rec {
   dependencies = [
     six
     archspec
+    packaging
   ];
 
   nativeCheckInputs = [
@@ -44,13 +43,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hpccm" ];
 
-  meta = with lib; {
+  meta = {
     description = "HPC Container Maker";
     homepage = "https://github.com/NVIDIA/hpc-container-maker";
-    changelog = "https://github.com/NVIDIA/hpc-container-maker/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ atila ];
+    changelog = "https://github.com/NVIDIA/hpc-container-maker/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ atila ];
     mainProgram = "hpccm";
-    platforms = platforms.x86;
+    platforms = lib.platforms.x86;
   };
 }
