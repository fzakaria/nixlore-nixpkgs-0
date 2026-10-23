From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] pngtools: 0-unstable-2022-03-14 -> 1.3
Date: Fri, 23 Oct 2026 15:32:28 +0000
Message-ID: <577920.patch.de779802a861@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/de779802a86147c48cd997882f71b7645011138e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- built on `x86_84-linux` and `aarch64-linux`
- removed `libpng12` pin
- build docs (needed some tweaks to work correctly)
- use final attrs and fetch a tag from github
---
 pkgs/by-name/pn/pngtools/package.nix | 33 ++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pn/pngtools/package.nix b/pkgs/by-name/pn/pngtools/package.nix
index 308343c91daa..82a809baa5a8 100644
--- a/pkgs/by-name/pn/pngtools/package.nix
+++ b/pkgs/by-name/pn/pngtools/package.nix
@@ -1,22 +1,41 @@
 {
   lib,
   stdenv,
-  libpng12,
+  libpng,
+  autoreconfHook,
+  docbook2x,
+  docbook_sgml_dtd_45,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pngtools";
-  version = "0-unstable-2022-03-14";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "mikalstill";
     repo = "pngtools";
-    rev = "1ccca3a0f3f6882661bbafbfb62feb774ca195d1";
-    sha256 = "sha256-W1XofOVTyfA7IbxOnTkWdOOZ00gZ4e0GOYl7nMtLIJk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2V4er/33z3rII8HdnVgaggG0aZjWlFgsRuBWzhvL8cE=";
   };
 
-  buildInputs = [ libpng12 ];
+  # we have docbook dtd 4.5 packaged, but not 4.4. 4.5 seems to work good enough.
+  postPatch = ''
+    substituteInPlace man/Makefile.am \
+      --replace-fail "docbook2man" "docbook2man --sgml"
+    sed -iE 's@DocBook V4.4@DocBook V4.5@g' man/*.sgml.in
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook2x
+  ];
+
+  env.SGML_CATALOG_FILES = lib.concatStringsSep ":" [
+    "${docbook_sgml_dtd_45}/sgml/dtd/docbook-4.5/docbook.cat"
+  ];
+
+  buildInputs = [ libpng ];
 
   meta = {
     homepage = "https://github.com/mikalstill/pngtools";
@@ -25,4 +44,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.all;
   };
-}
+})
