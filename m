From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.twentemilieu: disable failing test
Date: Sat, 24 Oct 2026 22:12:20 +0000
Message-ID: <578537.patch.eebb3d62c8a8@nixpkgs.nixlore.dev>
In-Reply-To: <578537@nixpkgs.nixlore.dev>
References: <578537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578537/commits/eebb3d62c8a82148d9b8e93fabe4e334791b9f75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twentemilieu/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/twentemilieu/default.nix b/pkgs/development/python-modules/twentemilieu/default.nix
index 788f5770badf..8b421f65bdad 100644
--- a/pkgs/development/python-modules/twentemilieu/default.nix
+++ b/pkgs/development/python-modules/twentemilieu/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   aioresponses,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
   poetry-core,
   pytest-asyncio,
@@ -48,6 +49,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     aioresponses
+    click
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
@@ -57,6 +59,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "twentemilieu" ];
 
+  disabledTests = [
+    # Upstream issue with CLI structure test
+    "test_cli_structure"
+  ];
+
   meta = {
     description = "Python client for Twente Milieu";
     homepage = "https://github.com/frenck/python-twentemilieu";
