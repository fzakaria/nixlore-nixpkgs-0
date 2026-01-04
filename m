From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/69] python3Packages.pyopengltk: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:29 +0000
Message-ID: <476981.patch.017f71b04e41@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/017f71b04e41dc40135c136c8528d5a28a90c2ab
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopengltk/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyopengltk/default.nix b/pkgs/development/python-modules/pyopengltk/default.nix
index b50780336e50..2382815bc274 100644
--- a/pkgs/development/python-modules/pyopengltk/default.nix
+++ b/pkgs/development/python-modules/pyopengltk/default.nix
@@ -7,10 +7,9 @@
   pyopengl,
   writers,
   tkinter,
-  pyopengltk,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyopengltk";
   version = "0.0.4";
   pyproject = true;
@@ -35,9 +34,9 @@ buildPythonPackage rec {
 
   passthru.tests = {
     cube = writers.writePython3 "cube" {
-      libraries = [ pyopengltk ];
+      libraries = [ finalAttrs.finalPackage ];
       doCheck = false;
-    } (builtins.readFile "${src}/examples/cube.py");
+    } (builtins.readFile "${finalAttrs.src}/examples/cube.py");
   };
 
   meta = {
@@ -48,4 +47,4 @@ buildPythonPackage rec {
     # not supported yet, see: https://github.com/jonwright/pyopengltk/issues/12
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
