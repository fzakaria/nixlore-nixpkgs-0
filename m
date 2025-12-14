From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.graph-tool: fix build against Clang >= 21
Date: Sun, 14 Dec 2025 11:37:24 +0000
Message-ID: <470704.patch.d423f2da247b@nixpkgs.nixlore.dev>
In-Reply-To: <470704@nixpkgs.nixlore.dev>
References: <470704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470704/commits/d423f2da247b48a07422d298cb1fde07c28955eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b560bf6d1d4b1ae1cafd3310fa4b6f48e68b166f)
---
 .../python-modules/graph-tool/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 5dc014626300..533a927ac410 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -2,9 +2,10 @@
   buildPythonPackage,
   lib,
   fetchurl,
+  fetchpatch,
   stdenv,
 
-  boost,
+  boost189,
   cairomm,
   cgal,
   expat,
@@ -25,7 +26,17 @@
 }:
 
 let
-  boost' = boost.override {
+  boost' = boost189.override {
+    patches = [
+      # required to build against Clang >= 21 (https://github.com/boostorg/lexical_cast/pull/87)
+      # TODO: drop when upgrading to Boost >= 1.90
+      (fetchpatch {
+        name = "Reduce-dependency-on-Boost.TypeTraits-now-that-C-11-.patch";
+        url = "https://github.com/boostorg/lexical_cast/commit/8fc8a19931c8cb452400af907959fdacbbdd8ec1.patch";
+        relative = "include";
+        hash = "sha256-OO39ejR+I5ufjqinrMJ6HgjTE7Ph+XBu50PqcIKaIQo=";
+      })
+    ];
     enablePython = true;
     inherit python;
   };
