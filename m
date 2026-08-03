From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyi2cflash: modernize
Date: Mon, 03 Aug 2026 21:39:11 +0000
Message-ID: <548945.patch.fb5c9a6cacbe@nixpkgs.nixlore.dev>
In-Reply-To: <548945@nixpkgs.nixlore.dev>
References: <548945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548945/commits/fb5c9a6cacbec7ef13719abf8884a01be6d5667b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyi2cflash/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyi2cflash/default.nix b/pkgs/development/python-modules/pyi2cflash/default.nix
index e2172dcdea43..3551ac364df5 100644
--- a/pkgs/development/python-modules/pyi2cflash/default.nix
+++ b/pkgs/development/python-modules/pyi2cflash/default.nix
@@ -6,15 +6,17 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyi2cflash";
   version = "0.2.2";
 
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1nkazgf7pajz7jym5rfy2df71lyfp4skxqbrg5ch0h4dwjdwllx1";
+    pname = "pyi2cflash";
+    inherit (finalAttrs) version;
+    hash = "sha256-oVPKm+SNQABZeXnhPjW5ztNwXBPe5VK9PF+qe9z7ato=";
   };
 
   build-system = [ setuptools ];
@@ -22,6 +24,7 @@ buildPythonPackage rec {
   dependencies = [ pyftdi ];
 
   # tests are not shipped with the PyPI source
+  # and require ftdi connection that cannot be reproduced in sandbox
   doCheck = false;
 
   pythonImportsCheck = [ "i2cflash" ];
@@ -32,4 +35,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
