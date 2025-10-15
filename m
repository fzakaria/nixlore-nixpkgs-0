From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aioairq: modernize
Date: Wed, 15 Oct 2025 21:07:43 +0000
Message-ID: <452378.patch.c41da0ca6084@nixpkgs.nixlore.dev>
In-Reply-To: <452378@nixpkgs.nixlore.dev>
References: <452378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452378/commits/c41da0ca60847bad0dc71dcc53f04fde7a679cef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/development/python-modules/aioairq/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aioairq/default.nix b/pkgs/development/python-modules/aioairq/default.nix
index 623f09030df8..9ea35440fe9f 100644
--- a/pkgs/development/python-modules/aioairq/default.nix
+++ b/pkgs/development/python-modules/aioairq/default.nix
@@ -6,7 +6,6 @@
   pycryptodome,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.4.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "CorantGmbH";
     repo = "aioairq";
@@ -31,9 +28,6 @@ buildPythonPackage rec {
     pycryptodome
   ];
 
-  # Module has no tests
-  #doCheck = false;
-
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
@@ -49,6 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to retrieve data from air-Q devices";
     homepage = "https://github.com/CorantGmbH/aioairq";
+    changelog = "https://github.com/CorantGmbH/aioairq/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
