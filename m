From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-mockito: 0.0.4 -> 0.0.5
Date: Tue, 18 Nov 2025 19:18:42 +0000
Message-ID: <462975.patch.488cb9857084@nixpkgs.nixlore.dev>
In-Reply-To: <462975@nixpkgs.nixlore.dev>
References: <462975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462975/commits/488cb9857084a415db0beaa1d95d72d5c91b4b61
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kaste/pytest-mockito/compare/0.0.4...0.0.5
---
 .../python-modules/pytest-mockito/default.nix  | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mockito/default.nix b/pkgs/development/python-modules/pytest-mockito/default.nix
index 06b9a9355367..78137669be4b 100644
--- a/pkgs/development/python-modules/pytest-mockito/default.nix
+++ b/pkgs/development/python-modules/pytest-mockito/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   pytest,
   mockito,
   pytestCheckHook,
@@ -9,20 +11,26 @@
 
 buildPythonPackage rec {
   pname = "pytest-mockito";
-  version = "0.0.4";
-
-  format = "setuptools";
+  version = "0.0.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kaste";
     repo = "pytest-mockito";
     rev = version;
-    hash = "sha256-vY/i1YV1lo4mZvnxsXBOyaq31YTiF0BY6PTVwdVX10I=";
+    hash = "sha256-GX3esFlMtKRCTjvTPS4jrnK/mV9eIENvDXRo5sOqBGc=";
   };
 
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [ mockito ];
+  dependencies = [ mockito ];
+
+  pythonImportsCheck = [ "pytest_mockito" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
