From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyvizio: 0.1.61 -> 0.1.63
Date: Wed, 14 Jan 2026 15:47:26 +0000
Message-ID: <480068.patch.c2c6584db1e8@nixpkgs.nixlore.dev>
In-Reply-To: <480068@nixpkgs.nixlore.dev>
References: <480068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480068/commits/c2c6584db1e875cfe22e5cfe28c2fa6ea4b7c943
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/raman325/pyvizio/releases/tag/v0.1.63
---
 .../python-modules/pyvizio/default.nix        | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyvizio/default.nix b/pkgs/development/python-modules/pyvizio/default.nix
index 9cb445ecb454..765d24bf70cb 100644
--- a/pkgs/development/python-modules/pyvizio/default.nix
+++ b/pkgs/development/python-modules/pyvizio/default.nix
@@ -6,22 +6,25 @@
   fetchPypi,
   jsonpickle,
   requests,
+  setuptools,
   tabulate,
   xmltodict,
   zeroconf,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyvizio";
-  version = "0.1.61";
-  format = "setuptools";
+  version = "0.1.63";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-AtqMWe2zgRqOp5S9oKq7keHNHM8pnTmV1mfGiVzygTc=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-bRdxIqU3euzrtMvD00nPxOD69VWP2vkGZHxUe3O/YP8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     click
     jsonpickle
@@ -33,13 +36,15 @@ buildPythonPackage rec {
 
   # Project has no tests
   doCheck = false;
+
   pythonImportsCheck = [ "pyvizio" ];
 
   meta = {
     description = "Python client for Vizio SmartCast";
-    mainProgram = "pyvizio";
     homepage = "https://github.com/vkorn/pyvizio";
-    license = with lib.licenses; [ gpl3Only ];
+    changelog = "https://github.com/raman325/pyvizio/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pyvizio";
   };
-}
+})
