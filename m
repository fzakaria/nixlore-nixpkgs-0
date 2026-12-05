From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tecnoballz: 0.93.1 -> 0.93.1-unstable-2016-05-14
Date: Sat, 05 Dec 2026 10:47:38 +0000
Message-ID: <597884.patch.2b38d6d0e617@nixpkgs.nixlore.dev>
In-Reply-To: <597884@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884/commits/2b38d6d0e617a3ac9c09f960e44c3db13b4c555c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tecnoballz/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/te/tecnoballz/package.nix b/pkgs/by-name/te/tecnoballz/package.nix
index a8df434d8aa2..27f7422be651 100644
--- a/pkgs/by-name/te/tecnoballz/package.nix
+++ b/pkgs/by-name/te/tecnoballz/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoconf,
   automake,
   SDL,
@@ -9,15 +9,18 @@
   SDL_image,
   libmikmod,
   tinyxml,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tecnoballz";
-  version = "0.93.1";
+  version = "0.93.1-unstable-2016-05-14";
 
-  src = fetchurl {
-    url = "https://linux.tlk.fr/games/TecnoballZ/download/tecnoballz-${finalAttrs.version}.tgz";
-    sha256 = "sha256-WRW76e+/eXE/KwuyOjzTPFQnKwNznbIrUrz14fnvgug=";
+  src = fetchFromGitHub {
+    owner = "brunonymous";
+    repo = "tecnoballz";
+    rev = "921c5c0ef8e245d5f7cf87dce19d89167413abf1";
+    hash = "sha256-dzu/A5fYLrJ87Q4VlelZB8P0uzhMHQSNfwJxDjWPtxg=";
   };
 
   nativeBuildInputs = [
@@ -33,12 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     tinyxml
   ];
 
-  # Newer compilers introduced warnings
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace "-Werror" ""
-  '';
-
   preConfigure = ''
     ./bootstrap
   '';
@@ -51,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     "scoredir=$(TMPDIR)"
   ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     homepage = "https://linux.tlk.fr/games/TecnoballZ/";
     downloadPage = "https://linux.tlk.fr/games/TecnoballZ/download/";
