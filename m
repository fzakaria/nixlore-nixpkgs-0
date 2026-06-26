From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygraphviz: 1.14 -> 2.0
Date: Fri, 26 Jun 2026 00:21:55 +0000
Message-ID: <535435.patch.6b4ef533964e@nixpkgs.nixlore.dev>
In-Reply-To: <535435@nixpkgs.nixlore.dev>
References: <535435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535435/commits/6b4ef533964e6f4e576df3ebaac298ea9342f48b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygraphviz/pygraphviz/compare/pygraphviz-1.14...pygraphviz-2.0
---
 .../python-modules/pygraphviz/default.nix       | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index f8a7d37977dd..e3f02efadb53 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -7,19 +7,20 @@
   coreutils,
   pkg-config,
   setuptools,
+  swig,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "pygraphviz";
-  version = "1.14";
+  version = "2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygraphviz";
     repo = "pygraphviz";
     tag = "pygraphviz-${version}";
-    hash = "sha256-RyUmT2djj2GnVG82xO9HULMAJZb2LYMUGDRvCwaYBg8=";
+    hash = "sha256-AxiaKEmVjofAi6LV1ozOPERqZyOhmBWMLV3GYlhSuNo=";
   };
 
   patches = [
@@ -32,13 +33,25 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "swig>4.1.0"' ""
+  '';
+
   nativeBuildInputs = [
+    graphviz
     pkg-config
+    swig
+  ];
+
+  build-system = [
     setuptools
   ];
 
   buildInputs = [ graphviz ];
 
+  env.GRAPHVIZ_PREFIX = graphviz;
+
   nativeCheckInputs = [ pytest ];
 
   checkPhase = ''
