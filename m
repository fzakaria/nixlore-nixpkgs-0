From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pyotb:_2.1.0_=E2=86=92_2.2.1?=
Date: Sat, 20 Jun 2026 22:42:26 +0000
Message-ID: <533755.patch.91ed899eec4d@nixpkgs.nixlore.dev>
In-Reply-To: <533755@nixpkgs.nixlore.dev>
References: <533755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533755/commits/91ed899eec4dd28d8138cad60667662883f0e623
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyotb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
index 0728317d4338..796b70728435 100644
--- a/pkgs/development/python-modules/pyotb/default.nix
+++ b/pkgs/development/python-modules/pyotb/default.nix
@@ -37,14 +37,14 @@ let
 in
 buildPythonPackage rec {
   pname = "pyotb";
-  version = "2.1.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "orfeotoolbox";
     repo = "pyotb";
     tag = version;
-    hash = "sha256-KomIMVx4jfsTSbGtoml9ON/82sHanOkp/mp1TiUaa2E=";
+    hash = "sha256-TDBhMCdO3kGjbysYZN9un7Y8YY+dGlHw5Vj/ZJVPXdk=";
   };
 
   postPatch = ''
@@ -72,6 +72,8 @@ buildPythonPackage rec {
 
   dependencies = [ otbWithPy ];
 
+  pythonRelaxDeps = [ "numpy" ];
+
   pythonImportsCheck = [ "pyotb" ];
 
   nativeCheckInputs = [
