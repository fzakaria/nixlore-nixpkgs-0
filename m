From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_04/11]_grilo-plugins:_0.3.16_=E2=86=92_0.3.18?=
Date: Sun, 24 Aug 2025 15:39:27 +0000
Message-ID: <436507.patch.c85b688b0ed2@nixpkgs.nixlore.dev>
In-Reply-To: <436507@nixpkgs.nixlore.dev>
References: <436507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436507/commits/c85b688b0ed2d9acf33949e3a5a204bc610286d6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/grilo-plugins/-/compare/grilo-plugins-0.3.16...grilo-plugins-0.3.18
---
 pkgs/by-name/gr/grilo-plugins/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grilo-plugins/package.nix b/pkgs/by-name/gr/grilo-plugins/package.nix
index 0fd9b87e021f..750662baef97 100644
--- a/pkgs/by-name/gr/grilo-plugins/package.nix
+++ b/pkgs/by-name/gr/grilo-plugins/package.nix
@@ -9,10 +9,12 @@
   gettext,
   gperf,
   glib,
+  localsearch,
   sqlite,
   libarchive,
   libdmapsharing,
   libsoup_3,
+  librest_1_0,
   gnome,
   libxml2,
   lua5_4,
@@ -33,11 +35,11 @@
 
 stdenv.mkDerivation rec {
   pname = "grilo-plugins";
-  version = "0.3.16";
+  version = "0.3.18";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "/m9Nvlhsa4uiQGOU4gLyLQCdZCqW6zpU8y9qIdCEzcs=";
+    sha256 = "jjznTucXw8Mi0MsPjfJrsJFAKKXQFuKAVf+0nMmkbF4=";
   };
 
   patches = [
@@ -74,6 +76,7 @@ stdenv.mkDerivation rec {
     itstool
     gperf # for lua-factory
     glib # glib-compile-resources
+    localsearch
   ];
 
   buildInputs = [
@@ -88,6 +91,7 @@ stdenv.mkDerivation rec {
     libarchive
     libdmapsharing
     libsoup_3
+    librest_1_0
     gmime
     gom
     json-glib
