From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pygraphviz: 1.14 -> 1.14-unstable-2026-05-07
Date: Mon, 01 Jun 2026 01:55:16 +0000
Message-ID: <526573.patch.0613f17f02ec@nixpkgs.nixlore.dev>
In-Reply-To: <526573@nixpkgs.nixlore.dev>
References: <526573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526573/commits/0613f17f02ece886172619d25c4449a7d90a1c44
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygraphviz/pygraphviz/compare/pygraphviz-1.14...6b9efcd1a76a97836de79d1380c0d003c6f834e7
---
 .../python-modules/pygraphviz/default.nix     | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index f8a7d37977dd..526fd967b103 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -2,24 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   graphviz,
   coreutils,
   pkg-config,
   setuptools,
+  swig,
   pytest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pygraphviz";
-  version = "1.14";
+  version = "1.14-unstable-2026-05-07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygraphviz";
     repo = "pygraphviz";
-    tag = "pygraphviz-${version}";
-    hash = "sha256-RyUmT2djj2GnVG82xO9HULMAJZb2LYMUGDRvCwaYBg8=";
+    rev = "6b9efcd1a76a97836de79d1380c0d003c6f834e7";
+    hash = "sha256-ghtnwOevSnecshMBoASCZircgOsPF7+l+Cer+J+yEqM=";
   };
 
   patches = [
@@ -32,9 +34,27 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "swig>4.1.0"' ""
+
+    # https://github.com/pygraphviz/pygraphviz/pull/573
+    substituteInPlace pygraphviz/graphviz.i \
+      --replace-fail '%cstring_output_allocate_size(char **result, unsigned int* size, free(*$1));' \
+                     '%cstring_output_allocate_size(char **result, size_t* size, free(*$1));' \
+      --replace-fail 'int gvRenderData(GVC_t *gvc, Agraph_t* g, char *format, char **result, unsigned int *size);' \
+                     'int gvRenderData(GVC_t *gvc, Agraph_t* g, char *format, char **result, size_t *size);'
+  '';
+
+  env.GRAPHVIZ_PREFIX = graphviz;
+
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     pkg-config
-    setuptools
+    swig
   ];
 
   buildInputs = [ graphviz ];
