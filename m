From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/40] python3Packages.pyghmi: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:09 +0000
Message-ID: <549305.patch.740d967d90a2@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/740d967d90a2198265b5908a3685517ee1627b18
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyghmi/default.nix         | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
index 92b5d440fd3e..0ab7066e2f74 100644
--- a/pkgs/development/python-modules/pyghmi/default.nix
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -8,7 +8,7 @@
   pbr,
   coverage,
   oslotest,
-  stestr,
+  stestrCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -26,24 +26,18 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  nativeCheckInputs = [
-    coverage
-    oslotest
-    stestr
-  ];
-
   dependencies = [
     cryptography
     python-dateutil
   ];
 
-  pythonImportsCheck = [ "pyghmi" ];
+  nativeCheckInputs = [
+    coverage
+    oslotest
+    stestrCheckHook
+  ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
+  pythonImportsCheck = [ "pyghmi" ];
 
   meta = {
     description = "Pure Python (mostly IPMI) server management library";
