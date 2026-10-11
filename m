From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connect-box: 0.4.0 -> 0.5.0
Date: Sun, 11 Oct 2026 08:19:09 +0000
Message-ID: <572736.patch.3e5de57d0b48@nixpkgs.nixlore.dev>
In-Reply-To: <572736@nixpkgs.nixlore.dev>
References: <572736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572736/commits/3e5de57d0b48e17e0e5244a2fd1c577dad95fa3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/home-assistant-ecosystem/python-connect-box/releases/tag/0.5.0
---
 .../python-modules/connect-box/default.nix    | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/connect-box/default.nix b/pkgs/development/python-modules/connect-box/default.nix
index f32defffe207..630d68ff3ce9 100644
--- a/pkgs/development/python-modules/connect-box/default.nix
+++ b/pkgs/development/python-modules/connect-box/default.nix
@@ -5,28 +5,28 @@
   buildPythonPackage,
   defusedxml,
   fetchFromGitHub,
+  hatchling,
   pytest-asyncio,
-  pytestCheckHook,
-  setuptools,
   pytest-vcr,
+  pytestCheckHook,
   syrupy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "connect-box";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-connect-box";
-    tag = version;
-    hash = "sha256-zUvZRnxVzg9izvUbp7QVcyu6Bw3dUXHOr0kOQRWEZVc=";
+    tag = finalAttrs.version;
+    hash = "sha256-lQfa/GP9XSQJrPBIIR7PZR8F0cmDueTcFDIJTbopRv4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     attrs
     defusedxml
@@ -41,11 +41,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "connect_box" ];
 
-  pytestFlags = [
-    "--vcr-record=none"
-    "-Wignore::DeprecationWarning"
-  ];
-
   meta = {
     description = "Interact with a Compal CH7465LG cable modem/router";
     longDescription = ''
@@ -55,8 +50,8 @@ buildPythonPackage rec {
       Hub 3.0 (IE), Ziggo Connectbox (NL) or Unitymedia Connect Box (DE).
     '';
     homepage = "https://github.com/home-assistant-ecosystem/python-connect-box";
-    changelog = "https://github.com/home-assistant-ecosystem/python-connect-box/releases/tag/${version}";
+    changelog = "https://github.com/home-assistant-ecosystem/python-connect-box/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
