From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3.pkgs.click: build offline documentation
Date: Sat, 20 Dec 2025 18:44:18 +0000
Message-ID: <472785.patch.ef2028dfda53@nixpkgs.nixlore.dev>
In-Reply-To: <472785@nixpkgs.nixlore.dev>
References: <472785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472785/commits/ef2028dfda537e7ef6ab4d7aee11f11d6e0f9951
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click/default.nix          | 46 +++++++++++++++----
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index 368589cac6ef..e1f20f3f6ac6 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -1,10 +1,17 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  importlib-metadata,
   pytestCheckHook,
+  click,
+  sphinxHook,
+  python,
+  pallets-sphinx-themes,
+  sphinxcontrib-log-cabinet,
+  sphinx-tabs,
+  myst-parser,
 
   # large-rebuild downstream dependencies and applications
   flask,
@@ -48,14 +55,35 @@ buildPythonPackage rec {
     "test_file_surrogates"
   ];
 
-  passthru.tests = {
-    inherit
-      black
-      flask
-      magic-wormhole
-      mitmproxy
-      typer
-      ;
+  passthru = {
+    # Separate derivation; `myst-parser` indirectly depends on `click`
+    doc = stdenv.mkDerivation {
+      inherit (click) src;
+      name = "${click.name}-doc";
+
+      nativeBuildInputs = [
+        sphinxHook
+        pallets-sphinx-themes
+        sphinxcontrib-log-cabinet
+        sphinx-tabs
+        myst-parser
+        click
+      ];
+
+      postInstallSphinx = ''
+        mv $out/share/doc/${click.name}-doc $out/share/doc/${click.name}
+      '';
+    };
+
+    tests = {
+      inherit
+        black
+        flask
+        magic-wormhole
+        mitmproxy
+        typer
+        ;
+    };
   };
 
   meta = {
