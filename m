From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.elkm1-lib: migrate to finalAttrs
Date: Thu, 30 Apr 2026 19:59:08 +0000
Message-ID: <515151.patch.ed9e51292790@nixpkgs.nixlore.dev>
In-Reply-To: <515151@nixpkgs.nixlore.dev>
References: <515151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515151/commits/ed9e51292790c6e07319a1914f971e32fcac5bd3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elkm1-lib/default.nix           | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index fd04d6b65f68..dbc358e6ad3c 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "elkm1-lib";
   version = "2.2.14";
   pyproject = true;
@@ -16,15 +16,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "gwww";
     repo = "elkm1";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-lejeRHteVMO7qz8qMPCG5d8V/rj550FL+WuogM/Lcbw=";
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    pyserial-asyncio-fast
-  ];
+  dependencies = [ pyserial-asyncio-fast ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -34,10 +32,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "elkm1_lib" ];
 
   meta = {
-    description = "Python module for interacting with ElkM1 alarm/automation panel";
+    description = "Module for interacting with ElkM1 alarm/automation panel";
     homepage = "https://github.com/gwww/elkm1";
-    changelog = "https://github.com/gwww/elkm1/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/gwww/elkm1/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
