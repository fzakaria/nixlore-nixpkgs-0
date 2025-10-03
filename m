From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.adax-local: modernize
Date: Fri, 03 Oct 2025 22:24:23 +0000
Message-ID: <448355.patch.b6d6c86b6cb7@nixpkgs.nixlore.dev>
In-Reply-To: <448355@nixpkgs.nixlore.dev>
References: <448355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448355/commits/b6d6c86b6cb793a18dd19097ee263b28c34f30c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adax-local/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/adax-local/default.nix b/pkgs/development/python-modules/adax-local/default.nix
index 45108f46831b..4ad2c20d07f0 100644
--- a/pkgs/development/python-modules/adax-local/default.nix
+++ b/pkgs/development/python-modules/adax-local/default.nix
@@ -5,15 +5,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   async-timeout,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "adax-local";
   version = "0.2.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
@@ -22,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-HdhatjlN4oUzBV1cf/PfgOJbEks4KBdw4vH8Y/z6efQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     bleak
     async-timeout
@@ -36,7 +36,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module for local access to Adax";
     homepage = "https://github.com/Danielhiversen/pyAdaxLocal";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/Danielhiversen/pyAdaxLocal/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
