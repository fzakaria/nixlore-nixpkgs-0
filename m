From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python2Packages.buildPythonPackage: handle passthru with mkDerivation
Date: Sun, 18 Jan 2026 20:40:06 +0000
Message-ID: <481423.patch.57c0190caf3a@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423/commits/57c0190caf3afbc07ef439c7f48155d2d5df50f4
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
index 817225bcc47c..47a5c2e65d49 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -272,6 +272,15 @@ let
 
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
@@ -289,16 +298,7 @@ let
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
