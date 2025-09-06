From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_041/100]_libpeas2:_2.0.7_=E2=86=92_2.1.0?=
Date: Sat, 06 Sep 2025 17:35:05 +0000
Message-ID: <440720.patch.dd229d70a24d@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/dd229d70a24da826ec3e0611a072bd610a9ca092
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libpeas/-/compare/2.0.7...2.1.0

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libpeas/2.x.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libpeas/2.x.nix b/pkgs/development/libraries/libpeas/2.x.nix
index 5ea842c86ce1..c34508bf8080 100644
--- a/pkgs/development/libraries/libpeas/2.x.nix
+++ b/pkgs/development/libraries/libpeas/2.x.nix
@@ -15,7 +15,7 @@
   glib,
   lua5_1,
   python3,
-  spidermonkey_128,
+  spidermonkey_140,
   gnome,
 }:
 
@@ -24,7 +24,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libpeas";
-  version = "2.0.7";
+  version = "2.1.0";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-HpqdaXYdIQnv9bfBHYyWtIZ8z6yiuSHt7UlAEZJ2nsk=";
+    hash = "sha256-DcWB9P4pdU+xFK3G9GoEIyAMER4IweWtCHGeVcQY3pc=";
   };
 
   patches = [
@@ -65,12 +65,12 @@ stdenv.mkDerivation rec {
     luaEnv
     python3
     python3.pkgs.pygobject3
-    spidermonkey_128
+    spidermonkey_140
   ];
 
   propagatedBuildInputs = [
     # Required by libpeas-2.pc
-    gobject-introspection
+    glib
   ];
 
   mesonFlags = [
