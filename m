From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Sun, 12 Jul 2026 20:21:47 +0000
Message-ID: <541182.patch.5cefe928eef1@nixpkgs.nixlore.dev>
In-Reply-To: <541182@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182/commits/5cefe928eef1f37ea02cd31a03bf313853ef10a3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygraphviz/default.nix           | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index c6b365bf23f1..e32c63e89ef4 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   replaceVars,
+  stdenv,
   graphviz,
   coreutils,
   pkg-config,
@@ -11,6 +12,10 @@
   pytest,
 }:
 
+let
+  # TODO: remove once #540793 makes it to master
+  graphviz' = graphviz.override { withQuartz = stdenv.hostPlatform.isDarwin; };
+in
 buildPythonPackage (finalAttrs: {
   pname = "pygraphviz";
   version = "2.0";
@@ -27,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     # pygraphviz depends on graphviz executables and wc being in PATH
     (replaceVars ./path.patch {
       path = lib.makeBinPath [
-        graphviz
+        graphviz'
         coreutils
       ];
     })
@@ -38,19 +43,19 @@ buildPythonPackage (finalAttrs: {
       --replace-fail ', "swig>4.1.0"' ""
   '';
 
-  env.GRAPHVIZ_PREFIX = graphviz;
+  env.GRAPHVIZ_PREFIX = graphviz';
 
   build-system = [
     setuptools
   ];
 
   nativeBuildInputs = [
-    graphviz # for dot
+    graphviz' # for dot
     pkg-config
     swig
   ];
 
-  buildInputs = [ graphviz ];
+  buildInputs = [ graphviz' ];
 
   nativeCheckInputs = [ pytest ];
 
