From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.iometer: 1.0.2 -> 1.0.3
Date: Tue, 17 Nov 2026 16:40:23 +0000
Message-ID: <589577.patch.442a49c0ffb7@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/442a49c0ffb7b3fd397c654fb590c06f148928d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/energy-smart-control/iometer.py/releases/tag/v1.0.3
---
 pkgs/development/python-modules/iometer/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/iometer/default.nix b/pkgs/development/python-modules/iometer/default.nix
index 25cf8f9c137f..7a052b52c6b5 100644
--- a/pkgs/development/python-modules/iometer/default.nix
+++ b/pkgs/development/python-modules/iometer/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   lib,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   yarl,
@@ -13,16 +14,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iometer";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iometer-gmbh";
+    owner = "energy-smart-control";
     repo = "iometer.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-50tq+z1+8CX58Yj6GztYXStHMG+IncOHDgwK8WhxVcQ=";
+    hash = "sha256-qXzj0aZrbca2q/KE+yS6aQ9N6tT5u6Siq/hvSCeYoAY=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -44,9 +47,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/iometer-gmbh/iometer.py/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/energy-smart-control/iometer.py/releases/tag/${finalAttrs.src.tag}";
     description = "Python client for interacting with IOmeter devices over HTTP";
-    homepage = "https://github.com/iometer-gmbh/iometer.py";
+    homepage = "https://github.com/energy-smart-control/iometer.py";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
