From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosolaredge: 0.2.0 -> 1.0.2
Date: Tue, 17 Feb 2026 06:14:28 +0000
Message-ID: <491298.patch.bfc4d67a0c70@nixpkgs.nixlore.dev>
In-Reply-To: <491298@nixpkgs.nixlore.dev>
References: <491298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491298/commits/bfc4d67a0c70443c2760de7f535979fdede257af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/aiosolaredge/compare/v0.2.0...v1.0.2

Changelog: https://github.com/bdraco/aiosolaredge/blob/v1.0.2/CHANGELOG.md
---
 .../python-modules/aiosolaredge/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiosolaredge/default.nix b/pkgs/development/python-modules/aiosolaredge/default.nix
index 5fd9bc08a973..661a21d74495 100644
--- a/pkgs/development/python-modules/aiosolaredge/default.nix
+++ b/pkgs/development/python-modules/aiosolaredge/default.nix
@@ -5,26 +5,24 @@
   poetry-core,
   aiohttp,
   yarl,
+  aioresponses,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aiosolaredge";
-  version = "0.2.0";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "aiosolaredge";
     tag = "v${version}";
-    hash = "sha256-1C74U5HWDTJum1XES21t1uIJwm0YW3l041mwvqY/dA4=";
+    hash = "sha256-1RdkYcdhhU+MaP91iJ1tSrL0OlUi6Il1XBXnmRYhC7g=";
   };
 
-  postPatch = ''
-    sed -i "/^addopts/d" pyproject.toml
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -35,12 +33,14 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aiosolaredge" ];
 
   nativeCheckInputs = [
+    aioresponses
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
   ];
 
   meta = {
-    changelog = "https://github.com/bdraco/aiosolaredge/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/bdraco/aiosolaredge/blob/${src.tag}/CHANGELOG.md";
     description = "Asyncio SolarEdge API client";
     homepage = "https://github.com/bdraco/aiosolaredge";
     license = lib.licenses.mit;
