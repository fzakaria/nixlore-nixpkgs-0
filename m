From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nocturne: clean up dependencies for version 1.2.1
Date: Fri, 29 May 2026 16:02:57 +0000
Message-ID: <525632.patch.c36dd131bfec@nixpkgs.nixlore.dev>
In-Reply-To: <525632@nixpkgs.nixlore.dev>
References: <525632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525632/commits/c36dd131bfec1df6e46fbf267d7a6bf060356a7e
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/nocturne/disable-navidrome-setup.patch      | 14 ++++++++++++++
 pkgs/by-name/no/nocturne/package.nix               |  9 +++++----
 2 files changed, 19 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/no/nocturne/disable-navidrome-setup.patch

diff --git a/pkgs/by-name/no/nocturne/disable-navidrome-setup.patch b/pkgs/by-name/no/nocturne/disable-navidrome-setup.patch
new file mode 100644
index 000000000000..cb21fa39db22
--- /dev/null
+++ b/pkgs/by-name/no/nocturne/disable-navidrome-setup.patch
@@ -0,0 +1,14 @@
+--- a/src/integrations/navidrome.py
++++ b/src/integrations/navidrome.py
+@@ -556,11 +556,6 @@
+     process = None
+ 
+     def check_if_ready(self, row) -> bool:
+-        if get_navidrome_path():
+-            return True
+-        else:
+-            row.get_root().main_stack.set_visible_child_name('setup')
+-            row.get_root().main_stack.get_child_by_name('setup').set_integration(self)
+         return False
+ 
+     def start_instance(self) -> bool:
diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index b61300697859..a531a0daa18a 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -12,7 +12,6 @@
   glib,
   glib-networking,
   pkg-config,
-  cmake,
   gtk4,
   python3,
   python3Packages,
@@ -50,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     appstream
     glib
     pkg-config
-    cmake
     gtk4
     python3
   ];
@@ -64,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
   ];
 
   pythonDependencies = [
@@ -73,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.syncedlyrics
     python3Packages.pycairo
     python3Packages.colorthief
-    python3Packages.favicon
     python3Packages.mpris-server
     python3Packages.pillow
   ];
@@ -85,8 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  # avoid installing Navidrome at runtime if not available, incompatible with the nix store
+  patches = [ ./disable-navidrome-setup.patch ];
+
   meta = {
-    description = "Adwaita Music Player and Library Manager";
+    description = "Adwaita music player for OpenSubsonic servers like Navidrome";
     homepage = "https://jeffser.com/nocturne/";
     changelog = "https://github.com/Jeffser/Nocturne/releases";
     license = lib.licenses.gpl3Plus;
