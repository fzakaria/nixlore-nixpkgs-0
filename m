From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] libdex: 1.1.0 -> 1.2.beta
Date: Thu, 03 Sep 2026 11:49:20 +0000
Message-ID: <559510.patch.1b1731413f93@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/1b1731413f935a71f3a2700bc29d61b9efae20aa
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libdex/-/compare/1.1.0...1.2.beta
---
 pkgs/by-name/li/libdex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libdex/package.nix b/pkgs/by-name/li/libdex/package.nix
index ad6f4543be9b..1743a1ef66e8 100644
--- a/pkgs/by-name/li/libdex/package.nix
+++ b/pkgs/by-name/li/libdex/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdex";
-  version = "1.1.0";
+  version = "1.2.beta";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libdex/${lib.versions.majorMinor finalAttrs.version}/libdex-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qeBMir7gHJp88RSMW3qma6N37+avbYOAHU/RqlUhmqo=";
+    hash = "sha256-I/i4w75qNfgM97I/gfR/IBGXObtem09Vul7F2dJxixk=";
   };
 
   nativeBuildInputs = [
@@ -53,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   # test-dbus tries to access /etc/machine-id
   postPatch = ''
     substituteInPlace "testsuite/meson.build" --replace-fail \
-      "'test-dbus': {'extra-sources': dbus_foo, 'disable': not have_gdbus_codegen}," \
-      "'test-dbus': {'extra-sources': dbus_foo, 'disable': true},"
+      "'test-dbus': {'extra-sources': dbus_foo, 'disable': not have_gdbus_codegen, 'is_parallel': false}," \
+      "'test-dbus': {'extra-sources': dbus_foo, 'disable': true, 'is_parallel': false},"
   '';
 
   postFixup = ''
