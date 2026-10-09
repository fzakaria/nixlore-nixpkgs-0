From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/64] python3Packages.zope-hookable: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:37 +0000
Message-ID: <572090.patch.a561eb3358da@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/a561eb3358daa6c2eb5c41a98325f735b189384a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-hookable/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zope-hookable/default.nix b/pkgs/development/python-modules/zope-hookable/default.nix
index 1f72a9914162..10fa08eeb496 100644
--- a/pkgs/development/python-modules/zope-hookable/default.nix
+++ b/pkgs/development/python-modules/zope-hookable/default.nix
@@ -6,7 +6,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zope-hookable";
   version = "8.2";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.hookable";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-pryx55dzvg+6jSUj4avskTnGKe6w1HkEh6v6OOlHIXY=";
   };
 
@@ -24,14 +24,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [ "src/zope/hookable/tests" ];
+  unittestFlags = [ "--start-directory=src/zope/hookable/tests" ];
 
   pythonNamespaces = [ "zope" ];
 
   meta = {
     description = "Supports the efficient creation of “hookable” objects";
     homepage = "https://github.com/zopefoundation/zope.hookable";
-    changelog = "https://github.com/zopefoundation/zope.hookable/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.hookable/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.zpl21;
   };
-}
+})
