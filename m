From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/64] python3Packages.zope-size: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:43 +0000
Message-ID: <572090.patch.db1c53c1271e@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/db1c53c1271e15ddc5ace19b0713b4f6dd58711e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/zope-size/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zope-size/default.nix b/pkgs/development/python-modules/zope-size/default.nix
index 8632f12c9a71..9fa0d4ad6e70 100644
--- a/pkgs/development/python-modules/zope-size/default.nix
+++ b/pkgs/development/python-modules/zope-size/default.nix
@@ -11,7 +11,7 @@
   zope-security,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zope-size";
   version = "6.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.size";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-jjI9NvfxnIWZrqDEpZ6FDlhDWZoqEUBliiyh+5PxOAg=";
   };
 
@@ -50,17 +50,17 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     unittestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.finalPackage.passthru.optional-dependencies;
 
-  unittestFlagsArray = [ "src/zope/size" ];
+  unittestFlags = [ "--start-directory=src/zope/size" ];
 
   pythonNamespaces = [ "zope" ];
 
   meta = {
     homepage = "https://github.com/zopefoundation/zope.size";
     description = "Interfaces and simple adapter that give the size of an object";
-    changelog = "https://github.com/zopefoundation/zope.size/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.size/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
-}
+})
