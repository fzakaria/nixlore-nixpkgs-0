From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-interface: enable structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 16:13:03 +0000
Message-ID: <571788.patch.ef314652b9b7@nixpkgs.nixlore.dev>
In-Reply-To: <571788@nixpkgs.nixlore.dev>
References: <571788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571788/commits/ef314652b9b76bb595aa64f269bc9622ee9c6ce3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-interface/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zope-interface/default.nix b/pkgs/development/python-modules/zope-interface/default.nix
index eab1fc150221..471ea9f2cc84 100644
--- a/pkgs/development/python-modules/zope-interface/default.nix
+++ b/pkgs/development/python-modules/zope-interface/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zope-interface";
   version = "8.2";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.interface";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-hOcg41lcdVWfmT2DqaYzzu4bJZYiG2y5boylJevBv6k=";
   };
 
@@ -25,11 +25,13 @@ buildPythonPackage rec {
 
   pythonNamespaces = [ "zope" ];
 
+  __structuredAttrs = true;
+
   meta = {
-    changelog = "https://github.com/zopefoundation/zope.interface/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.interface/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "Implementation of object interfaces, a mechanism for labeling objects as conforming to a given API or contract";
     homepage = "https://github.com/zopefoundation/zope.interface";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
-}
+})
