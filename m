From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gehomesdk: 2025.5.0 -> 2025.11.5
Date: Mon, 08 Dec 2025 04:06:03 +0000
Message-ID: <468868.patch.094d6ce3d008@nixpkgs.nixlore.dev>
In-Reply-To: <468868@nixpkgs.nixlore.dev>
References: <468868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468868/commits/094d6ce3d0087324460020be6e25ae387554263b
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gehomesdk/default.nix      | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/gehomesdk/default.nix b/pkgs/development/python-modules/gehomesdk/default.nix
index 3e192bea29c0..d212e1b2604a 100644
--- a/pkgs/development/python-modules/gehomesdk/default.nix
+++ b/pkgs/development/python-modules/gehomesdk/default.nix
@@ -1,45 +1,46 @@
 {
   lib,
   aiohttp,
+  beautifulsoup4,
   bidict,
   buildPythonPackage,
+  cryptography,
   fetchPypi,
   humanize,
-  lxml,
+  pytestCheckHook,
   pythonOlder,
   requests,
   setuptools,
-  slixmpp,
   websockets,
 }:
 
 buildPythonPackage rec {
   pname = "gehomesdk";
-  version = "2025.5.0";
+  version = "2025.11.5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YMw0W9EWz3KY1+aZMdtE4TRvFd9yqTHkfw0X3+ZDCfQ=";
+    hash = "sha256-HS33yTE+3n0DKRD4+cr8zAE+xcW1ca7q8inQ7qwKJMA=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    beautifulsoup4
     bidict
     humanize
-    lxml
     requests
-    slixmpp
     websockets
   ];
 
-  # Tests are not shipped and source is not tagged
-  # https://github.com/simbaja/gehome/issues/32
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    cryptography
+  ];
 
   pythonImportsCheck = [ "gehomesdk" ];
 
