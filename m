From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] pkgs/python/mk-python-derivation: avoid unnecessary quotes for ?
Date: Tue, 24 Nov 2026 19:50:34 +0000
Message-ID: <592689.patch.75c18fe6e4bb@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/75c18fe6e4bb57d1eb9450b99aa9172d603fe233
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index d2ebc828c177..7e06921710d0 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -64,7 +64,7 @@ let
   isPythonModule =
     drv:
     # all pythonModules have the pythonModule attribute
-    drv ? "pythonModule"
+    drv ? pythonModule
     # Some pythonModules are turned in to a pythonApplication by setting the field to false
     && (!isBool drv.pythonModule);
 
@@ -242,7 +242,7 @@ lib.extendMkDerivation {
               theirName = "'${drv.name}'";
               optionalLocation =
                 let
-                  pos = unsafeGetAttrPos (if attrs ? "pname" then "pname" else "name") attrs;
+                  pos = unsafeGetAttrPos (if attrs ? pname then "pname" else "name") attrs;
                 in
                 optionalString (pos != null) " at ${pos.file}:${toString pos.line}:${toString pos.column}";
             in
@@ -350,8 +350,8 @@ lib.extendMkDerivation {
       ++
         optionals
           (
-            finalAttrs ? "pname"
-            && finalAttrs ? "version"
+            finalAttrs ? pname
+            && finalAttrs ? version
             # We don't care about the METADATA of Python applications.
             && isPythonModule finalAttrs.passthru
             # METADATA is unlikely to be correct if pyproject is false or null.
