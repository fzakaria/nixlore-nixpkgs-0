From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python2Packages.buildPythonPackage: handle passthru with mkDerivation
Date: Wed, 29 Apr 2026 21:13:35 +0000
Message-ID: <514861.patch.77bf69e3fff6@nixpkgs.nixlore.dev>
In-Reply-To: <514861@nixpkgs.nixlore.dev>
References: <514861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514861/commits/77bf69e3fff6caa41ece41a35c4788d84ea3a7cf
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit 21a1cf96866c
("mkPythonPackage, mkPythonApplication:
handle passthru with mkDerivation").
---
 .../python/python2/mk-python-derivation.nix   | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 4bdda1506290..19f337b127dc 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -269,6 +269,15 @@ let
 
         outputs = outputs ++ lib.optional withDistOutput "dist";
 
+        passthru.updateScript =
+          let
+            filename = builtins.head (lib.splitString ":" self.meta.position);
+          in
+          attrs.passthru.updateScript or [
+            update-python-libraries
+            filename
+          ];
+
         meta = {
           # default to python's platforms
           platforms = python.meta.platforms;
@@ -286,16 +295,7 @@ let
       }
     )
   );
-
-  passthru.updateScript =
-    let
-      filename = builtins.head (lib.splitString ":" self.meta.position);
-    in
-    attrs.passthru.updateScript or [
-      update-python-libraries
-      filename
-    ];
 in
 lib.extendDerivation (
   disabled -> throw "${name} not supported for interpreter ${python.executable}"
-) passthru self
+) { } self
