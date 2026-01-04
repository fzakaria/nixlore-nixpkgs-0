From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nextdns: 4.1.0 -> 5.0.0
Date: Sun, 04 Jan 2026 22:13:06 +0000
Message-ID: <476971.patch.48efa2d91314@nixpkgs.nixlore.dev>
In-Reply-To: <476971@nixpkgs.nixlore.dev>
References: <476971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476971/commits/48efa2d91314ad7c8c9ba15c105e99b58d6aebf0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/nextdns/compare/4.1.0...5.0.0

Changelog: https://github.com/bieniu/nextdns/releases/tag/5.0.0
---
 .../python-modules/nextdns/default.nix        | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/nextdns/default.nix b/pkgs/development/python-modules/nextdns/default.nix
index e3017921e5c5..d36c1955bb1d 100644
--- a/pkgs/development/python-modules/nextdns/default.nix
+++ b/pkgs/development/python-modules/nextdns/default.nix
@@ -7,24 +7,21 @@
   pytest-asyncio,
   pytest-error-for-skips,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   syrupy,
   tenacity,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nextdns";
-  version = "4.1.0";
+  version = "5.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "nextdns";
-    tag = version;
-    hash = "sha256-VTOANFrGOI1XDU/5THWkj/o5AWIpXcPKmOF1IF0I22Y=";
+    tag = finalAttrs.version;
+    hash = "sha256-jZ+ULAlqaOnVWEHDPzIxIFjx+4eC3jMlXyX0QhfZUYM=";
   };
 
   build-system = [ setuptools ];
@@ -42,19 +39,13 @@ buildPythonPackage rec {
     syrupy
   ];
 
-  disabledTests = [
-    # mocked object called too many times
-    "test_retry_error"
-    "test_retry_success"
-  ];
-
   pythonImportsCheck = [ "nextdns" ];
 
   meta = {
     description = "Module for the NextDNS API";
     homepage = "https://github.com/bieniu/nextdns";
-    changelog = "https://github.com/bieniu/nextdns/releases/tag/${version}";
+    changelog = "https://github.com/bieniu/nextdns/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
