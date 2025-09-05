From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.millheater: 0.12.5 -> 0.13.1
Date: Fri, 05 Sep 2025 23:41:17 +0000
Message-ID: <440543.patch.e08fc596f283@nixpkgs.nixlore.dev>
In-Reply-To: <440543@nixpkgs.nixlore.dev>
References: <440543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440543/commits/e08fc596f283f616ece39d8c800fd92f2aa7d72c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Danielhiversen/pymill/releases/tag/0.13.1
---
 pkgs/development/python-modules/millheater/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/millheater/default.nix b/pkgs/development/python-modules/millheater/default.nix
index 9be5871e551d..030d7aea1c1a 100644
--- a/pkgs/development/python-modules/millheater/default.nix
+++ b/pkgs/development/python-modules/millheater/default.nix
@@ -4,13 +4,14 @@
   async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
+  pyjwt,
   pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "millheater";
-  version = "0.12.5";
+  version = "0.13.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -19,7 +20,7 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pymill";
     tag = version; # https://github.com/Danielhiversen/pymill/issues/87
-    hash = "sha256-DGMG6LabfKGmQ6MDm/skqeQuOhSlr1ssZ2Z7fItzOt0=";
+    hash = "sha256-fdKMX85uo5L/1ko5aXHzLcWbr24StzRV38jjEbeRRkw=";
   };
 
   build-system = [ setuptools ];
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     async-timeout
+    pyjwt
   ];
 
   # Project has no tests
