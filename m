From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/91] python3Packages.visionpluspython: 1.0.2 -> 1.1.0
Date: Wed, 03 Jun 2026 02:53:43 +0000
Message-ID: <527384.patch.e60c0edbf9f2@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/e60c0edbf9f2e1e0d916310780caca9adc50f470
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Watts-Digital/visionpluspython/releases/tag/1.1.0
---
 .../python-modules/visionpluspython/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/visionpluspython/default.nix b/pkgs/development/python-modules/visionpluspython/default.nix
index f897598459f3..44fa00704744 100644
--- a/pkgs/development/python-modules/visionpluspython/default.nix
+++ b/pkgs/development/python-modules/visionpluspython/default.nix
@@ -2,19 +2,21 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pyjwt,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "visionpluspython";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9tHjRWMVxi1diPlKGPXLRgi5rkuAXskStUBIqfO0oh4=";
+  src = fetchFromGitHub {
+    owner = "Watts-Digital";
+    repo = "visionpluspython";
+    tag = finalAttrs.version;
+    hash = "sha256-jLn7L9yfyDN+cP5BuQqRQT+krDMLp3OmUOjUpOmFT8U=";
   };
 
   build-system = [ setuptools ];
@@ -30,9 +32,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "visionpluspython" ];
 
   meta = {
+    changelog = "https://github.com/Watts-Digital/visionpluspython/releases/tag/${finalAttrs.src.tag}";
     description = "Python API wrapper for Watts Vision+ smart home system";
     homepage = "https://github.com/Watts-Digital/visionpluspython";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jamiemagee ];
   };
-}
+})
