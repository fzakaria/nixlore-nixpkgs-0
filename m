From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ttls: 1.9.0 -> 1.10.0
Date: Thu, 18 Dec 2025 11:25:24 +0000
Message-ID: <471983.patch.d764d5d4ba0d@nixpkgs.nixlore.dev>
In-Reply-To: <471983@nixpkgs.nixlore.dev>
References: <471983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471983/commits/d764d5d4ba0def511db0a3b182d61a7258d18db3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jschlyter/ttls/blob/v1.10.0/CHANGES.md
---
 .../python-modules/ttls/default.nix           | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/ttls/default.nix b/pkgs/development/python-modules/ttls/default.nix
index 4f6faef5574a..7a1cc3be459f 100644
--- a/pkgs/development/python-modules/ttls/default.nix
+++ b/pkgs/development/python-modules/ttls/default.nix
@@ -3,30 +3,29 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  pythonOlder,
+  hatchling,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage rec {
   pname = "ttls";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "jschlyter";
     repo = "ttls";
     tag = "v${version}";
-    hash = "sha256-itGXZbQZ+HYpiwySLeGN3mPy3fgsxx0A9byOxIVpRBc=";
+    hash = "sha256-ETqjL7pl/FekzMusBtq8jMr72/j7Dy/zadcObSNaKqU=";
   };
 
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    aiohttp
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
   ];
 
+  dependencies = [ aiohttp ];
+
   # Module has no tests
   doCheck = false;
 
@@ -34,10 +33,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to interact with Twinkly LEDs";
-    mainProgram = "ttls";
     homepage = "https://github.com/jschlyter/ttls";
-    changelog = "https://github.com/jschlyter/ttls/blob/v${version}/CHANGES.md";
+    changelog = "https://github.com/jschlyter/ttls/blob/${src.tag}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ttls";
   };
 }
