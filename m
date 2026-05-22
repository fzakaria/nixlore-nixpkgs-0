From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyxattr: modernize and migrate to pyproject
Date: Fri, 22 May 2026 12:36:04 +0000
Message-ID: <523003.patch.0dd8049ea239@nixpkgs.nixlore.dev>
In-Reply-To: <523003@nixpkgs.nixlore.dev>
References: <523003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523003/commits/0dd8049ea2397052d09d3630b09e22c7c588b248
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxattr/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 7b5b7969e6f2..57169fa9970f 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -4,18 +4,21 @@
   fetchPypi,
   stdenv,
   buildPythonPackage,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyxattr";
   version = "0.8.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-SMV47PjqC9Q1GxdSRw4wGpCjdhx8IfAPlT3PbW+m7lo=";
   };
 
+  build-system = [ setuptools ];
+
   # IOError: [Errno 95] Operation not supported (expected)
   doCheck = false;
 
@@ -27,4 +30,4 @@ buildPythonPackage rec {
     # Darwin doesn't need `attr` for this.
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
