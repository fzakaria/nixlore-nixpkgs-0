From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Revert "python3Packages.pygraphviz: unbreak on Darwin"
Date: Tue, 21 Jul 2026 23:00:53 +0000
Message-ID: <544366.patch.f81eb0b260fd@nixpkgs.nixlore.dev>
In-Reply-To: <544366@nixpkgs.nixlore.dev>
References: <544366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544366/commits/f81eb0b260fd873750cb2e2e5523c9c2126c6a9c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5cefe928eef1f37ea02cd31a03bf313853ef10a3.
---
 .../python-modules/pygraphviz/default.nix           | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index e32c63e89ef4..c6b365bf23f1 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   replaceVars,
-  stdenv,
   graphviz,
   coreutils,
   pkg-config,
@@ -12,10 +11,6 @@
   pytest,
 }:
 
-let
-  # TODO: remove once #540793 makes it to master
-  graphviz' = graphviz.override { withQuartz = stdenv.hostPlatform.isDarwin; };
-in
 buildPythonPackage (finalAttrs: {
   pname = "pygraphviz";
   version = "2.0";
@@ -32,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     # pygraphviz depends on graphviz executables and wc being in PATH
     (replaceVars ./path.patch {
       path = lib.makeBinPath [
-        graphviz'
+        graphviz
         coreutils
       ];
     })
@@ -43,19 +38,19 @@ buildPythonPackage (finalAttrs: {
       --replace-fail ', "swig>4.1.0"' ""
   '';
 
-  env.GRAPHVIZ_PREFIX = graphviz';
+  env.GRAPHVIZ_PREFIX = graphviz;
 
   build-system = [
     setuptools
   ];
 
   nativeBuildInputs = [
-    graphviz' # for dot
+    graphviz # for dot
     pkg-config
     swig
   ];
 
-  buildInputs = [ graphviz' ];
+  buildInputs = [ graphviz ];
 
   nativeCheckInputs = [ pytest ];
 
