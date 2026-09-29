From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] avahi: allow disabling glib
Date: Tue, 29 Sep 2026 03:07:39 +0000
Message-ID: <568093.patch.b1e227d3d4f0@nixpkgs.nixlore.dev>
In-Reply-To: <568093@nixpkgs.nixlore.dev>
References: <568093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568093/commits/b1e227d3d4f07d775e261f5e56d50d80f1771bd6
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c9aad7f3d3adf48ca3d7ab7f539aec0638b27f0)
---
 pkgs/by-name/av/avahi/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index dc9b7fee4dc6..e8c1423e853d 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -17,6 +17,7 @@
   libevent,
   nixosTests,
   gtk3Support ? false,
+  glibSupport ? true,
   gtk3,
   qt5,
   qt5Support ? false,
@@ -194,15 +195,16 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     gettext
-    glib
     autoconf-archive
     autoreconfHook
+  ]
+  ++ lib.optionals glibSupport [
+    glib
   ];
 
   buildInputs = [
     libdaemon
     dbus
-    glib
     expat
     libiconv
     libevent
@@ -215,6 +217,9 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals qt5Support [
     qt5
+  ]
+  ++ lib.optionals glibSupport [
+    glib
   ];
 
   propagatedBuildInputs = lib.optionals withPython (
@@ -232,6 +237,8 @@ stdenv.mkDerivation rec {
     # Use non-deprecated path https://github.com/lathiat/avahi/pull/376
     "--with-dbus-sys=${placeholder "out"}/share/dbus-1/system.d"
     (lib.enableFeature gtk3Support "gtk3")
+    (lib.enableFeature glibSupport "glib")
+    (lib.enableFeature glibSupport "gobject")
     (lib.enableFeature qt5Support "qt5")
     (lib.enableFeature withPython "python")
     "--localstatedir=/var"
