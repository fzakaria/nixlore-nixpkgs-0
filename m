From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tkinter: fix build with python 3.11
Date: Tue, 23 Sep 2025 18:19:35 +0000
Message-ID: <445605.patch.0685cee6278f@nixpkgs.nixlore.dev>
In-Reply-To: <445605@nixpkgs.nixlore.dev>
References: <445605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445605/commits/0685cee6278f7cb6f94e33bd98055af5ea0eba0c
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tkinter/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index afc6d765a498..770bee0cc5b3 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -10,6 +10,7 @@
   tk,
   tkinter,
   xvfb-run,
+  libtommath,
 }:
 
 buildPythonPackage {
@@ -49,6 +50,9 @@ buildPythonPackage {
   buildInputs = [
     tcl
     tk
+  ]
+  ++ lib.optionals (pythonOlder "3.12") [
+    libtommath
   ];
 
   env = {
@@ -62,6 +66,13 @@ buildPythonPackage {
       "-I${lib.getDev tcl}/include"
       "-I${lib.getDev tk}/include"
     ];
+  }
+  // lib.optionalAttrs (pythonOlder "3.12") {
+    NIX_CFLAGS_COMPILE = (
+      toString [
+        "-Wno-error=incompatible-pointer-types"
+      ]
+    );
   };
 
   doCheck = false;
