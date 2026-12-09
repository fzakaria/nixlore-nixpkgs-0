From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graph-tool: 3.9 -> 4.2
Date: Wed, 09 Dec 2026 13:52:02 +0000
Message-ID: <599838.patch.4e8bb907b53b@nixpkgs.nixlore.dev>
In-Reply-To: <599838@nixpkgs.nixlore.dev>
References: <599838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599838/commits/4e8bb907b53b978194ab447f97b03291d04d93d2
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.skewed.de/count0/graph-tool/-/compare/refs/tags/release-3.9..refs/tags/release-4.2
---
 pkgs/development/python-modules/graph-tool/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index f9feb2b043b4..0d0954b1a0b9 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -15,6 +15,7 @@
   matplotlib,
   mpfr,
   numpy,
+  onetbb,
   pkg-config,
   pycairo,
   pygobject3,
@@ -35,12 +36,12 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "3.9";
+  version = "4.2";
   pyproject = false;
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-gSqzV1yuE91vqtluTZMnl6enGoRICh6su4dPLrr8fGk=";
+    hash = "sha256-jSJzRQX326kj6tn9jSewMhkOZCQyBv+VvOcn5ZCTd9U=";
   };
 
   postPatch =
@@ -85,6 +86,7 @@ buildPythonPackage (finalAttrs: {
     cgal
     expat
     mpfr
+    onetbb
   ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
