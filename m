From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/64] python3Packages.zope-security: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:42 +0000
Message-ID: <572090.patch.2c853fc3c818@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/2c853fc3c81868475f2664a313621acd2d86fae7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-security/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zope-security/default.nix b/pkgs/development/python-modules/zope-security/default.nix
index 59d4e9ebffd8..b0fb97bb7b4b 100644
--- a/pkgs/development/python-modules/zope-security/default.nix
+++ b/pkgs/development/python-modules/zope-security/default.nix
@@ -17,7 +17,7 @@
   zope-testing,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zope-security";
   version = "8.3";
   pyproject = true;
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.security";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-iSWSBjtJe4iEvm+VUEWDvRCBdRz1R6m9mlfPLwh01Sk=";
   };
 
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     zope-exceptions
     zope-testing
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.finalPackage.passthru.optional-dependencies;
 
   # Import process is too complex and some tests fail
   preCheck = ''
@@ -66,15 +66,15 @@ buildPythonPackage rec {
     rm -r src/zope/security/tests/test_zcml_functest.py
   '';
 
-  unittestFlagsArray = [ "src/zope/security/tests" ];
+  unittestFlags = [ "--start-directory=src/zope/security/tests" ];
 
   pythonNamespaces = [ "zope" ];
 
   meta = {
     description = "Zope Security Framework";
     homepage = "https://github.com/zopefoundation/zope.security";
-    changelog = "https://github.com/zopefoundation/zope.security/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.security/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
-}
+})
