From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bless: 0.2.6 -> 0.3.0
Date: Thu, 25 Dec 2025 21:14:46 +0000
Message-ID: <474195.patch.47c79cd0ed17@nixpkgs.nixlore.dev>
In-Reply-To: <474195@nixpkgs.nixlore.dev>
References: <474195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474195/commits/47c79cd0ed1767b86f226de541c0e19d4064b599
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kevincar/bless/releases/tag/v0.3.0
---
 .../development/python-modules/bless/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/bless/default.nix b/pkgs/development/python-modules/bless/default.nix
index b27eb498a87f..86ee0dcf497b 100644
--- a/pkgs/development/python-modules/bless/default.nix
+++ b/pkgs/development/python-modules/bless/default.nix
@@ -8,31 +8,28 @@
   numpy,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "bless";
-  version = "0.2.6";
+  version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "kevincar";
     repo = "bless";
     tag = "v${version}";
-    hash = "sha256-dAdA+d75iE6v6t4mfgvwhRsIARLW+IqCGmaMABaDlZg=";
+    hash = "sha256-Ks7+OYSrPjXgpCrEEJayxp5Gn84SZbdbyc5c3ZMBEwI=";
   };
 
   postPatch = ''
-    sed -i "/pysetupdi/d" setup.py
+    sed -i -e '22,25d' setup.py
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     bleak
     dbus-next
   ];
@@ -47,10 +44,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "bless" ];
 
   meta = {
-    broken = true; # not compatible with bleak>=1.0 and no maintenance since 2024-03
     description = "Library for creating a BLE Generic Attribute Profile (GATT) server";
     homepage = "https://github.com/kevincar/bless";
-    changelog = "https://github.com/kevincar/bless/releases/tag/v${version}";
+    changelog = "https://github.com/kevincar/bless/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
