From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cpupower-gui: enable strictDeps and __structuredAttrs
Date: Fri, 21 Aug 2026 11:55:21 +0000
Message-ID: <555034.patch.f48139c7d1c0@nixpkgs.nixlore.dev>
In-Reply-To: <555034@nixpkgs.nixlore.dev>
References: <555034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555034/commits/f48139c7d1c01791007ef076cb2b01c99675235f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpupower-gui/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cp/cpupower-gui/package.nix b/pkgs/by-name/cp/cpupower-gui/package.nix
index b823fdb21359..65a32ad9288c 100644
--- a/pkgs/by-name/cp/cpupower-gui/package.nix
+++ b/pkgs/by-name/cp/cpupower-gui/package.nix
@@ -13,6 +13,7 @@
   libappindicator,
   libhandy,
   meson,
+  ninja,
   pkg-config,
   wrapGAppsHook3,
 }:
@@ -45,6 +46,9 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     appstream-glib
     desktop-file-utils # needed for update-desktop-database
@@ -53,24 +57,20 @@ python3Packages.buildPythonApplication rec {
     gobject-introspection # need for gtk namespace to be available
     hicolor-icon-theme # needed for postinstall script
     meson
-    python3Packages.ninja # TODO: maybe swap out for the non-python package
+    ninja
     pkg-config
     wrapGAppsHook3
-    python3Packages.dbus-python
-    libappindicator
-    python3Packages.pygobject3
-    python3Packages.pyxdg
   ];
 
   buildInputs = [
     glib
     gtk3
+    libappindicator
     libhandy
   ];
 
   propagatedBuildInputs = [
     python3Packages.dbus-python
-    libappindicator
     python3Packages.pygobject3
     python3Packages.pyxdg
   ];
@@ -83,13 +83,14 @@ python3Packages.buildPythonApplication rec {
     patchShebangs build-aux/meson/postinstall.py
   '';
 
-  strictDeps = false;
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   postFixup = ''
-    wrapPythonProgramsIn $out/lib "$out $propagatedBuildInputs"
+    wrapPythonProgramsIn $out/lib "$out"
   '';
 
   meta = {
