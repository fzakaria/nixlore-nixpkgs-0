From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/53] python3Packages.voluptuous-serialize: 2.6.0 -> 2.7.0
Date: Thu, 04 Sep 2025 14:04:03 +0000
Message-ID: <440176.patch.eb94247b3272@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/eb94247b3272780cadb53f21f536e8b335f3d25a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/voluptuous-serialize/releases/tag/2.7.0
---
 .../voluptuous-serialize/default.nix               | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/voluptuous-serialize/default.nix b/pkgs/development/python-modules/voluptuous-serialize/default.nix
index 9f97c89961d6..00b81fc64c62 100644
--- a/pkgs/development/python-modules/voluptuous-serialize/default.nix
+++ b/pkgs/development/python-modules/voluptuous-serialize/default.nix
@@ -2,26 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
   pytestCheckHook,
   voluptuous,
 }:
 
 buildPythonPackage rec {
   pname = "voluptuous-serialize";
-  version = "2.6.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "2.7.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "voluptuous-serialize";
     tag = version;
-    hash = "sha256-vvreXSQDkA3JkZpOKZqJgMRyObJX/cSR8r+A26h9fNE=";
+    hash = "sha256-vmBK4FJr15wOYHtH14OqeyY/vgVOSrpo0Sd9wqu4zgo=";
   };
 
-  propagatedBuildInputs = [ voluptuous ];
+  build-system = [ setuptools ];
+
+  dependencies = [ voluptuous ];
 
   pythonImportsCheck = [ "voluptuous_serialize" ];
 
