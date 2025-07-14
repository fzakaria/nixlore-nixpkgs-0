From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidjson: unstable-2024-04-09 -> 1.1.0-unstable-2025-02-05
Date: Mon, 14 Jul 2025 18:42:17 +0000
Message-ID: <425179.patch.c5e9cbbc8efc@nixpkgs.nixlore.dev>
In-Reply-To: <425179@nixpkgs.nixlore.dev>
References: <425179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425179/commits/c5e9cbbc8efcfb27ab494f9e8178b292c0f201ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Tencent/rapidjson/compare/ab1842a2dae061284c0a62dca1cc6d5e7e37e346..24b5e7a8b27f42fa16b96fc70aade9106cf7102f
---
 pkgs/by-name/ra/rapidjson/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 887beaa63051..b2cea36a49f1 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -6,12 +6,13 @@
   doxygen,
   graphviz,
   gtest,
+  unstableGitUpdater,
   valgrind,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidjson";
-  version = "unstable-2024-04-09";
+  version = "1.1.0-unstable-2025-02-05";
 
   outputs = [
     "out"
@@ -21,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Tencent";
     repo = "rapidjson";
-    rev = "ab1842a2dae061284c0a62dca1cc6d5e7e37e346";
-    hash = "sha256-kAGVJfDHEUV2qNR1LpnWq3XKBJy4hD3Swh6LX5shJpM=";
+    rev = "24b5e7a8b27f42fa16b96fc70aade9106cf7102f";
+    hash = "sha256-oHHLYRDMb7Y/k0CwsdsxPC5lglr2IChQi0AiOMiFn78=";
   };
 
   patches = [
@@ -74,6 +75,12 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
   ];
 
+  passthru = {
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
+    };
+  };
+
   meta = {
     description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
     homepage = "http://rapidjson.org/";
