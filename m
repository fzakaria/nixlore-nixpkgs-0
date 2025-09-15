From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.zope-i18nmessageid: 8.0 -> 8.2
Date: Mon, 15 Sep 2025 03:52:31 +0000
Message-ID: <443053.patch.b3332836c502@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/b3332836c5022fdf57a90988cfe1e8b6bb65b8d6
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zopefoundation/zope.i18nmessageid/blob/8.2/CHANGES.rst

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/zope-i18nmessageid/default.nix     | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-i18nmessageid/default.nix b/pkgs/development/python-modules/zope-i18nmessageid/default.nix
index f236aae772a3..0d25f8b20f37 100644
--- a/pkgs/development/python-modules/zope-i18nmessageid/default.nix
+++ b/pkgs/development/python-modules/zope-i18nmessageid/default.nix
@@ -4,22 +4,27 @@
   fetchFromGitHub,
   setuptools,
   unittestCheckHook,
+  zope-interface,
 }:
 
 buildPythonPackage rec {
   pname = "zope-i18nmessageid";
-  version = "8.0";
+  version = "8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.i18nmessageid";
     tag = version;
-    hash = "sha256-lMHmKWwR9D9HW+paV1mDVAirOe0wBD8VrJ67NZoROtg=";
+    hash = "sha256-JDCbk7zh+9Ic5T3Pt1apQDN1Q59cLUdk5KCAIu5mlC4=";
   };
 
   build-system = [ setuptools ];
 
+  dependencies = [
+    zope-interface
+  ];
+
   nativeCheckInputs = [
     unittestCheckHook
   ];
@@ -33,7 +38,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/zopefoundation/zope.i18nmessageid";
     description = "Message Identifiers for internationalization";
-    changelog = "https://github.com/zopefoundation/zope.i18nmessageid/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.i18nmessageid/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
