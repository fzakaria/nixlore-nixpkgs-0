From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyaussiebb: 0.1.5 -> 0.1.6
Date: Fri, 15 Aug 2025 23:26:04 +0000
Message-ID: <434102.patch.ecd88597fd55@nixpkgs.nixlore.dev>
In-Reply-To: <434102@nixpkgs.nixlore.dev>
References: <434102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434102/commits/ecd88597fd55f11df63c02f762028fb326d95107
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yaleman/aussiebb/compare/refs/tags/v0.1.5...refs/tags/v0.1.6

Changelog: https://github.com/yaleman/pyaussiebb/blob/v0.1.6/CHANGELOG.md
---
 .../python-modules/pyaussiebb/default.nix     | 26 ++++++-------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pyaussiebb/default.nix b/pkgs/development/python-modules/pyaussiebb/default.nix
index 78875a02e780..43cd58701663 100644
--- a/pkgs/development/python-modules/pyaussiebb/default.nix
+++ b/pkgs/development/python-modules/pyaussiebb/default.nix
@@ -3,38 +3,28 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  loguru,
+  pdm-backend,
   pydantic,
-  poetry-core,
-  pythonOlder,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "pyaussiebb";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "yaleman";
     repo = "aussiebb";
     tag = "v${version}";
-    hash = "sha256-ejaHweoRNrJJq6XGeTrENco8SPwwu6rSpGzksu0CsCY=";
+    hash = "sha256-GD04Bq+uJs2JuTjtnGh6QKD4uFXwmGcOMB1Hu9yBlkI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'requests = "^2.27.1"' 'requests = "*"'
-  '';
-
-  build-system = [ poetry-core ];
+  build-system = [ pdm-backend ];
 
   dependencies = [
     aiohttp
     requests
-    loguru
     pydantic
   ];
 
@@ -43,11 +33,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aussiebb" ];
 
-  meta = with lib; {
+  meta = {
     description = "Module for interacting with the Aussie Broadband APIs";
     homepage = "https://github.com/yaleman/aussiebb";
-    changelog = "https://github.com/yaleman/pyaussiebb/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    changelog = "https://github.com/yaleman/pyaussiebb/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
