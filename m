From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/64] python3Packages.zope-component: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:32 +0000
Message-ID: <572090.patch.abe17c849c4f@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/abe17c849c4f59a24729c853f647706eedd24044
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-component/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zope-component/default.nix b/pkgs/development/python-modules/zope-component/default.nix
index 4db532448b8c..4cb4ec58b96f 100644
--- a/pkgs/development/python-modules/zope-component/default.nix
+++ b/pkgs/development/python-modules/zope-component/default.nix
@@ -15,7 +15,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zope-component";
   version = "7.0";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.component";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-3Hl2sm2M0we+fpdt4GSjAStLSAJ1c4Za1vfm9Bj8z8s=";
   };
 
@@ -61,7 +61,7 @@ buildPythonPackage rec {
     zope-configuration
   ];
 
-  unittestFlagsArray = [ "src/zope/component/tests" ];
+  unittestFlags = [ "--start-directory=src/zope/component/tests" ];
 
   # AssertionError: 'test_interface.IFoo' != 'zope.component.tests.test_interface.IFoo'
   preCheck = ''
@@ -73,8 +73,8 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/zopefoundation/zope.component";
     description = "Zope Component Architecture";
-    changelog = "https://github.com/zopefoundation/zope.component/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.component/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
-}
+})
