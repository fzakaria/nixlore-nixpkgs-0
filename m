From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.graph-tool: pin boost191
Date: Mon, 03 Aug 2026 12:29:55 +0000
Message-ID: <548805.patch.eac1a2f2d9cb@nixpkgs.nixlore.dev>
In-Reply-To: <548805@nixpkgs.nixlore.dev>
References: <548805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548805/commits/eac1a2f2d9cb2985eeecfec37dc82f93e33cf3ac
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graph-tool/default.nix         | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 2aa1d5737b71..2f49c1e56803 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -2,10 +2,9 @@
   buildPythonPackage,
   lib,
   fetchurl,
-  fetchpatch,
   stdenv,
 
-  boost189,
+  boost191,
   cairomm,
   cgal,
   expat,
@@ -31,17 +30,7 @@
 }:
 
 let
-  boost' = boost189.override {
-    patches = [
-      # required to build against Clang >= 21 (https://github.com/boostorg/lexical_cast/pull/87)
-      # TODO: drop when upgrading to Boost >= 1.90
-      (fetchpatch {
-        name = "Reduce-dependency-on-Boost.TypeTraits-now-that-C-11-.patch";
-        url = "https://github.com/boostorg/lexical_cast/commit/8fc8a19931c8cb452400af907959fdacbbdd8ec1.patch";
-        relative = "include";
-        hash = "sha256-OO39ejR+I5ufjqinrMJ6HgjTE7Ph+XBu50PqcIKaIQo=";
-      })
-    ];
+  boost' = boost191.override {
     enablePython = true;
     inherit python;
   };
