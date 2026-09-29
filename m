From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] pulseaudio: allow disabling glib
Date: Tue, 29 Sep 2026 02:58:08 +0000
Message-ID: <568091.patch.ea334cf6e6b8@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/ea334cf6e6b8258541e821889ab268debbb8c75f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d76e0c1f51d0e71632605a02f03a02f532dae43)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index a25d261b3a88..6aeb32f26f49 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -56,6 +56,13 @@
   bluetoothSupport ? stdenv.hostPlatform.isLinux,
   advancedBluetoothCodecs ? false,
 
+  glibSupport ? !stdenv.hostPlatform.isDarwin,
+  gsettingsSupport ?
+    glibSupport
+    && !libOnly
+    && stdenv.hostPlatform.isLinux
+    && stdenv.buildPlatform == stdenv.hostPlatform,
+
   remoteControlSupport ? false,
 
   zeroconfSupport ? false,
@@ -116,7 +123,7 @@ stdenv.mkDerivation rec {
     m4
     udevCheckHook
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ glib ]
+  ++ lib.optionals (!libOnly && glibSupport) [ glib ]
   # gstreamer plugin discovery requires wrapping
   ++ lib.optional (bluetoothSupport && advancedBluetoothCodecs) wrapGAppsHook3;
 
@@ -131,9 +138,11 @@ stdenv.mkDerivation rec {
     check
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    glib
     dbus
   ]
+  ++ lib.optionals glibSupport [
+    glib
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [
     libintl
   ]
@@ -192,10 +201,9 @@ stdenv.mkDerivation rec {
     (lib.mesonOption "database" "simple")
     (lib.mesonBool "doxygen" false)
     (lib.mesonEnable "elogind" false)
+    (lib.mesonEnable "glib" glibSupport)
     # gsettings does not support cross-compilation
-    (lib.mesonEnable "gsettings" (
-      stdenv.hostPlatform.isLinux && (stdenv.buildPlatform == stdenv.hostPlatform)
-    ))
+    (lib.mesonEnable "gsettings" gsettingsSupport)
     (lib.mesonEnable "gstreamer" false)
     (lib.mesonEnable "gtk" false)
     (lib.mesonEnable "jack" (jackaudioSupport && !libOnly))
@@ -225,7 +233,6 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.mesonEnable "consolekit" false)
     (lib.mesonEnable "dbus" false)
-    (lib.mesonEnable "glib" false)
     (lib.mesonEnable "oss-output" false)
   ];
 
@@ -252,7 +259,7 @@ stdenv.mkDerivation rec {
     '';
 
   preFixup =
-    lib.optionalString (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform == stdenv.buildPlatform)) ''
+    lib.optionalString gsettingsSupport ''
       wrapProgram $out/libexec/pulse/gsettings-helper \
        --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
        --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
