From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tkinter: fix python 3.11 compatibility
Date: Mon, 22 Sep 2025 07:55:13 +0000
Message-ID: <445166.patch.5012da437452@nixpkgs.nixlore.dev>
In-Reply-To: <445166@nixpkgs.nixlore.dev>
References: <445166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445166/commits/5012da437452a881f7659ead97a65bc3f09a791a
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tkinter/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index afc6d765a498..00b1249e01b9 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -10,6 +10,7 @@
   tk,
   tkinter,
   xvfb-run,
+  libtommath,
 }:
 
 buildPythonPackage {
@@ -49,6 +50,7 @@ buildPythonPackage {
   buildInputs = [
     tcl
     tk
+    libtommath
   ];
 
   env = {
@@ -62,6 +64,7 @@ buildPythonPackage {
       "-I${lib.getDev tcl}/include"
       "-I${lib.getDev tk}/include"
     ];
+    NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
   };
 
   doCheck = false;
