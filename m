From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_062/100]_libdex:_1.0.0_=E2=86=92_1.1.0?=
Date: Thu, 19 Mar 2026 11:26:46 +0000
Message-ID: <501286.patch.804ff994803d@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/804ff994803dc1925711fec9600d2d6131df959b
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libdex/-/compare/1.0.0...1.1.0
---
 pkgs/by-name/li/libdex/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdex/package.nix b/pkgs/by-name/li/libdex/package.nix
index aac7ef64c3b6..ad6f4543be9b 100644
--- a/pkgs/by-name/li/libdex/package.nix
+++ b/pkgs/by-name/li/libdex/package.nix
@@ -11,11 +11,12 @@
   glib,
   liburing,
   gnome,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdex";
-  version = "1.0.0";
+  version = "1.1.0";
 
   outputs = [
     "out"
@@ -25,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libdex/${lib.versions.majorMinor finalAttrs.version}/libdex-${finalAttrs.version}.tar.xz";
-    hash = "sha256-e49cXbN5bhThLhBCLiNWdmuoMLkoFf7nC7yGe1sgf10=";
+    hash = "sha256-qeBMir7gHJp88RSMW3qma6N37+avbYOAHU/RqlUhmqo=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     vala
+    python3
   ];
 
   buildInputs = [
@@ -48,6 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # test-dbus tries to access /etc/machine-id
+  postPatch = ''
+    substituteInPlace "testsuite/meson.build" --replace-fail \
+      "'test-dbus': {'extra-sources': dbus_foo, 'disable': not have_gdbus_codegen}," \
+      "'test-dbus': {'extra-sources': dbus_foo, 'disable': true},"
+  '';
+
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
