From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fusepy: use fuse3
Date: Fri, 29 May 2026 23:42:34 +0000
Message-ID: <525776.patch.29d024e394cb@nixpkgs.nixlore.dev>
In-Reply-To: <525776@nixpkgs.nixlore.dev>
References: <525776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525776/commits/29d024e394cb85fabbc2d5e2db88c79a54ec0c1e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fusepy/default.nix         | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
index 34e17fb6daf2..492418fdd3aa 100644
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ b/pkgs/development/python-modules/fusepy/default.nix
@@ -3,24 +3,20 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pkgs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fusepy";
   version = "3.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1gg69qfi9pjcic3g98l8ya64rw2vc1bp8gsf76my6gglq8z7izvj";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-cv94PsL0PeOrOU4/dFdgW/BMjPKIovQGi0zeFB1O5r0=";
   };
 
-  propagatedBuildInputs = [ pkgs.fuse ];
-
-  # No tests included
-  doCheck = false;
-
   # On macOS, users are expected to install macFUSE. This means fusepy should
   # be able to find libfuse in /usr/local/lib.
   patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
@@ -28,6 +24,15 @@ buildPythonPackage rec {
       "find_library('fuse')" "'${lib.getLib pkgs.fuse}/lib/libfuse.so'"
   '';
 
+  build-system = [ setuptools ];
+
+  dependencies = [ pkgs.fuse3 ];
+
+  # No tests included
+  doCheck = false;
+
+  pythonImportsCheck = [ "fuse" ];
+
   meta = {
     description = "Simple ctypes bindings for FUSE";
     longDescription = ''
@@ -38,4 +43,4 @@ buildPythonPackage rec {
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
   };
-}
+})
