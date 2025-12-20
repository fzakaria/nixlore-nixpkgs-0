From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3.pkgs.attrs: build offline documentation
Date: Sat, 20 Dec 2025 18:44:21 +0000
Message-ID: <472785.patch.24ce5d9899cc@nixpkgs.nixlore.dev>
In-Reply-To: <472785@nixpkgs.nixlore.dev>
References: <472785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472785/commits/24ce5d9899cc5a6c6aa98f6356571c7ecb1f11c8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/attrs/default.nix          | 32 +++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/attrs/default.nix b/pkgs/development/python-modules/attrs/default.nix
index fa02faf81a58..2d700e9b92f5 100644
--- a/pkgs/development/python-modules/attrs/default.nix
+++ b/pkgs/development/python-modules/attrs/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   callPackage,
   buildPythonPackage,
@@ -6,6 +7,12 @@
   pythonOlder,
   replaceVars,
   hatchling,
+  sphinxHook,
+  attrs,
+  furo,
+  sphinx-notfound-page,
+  myst-parser,
+  sphinxcontrib-towncrier,
 }:
 
 buildPythonPackage rec {
@@ -45,8 +52,29 @@ buildPythonPackage rec {
   # Instead, we do this as a passthru.tests test.
   doCheck = false;
 
-  passthru.tests = {
-    pytest = callPackage ./tests.nix { };
+  passthru = {
+    # Separate derivation; `sphinx` indirectly depends on `attrs`
+    doc = stdenv.mkDerivation {
+      inherit (attrs) src;
+      name = "${attrs.name}-doc";
+
+      nativeBuildInputs = [
+        attrs
+        furo
+        myst-parser
+        sphinx-notfound-page
+        sphinxHook
+        sphinxcontrib-towncrier
+      ];
+
+      postInstallSphinx = ''
+        mv $out/share/doc/${attrs.name}-doc $out/share/doc/${attrs.name}
+      '';
+    };
+
+    tests = {
+      pytest = callPackage ./tests.nix { };
+    };
   };
 
   meta = {
