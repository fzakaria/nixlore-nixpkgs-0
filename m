From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python313Packages.millheater: modernize
Date: Sat, 04 Oct 2025 14:59:31 +0000
Message-ID: <448555.patch.622bb13b961b@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/622bb13b961b12b7d8bb49d004101c223ee2fd0e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/millheater/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/millheater/default.nix b/pkgs/development/python-modules/millheater/default.nix
index dc253f1ffab4..7873650a99a3 100644
--- a/pkgs/development/python-modules/millheater/default.nix
+++ b/pkgs/development/python-modules/millheater/default.nix
@@ -1,11 +1,9 @@
 {
   lib,
   aiohttp,
-  async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
   pyjwt,
-  pythonOlder,
   setuptools,
 }:
 
@@ -14,12 +12,10 @@ buildPythonPackage rec {
   version = "0.14.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pymill";
-    tag = version; # https://github.com/Danielhiversen/pymill/issues/87
+    tag = version;
     hash = "sha256-s2uufn4G3yTDLd0v72KAL8AuZNSBYwQRkAX8UKXcex4=";
   };
 
@@ -27,7 +23,6 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
-    async-timeout
     pyjwt
   ];
 
@@ -40,7 +35,7 @@ buildPythonPackage rec {
     description = "Python library for Mill heater devices";
     homepage = "https://github.com/Danielhiversen/pymill";
     changelog = "https://github.com/Danielhiversen/pymill/releases/tag/${src.tag}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
