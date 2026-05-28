From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyevtk: 1.6.0 -> 1.7.0
Date: Thu, 28 May 2026 12:06:15 +0000
Message-ID: <525191.patch.52699cacfa81@nixpkgs.nixlore.dev>
In-Reply-To: <525191@nixpkgs.nixlore.dev>
References: <525191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525191/commits/52699cacfa8115b66c9cf70ae024ac66c04a89f7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyevtk/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyevtk/default.nix b/pkgs/development/python-modules/pyevtk/default.nix
index e2730ab8b54b..fb6385e32894 100644
--- a/pkgs/development/python-modules/pyevtk/default.nix
+++ b/pkgs/development/python-modules/pyevtk/default.nix
@@ -4,27 +4,27 @@
   fetchPypi,
   setuptools,
   numpy,
+  versioneer,
   pytestCheckHook,
   pytest-cov-stub,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyevtk";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
 
-    hash = "sha256-H2vnh2o6AFyCWIYVUdpP5+RP8aLn/yqT1txR3u39pfQ=";
+    hash = "sha256-Ia07GQWwa/KIFmYp8AAtE6nGZOtCvL7WJNIDLXuLz1I=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'setup_requires=["pytest-runner"],' 'setup_requires=[],'
-  '';
+  build-system = [
+    setuptools
+    versioneer
+  ];
 
-  build-system = [ setuptools ];
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
