From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/64] python3Packages.zope-copy: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:34 +0000
Message-ID: <572090.patch.6037074c5c29@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/6037074c5c29a373e9353b94dd3bc3f016d01df1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-copy/default.nix            | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/zope-copy/default.nix b/pkgs/development/python-modules/zope-copy/default.nix
index 453542bbec60..1a3a065f78b4 100644
--- a/pkgs/development/python-modules/zope-copy/default.nix
+++ b/pkgs/development/python-modules/zope-copy/default.nix
@@ -10,7 +10,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zope-copy";
   version = "6.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.copy";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-hYeLUSwAq5rK4TRngvNQGR4Fdimb2k5dHtFdptMVqPo=";
   };
 
@@ -42,9 +42,8 @@ buildPythonPackage rec {
     zope-schema
   ];
 
-  unittestFlagsArray = [
-    "-s"
-    "src/zope/copy"
+  unittestFlags = [
+    "--start-directory=src/zope/copy"
   ];
 
   pythonNamespaces = [ "zope" ];
@@ -52,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pluggable object copying mechanism";
     homepage = "https://github.com/zopefoundation/zope.copy";
-    changelog = "https://github.com/zopefoundation/zope.copy/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zope.copy/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
   };
-}
+})
