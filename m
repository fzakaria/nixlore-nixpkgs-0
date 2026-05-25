From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appstream-glib: 0.8.2 -> 0.8.3
Date: Mon, 25 May 2026 03:29:45 +0000
Message-ID: <523863.patch.d475d2ef1b9f@nixpkgs.nixlore.dev>
In-Reply-To: <523863@nixpkgs.nixlore.dev>
References: <523863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523863/commits/d475d2ef1b9f6f7dce32439d93a87d699715da22
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hughsie/appstream-glib/compare/appstream_glib_0_8_2...appstream_glib_0_8_3

Changelog: https://github.com/hughsie/appstream-glib/blob/appstream_glib_0_8_3/NEWS
---
 pkgs/by-name/ap/appstream-glib/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index 150706a13108..0fa34f27c4fe 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -26,7 +26,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "appstream-glib";
-  version = "0.8.2";
+  version = "0.8.3";
 
   outputs = [
     "out"
@@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "hughsie";
     repo = "appstream-glib";
-    rev = "${lib.replaceStrings [ "-" ] [ "_" ] pname}_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-3QFiOJ38talA0GGL++n+DaA/AN7l4LOZQ7BJV6o8ius=";
+    tag = "appstream_glib_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-GjXrYV+EBduhG88LaxQWICKuUDJeeotcZgqgaG0/dqo=";
   };
 
   nativeBuildInputs = [
@@ -81,7 +81,6 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Drpm=false"
-    "-Dstemmer=false"
     "-Ddep11=false"
   ];
 
@@ -92,6 +91,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    changelog = "https://github.com/hughsie/appstream-glib/blob/${src.tag}/NEWS";
     description = "Objects and helper methods to read and write AppStream metadata";
     homepage = "https://people.freedesktop.org/~hughsient/appstream-glib/";
     license = lib.licenses.lgpl2Plus;
