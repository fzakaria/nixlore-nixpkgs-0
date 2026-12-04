From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "treewide: rely upon multiple-outputs.sh for putting devdoc files"
Date: Fri, 04 Dec 2026 21:10:01 +0000
Message-ID: <597658.patch.3d1e32181110@nixpkgs.nixlore.dev>
In-Reply-To: <597658@nixpkgs.nixlore.dev>
References: <597658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597658/commits/3d1e321811107d104a09540c920363ccf3ca6721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4bd5f7833f984d139f5de73e1c3f5b155a6f5dc4.
---
 pkgs/applications/graphics/gimp/default.nix   |  5 +++++
 pkgs/by-name/ba/babl/package.nix              |  5 +++++
 pkgs/by-name/de/devhelp/package.nix           |  5 +++++
 pkgs/by-name/eo/eog/package.nix               |  5 +++++
 pkgs/by-name/ev/evince/package.nix            |  5 +++++
 pkgs/by-name/fw/fwupd/package.nix             |  3 +++
 pkgs/by-name/gc/gcr_3/package.nix             |  5 +++++
 pkgs/by-name/gc/gcr_4/package.nix             |  5 +++++
 pkgs/by-name/gd/gdk-pixbuf/package.nix        |  5 +++++
 pkgs/by-name/ge/gegl/package.nix              |  5 +++++
 pkgs/by-name/gh/ghex/package.nix              |  5 +++++
 pkgs/by-name/gl/glib/package.nix              |  3 +++
 pkgs/by-name/gn/gnome-builder/package.nix     |  5 +++++
 .../gn/gnome-online-accounts/package.nix      |  5 +++++
 pkgs/by-name/gn/gnome-shell/package.nix       |  3 +++
 pkgs/by-name/gs/gssdp_1_6/package.nix         |  9 +++++++++
 pkgs/by-name/gt/gtk-vnc/package.nix           |  5 +++++
 pkgs/by-name/gt/gtk4/package.nix              | 19 ++++++++++++-------
 pkgs/by-name/gu/gupnp_1_6/package.nix         |  5 +++++
 pkgs/by-name/gu/gusb/package.nix              |  5 +++++
 pkgs/by-name/js/json-glib/package.nix         | 11 +++++++++++
 pkgs/by-name/js/jsonrpc-glib/package.nix      |  5 +++++
 pkgs/by-name/li/libadwaita/package.nix        |  3 +++
 pkgs/by-name/li/libdex/package.nix            |  5 +++++
 pkgs/by-name/li/libgflow/package.nix          |  5 +++++
 pkgs/by-name/li/libgtkflow3/package.nix       |  5 +++++
 pkgs/by-name/li/libgtkflow4/package.nix       |  5 +++++
 pkgs/by-name/li/libgweather/package.nix       |  5 +++++
 pkgs/by-name/li/libhandy/package.nix          |  5 +++++
 pkgs/by-name/li/libmanette/package.nix        |  5 +++++
 pkgs/by-name/li/libopenmpt/package.nix        |  4 ++++
 pkgs/by-name/li/libpanel/package.nix          |  5 +++++
 pkgs/by-name/li/libportal/package.nix         |  5 +++++
 pkgs/by-name/li/libproxy/package.nix          |  5 +++++
 pkgs/by-name/li/librest/package.nix           |  5 +++++
 pkgs/by-name/li/librsvg/package.nix           |  5 +++++
 pkgs/by-name/li/libsecret/package.nix         |  5 +++++
 pkgs/by-name/li/libshumate/package.nix        |  5 +++++
 pkgs/by-name/li/libsoup_3/package.nix         |  5 +++++
 pkgs/by-name/li/libspelling/package.nix       |  5 +++++
 pkgs/by-name/na/nautilus/package.nix          |  5 +++++
 pkgs/by-name/pa/pango/package.nix             |  5 +++++
 pkgs/by-name/pa/papers/package.nix            |  5 +++++
 pkgs/by-name/te/template-glib/package.nix     |  5 +++++
 pkgs/by-name/ti/tinysparql/package.nix        |  5 +++++
 pkgs/by-name/vi/vips/package.nix              |  4 ++++
 pkgs/by-name/vt/vte/package.nix               |  5 +++++
 pkgs/by-name/we/webkitgtk_6_0/package.nix     |  5 +++++
 .../libraries/gtksourceview/5.x.nix           |  5 +++++
 .../kde-frameworks/kdoctools/default.nix      |  1 +
 pkgs/development/libraries/libpeas/2.x.nix    |  5 +++++
 .../development/libraries/libpeas/default.nix |  5 +++++
 52 files changed, 263 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 5d2105ebb466..e7553dda0610 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -317,6 +317,11 @@ stdenv.mkDerivation (finalAttrs: {
     --suffix XDG_DATA_DIRS : "${adwaita-icon-theme}/share")
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     # The declarations for `gimp-with-plugins` wrapper,
     # used for determining plug-in installation paths
diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index 5ab277aec8e8..bc1e665d92ee 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -59,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Denable-gir=true"
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/by-name/de/devhelp/package.nix b/pkgs/by-name/de/devhelp/package.nix
index 422ef91c4c45..0bb0866b4d50 100644
--- a/pkgs/by-name/de/devhelp/package.nix
+++ b/pkgs/by-name/de/devhelp/package.nix
@@ -69,6 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput share/doc/devhelp-3 "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "devhelp";
diff --git a/pkgs/by-name/eo/eog/package.nix b/pkgs/by-name/eo/eog/package.nix
index 9a3c726204b9..74a186b0cd3a 100644
--- a/pkgs/by-name/eo/eog/package.nix
+++ b/pkgs/by-name/eo/eog/package.nix
@@ -111,6 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "eog";
diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index b8832983be19..c872e89eadce 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -136,6 +136,11 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "evince";
diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 0e309c6b20d0..e7d23fb56b9c 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -308,6 +308,9 @@ stdenv.mkDerivation (finalAttrs: {
         wrapGApp "$file"
       fi
     done
+
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
     moveToOutput "etc/doc" "$devdoc"
   '';
 
diff --git a/pkgs/by-name/gc/gcr_3/package.nix b/pkgs/by-name/gc/gcr_3/package.nix
index 8aef1f5a6e00..724064dc8983 100644
--- a/pkgs/by-name/gc/gcr_3/package.nix
+++ b/pkgs/by-name/gc/gcr_3/package.nix
@@ -105,6 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace meson_post_install.py --replace ".so" "${stdenv.hostPlatform.extensions.sharedLibrary}"
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "gcr_3";
diff --git a/pkgs/by-name/gc/gcr_4/package.nix b/pkgs/by-name/gc/gcr_4/package.nix
index 39f55c6db5c8..a9c67ba19438 100644
--- a/pkgs/by-name/gc/gcr_4/package.nix
+++ b/pkgs/by-name/gc/gcr_4/package.nix
@@ -107,6 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs gcr/fixtures/
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "gcr_4";
diff --git a/pkgs/by-name/gd/gdk-pixbuf/package.nix b/pkgs/by-name/gd/gdk-pixbuf/package.nix
index aa6a03bb5dfe..e29d8fb429ed 100644
--- a/pkgs/by-name/gd/gdk-pixbuf/package.nix
+++ b/pkgs/by-name/gd/gdk-pixbuf/package.nix
@@ -139,6 +139,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  postFixup = lib.optionalString withIntrospection ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   # The tests take an excessive amount of time (> 1.5 hours) and memory (> 6 GB).
   inherit doCheck;
 
diff --git a/pkgs/by-name/ge/gegl/package.nix b/pkgs/by-name/ge/gegl/package.nix
index 759fa82bf165..033179015bbb 100644
--- a/pkgs/by-name/ge/gegl/package.nix
+++ b/pkgs/by-name/ge/gegl/package.nix
@@ -117,6 +117,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tests/ff-load-save/tests_ff_load_save.sh tests/opencl/opencl_test.sh tools/xml_insert.sh
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   # tests fail to connect to the com.apple.fonts daemon in sandboxed mode
   doCheck = !stdenv.hostPlatform.isDarwin;
 
diff --git a/pkgs/by-name/gh/ghex/package.nix b/pkgs/by-name/gh/ghex/package.nix
index 9e820fafc02a..b060d9b1b31d 100644
--- a/pkgs/by-name/gh/ghex/package.nix
+++ b/pkgs/by-name/gh/ghex/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dmmap-buffer-backend=false"
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "ghex";
diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 2b48e48bfe95..703d4c6abb46 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -309,6 +309,9 @@ stdenv.mkDerivation (finalAttrs: {
     for i in $dev/bin/*; do
       moveToOutput "share/man/man1/''${i##*/}.1.*" "$dev"
     done
+
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
   '';
 
   # Conditional necessary to break infinite recursion with passthru.tests
diff --git a/pkgs/by-name/gn/gnome-builder/package.nix b/pkgs/by-name/gn/gnome-builder/package.nix
index 9fadfdbe3d8a..a6430ac9dc80 100644
--- a/pkgs/by-name/gn/gnome-builder/package.nix
+++ b/pkgs/by-name/gn/gnome-builder/package.nix
@@ -167,6 +167,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput share/doc/libide "$devdoc"
+  '';
+
   passthru.updateScript = gnome.updateScript {
     packageName = "gnome-builder";
   };
diff --git a/pkgs/by-name/gn/gnome-online-accounts/package.nix b/pkgs/by-name/gn/gnome-online-accounts/package.nix
index bd5d1101f491..f30a4e5074c3 100644
--- a/pkgs/by-name/gn/gnome-online-accounts/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts/package.nix
@@ -88,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     keyutils
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   separateDebugInfo = true;
 
   passthru = {
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index f74b49519434..c7c76bbde594 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -239,6 +239,9 @@ stdenv.mkDerivation (finalAttrs: {
     for svc in org.gnome.ScreenSaver org.gnome.Shell.Extensions org.gnome.Shell.Notifications org.gnome.Shell.Screencast; do
       wrapGApp $out/share/gnome-shell/$svc
     done
+
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
   '';
 
   separateDebugInfo = true;
diff --git a/pkgs/by-name/gs/gssdp_1_6/package.nix b/pkgs/by-name/gs/gssdp_1_6/package.nix
index 9563a91f5789..13627a19cfe7 100644
--- a/pkgs/by-name/gs/gssdp_1_6/package.nix
+++ b/pkgs/by-name/gs/gssdp_1_6/package.nix
@@ -71,6 +71,15 @@ stdenv.mkDerivation (finalAttrs: {
   # On Darwin: Failed to bind socket, Operation not permitted
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  postFixup = lib.optionalString withIntrospection ''
+    # Move developer documentation to devdoc output.
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
+      | while IFS= read -r -d ''' file; do
+        moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
+    done
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "gssdp_1_6";
diff --git a/pkgs/by-name/gt/gtk-vnc/package.nix b/pkgs/by-name/gt/gtk-vnc/package.nix
index 9cefae673516..1225758ddcdb 100644
--- a/pkgs/by-name/gt/gtk-vnc/package.nix
+++ b/pkgs/by-name/gt/gtk-vnc/package.nix
@@ -71,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dpulseaudio=disabled"
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gtk-vnc";
diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index 884d42ab71af..de84e7601427 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -251,14 +251,19 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # Wrap demos
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    demos=(gtk4-demo gtk4-demo-application gtk4-widget-factory)
+  postFixup =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      demos=(gtk4-demo gtk4-demo-application gtk4-widget-factory)
 
-    for program in ''${demos[@]}; do
-      wrapProgram $dev/bin/$program \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}"
-    done
-  '';
+      for program in ''${demos[@]}; do
+        wrapProgram $dev/bin/$program \
+          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}"
+      done
+    ''
+    + lib.optionalString x11Support ''
+      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+      moveToOutput "share/doc" "$devdoc"
+    '';
 
   passthru = {
     updateScript = gnome.updateScript {
diff --git a/pkgs/by-name/gu/gupnp_1_6/package.nix b/pkgs/by-name/gu/gupnp_1_6/package.nix
index 9bd320ecd25e..357eff882818 100644
--- a/pkgs/by-name/gu/gupnp_1_6/package.nix
+++ b/pkgs/by-name/gu/gupnp_1_6/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
   # On Darwin: Failed to bind socket, Operation not permitted
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "gupnp_1_6";
diff --git a/pkgs/by-name/gu/gusb/package.nix b/pkgs/by-name/gu/gusb/package.nix
index 779dd5508bd7..b01a48e2c96a 100644
--- a/pkgs/by-name/gu/gusb/package.nix
+++ b/pkgs/by-name/gu/gusb/package.nix
@@ -90,6 +90,11 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # tests try to access USB
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   meta = {
     description = "GLib libusb wrapper";
     mainProgram = "gusbcmd";
diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
index 94c86f12b98a..f16edbd4b11c 100644
--- a/pkgs/by-name/js/json-glib/package.nix
+++ b/pkgs/by-name/js/json-glib/package.nix
@@ -81,6 +81,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  postFixup = ''
+    # Move developer documentation to devdoc output.
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    if [[ -d "$out/share/doc" ]]; then
+        find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
+          | while IFS= read -r -d ''' file; do
+            moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
+        done
+    fi
+  '';
+
   passthru = {
     tests = {
       installedTests = nixosTests.installed-tests.json-glib;
diff --git a/pkgs/by-name/js/jsonrpc-glib/package.nix b/pkgs/by-name/js/jsonrpc-glib/package.nix
index 83a93b0700f6..ab7c50733764 100644
--- a/pkgs/by-name/js/jsonrpc-glib/package.nix
+++ b/pkgs/by-name/js/jsonrpc-glib/package.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation rec {
   # https://gitlab.gnome.org/GNOME/jsonrpc-glib/issues/2
   doCheck = false;
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index 9295cece8ce3..b6c6f5f3bfda 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -108,6 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+
     # Put all resources related to demo app into devdoc output.
     for d in applications icons metainfo; do
       moveToOutput "share/$d" "$devdoc"
diff --git a/pkgs/by-name/li/libdex/package.nix b/pkgs/by-name/li/libdex/package.nix
index b99fcef1f054..85d0f66a8c6a 100644
--- a/pkgs/by-name/li/libdex/package.nix
+++ b/pkgs/by-name/li/libdex/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
       "'test-dbus': {'extra-sources': dbus_foo, 'disable': true, 'is_parallel': false},"
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru.updateScript = gnome.updateScript {
     packageName = "libdex";
     versionPolicy = "odd-unstable";
diff --git a/pkgs/by-name/li/libgflow/package.nix b/pkgs/by-name/li/libgflow/package.nix
index 280c33b790ea..7e5794c3b486 100644
--- a/pkgs/by-name/li/libgflow/package.nix
+++ b/pkgs/by-name/li/libgflow/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   mesonFlags = [
     "-Denable_valadoc=true"
     "-Denable_gtk3=false"
diff --git a/pkgs/by-name/li/libgtkflow3/package.nix b/pkgs/by-name/li/libgtkflow3/package.nix
index 3ce600ec37f5..cfbef278ae9e 100644
--- a/pkgs/by-name/li/libgtkflow3/package.nix
+++ b/pkgs/by-name/li/libgtkflow3/package.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     libgflow
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   mesonFlags = [
     "-Denable_valadoc=true"
     "-Denable_gtk4=false"
diff --git a/pkgs/by-name/li/libgtkflow4/package.nix b/pkgs/by-name/li/libgtkflow4/package.nix
index 0547ef3d122f..32824b8ee92f 100644
--- a/pkgs/by-name/li/libgtkflow4/package.nix
+++ b/pkgs/by-name/li/libgtkflow4/package.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     libgflow
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   mesonFlags = [
     "-Denable_valadoc=true"
     "-Denable_gtk3=false"
diff --git a/pkgs/by-name/li/libgweather/package.nix b/pkgs/by-name/li/libgweather/package.nix
index ca3ebf7a259f..09b1c6a92035 100644
--- a/pkgs/by-name/li/libgweather/package.nix
+++ b/pkgs/by-name/li/libgweather/package.nix
@@ -97,6 +97,11 @@ stdenv.mkDerivation rec {
       "dependency('vapigen', native: true, required: enable_vala == 'true')"
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   strictDeps = true;
 
   passthru = {
diff --git a/pkgs/by-name/li/libhandy/package.nix b/pkgs/by-name/li/libhandy/package.nix
index 6eca95fce2a5..2df28beb12d1 100644
--- a/pkgs/by-name/li/libhandy/package.nix
+++ b/pkgs/by-name/li/libhandy/package.nix
@@ -120,6 +120,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libhandy";
diff --git a/pkgs/by-name/li/libmanette/package.nix b/pkgs/by-name/li/libmanette/package.nix
index dd5a52975b9a..1c68682d8c69 100644
--- a/pkgs/by-name/li/libmanette/package.nix
+++ b/pkgs/by-name/li/libmanette/package.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   strictDeps = true;
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libmanette";
diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 266b2b619003..4af1774969a1 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -56,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  postFixup = ''
+    moveToOutput share/doc $dev
+  '';
+
   passthru.updateScript = ./update.sh;
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/li/libpanel/package.nix b/pkgs/by-name/li/libpanel/package.nix
index 92ad62cad617..bb80c5dc4b6a 100644
--- a/pkgs/by-name/li/libpanel/package.nix
+++ b/pkgs/by-name/li/libpanel/package.nix
@@ -55,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "install-examples" true)
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libpanel";
diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
index 4034f865db5b..13e196e9910d 100644
--- a/pkgs/by-name/li/libportal/package.nix
+++ b/pkgs/by-name/li/libportal/package.nix
@@ -88,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "docs" (variant != "qt5")) # requires introspection=true
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   # we don't have any binaries
   dontWrapQtApps = true;
 
diff --git a/pkgs/by-name/li/libproxy/package.nix b/pkgs/by-name/li/libproxy/package.nix
index abac1a50b6a6..06dd57f395e1 100644
--- a/pkgs/by-name/li/libproxy/package.nix
+++ b/pkgs/by-name/li/libproxy/package.nix
@@ -102,6 +102,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     hardcodeGsettingsPatch = makeHardcodeGsettingsPatch {
       schemaIdToVariableMapping = {
diff --git a/pkgs/by-name/li/librest/package.nix b/pkgs/by-name/li/librest/package.nix
index c4fff74d7fe9..ea8ad63afad8 100644
--- a/pkgs/by-name/li/librest/package.nix
+++ b/pkgs/by-name/li/librest/package.nix
@@ -54,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dca_certificates_path=/etc/ssl/certs/ca-certificates.crt"
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   separateDebugInfo = true;
 
   passthru = {
diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index ef945dd4f8dd..0dc488a1178c 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -176,6 +176,11 @@ stdenv.mkDerivation (finalAttrs: {
         --zsh <(${emulator} $out/bin/rsvg-convert --completion zsh)
     '';
 
+  postFixup = lib.optionalString withIntrospection ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript =
       let
diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 6391c7ad3fe3..c21d84bebbc2 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -187,6 +187,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm "$out/lib/libmock-service.so"
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libsecret";
diff --git a/pkgs/by-name/li/libshumate/package.nix b/pkgs/by-name/li/libshumate/package.nix
index 6a005309c0c5..1cf4ebb2eb68 100644
--- a/pkgs/by-name/li/libshumate/package.nix
+++ b/pkgs/by-name/li/libshumate/package.nix
@@ -84,6 +84,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput share/doc/libshumate-1.0 "$devdoc"
+  '';
+
   strictDeps = true;
 
   passthru = {
diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
index 33119e6fb9fe..b1b357dc7f9b 100644
--- a/pkgs/by-name/li/libsoup_3/package.nix
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -109,6 +109,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs libsoup/
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "libsoup_3";
diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
index 878079689379..038d30450cfa 100644
--- a/pkgs/by-name/li/libspelling/package.nix
+++ b/pkgs/by-name/li/libspelling/package.nix
@@ -55,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     gtksourceview5
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru.updateScript = gnome.updateScript {
     packageName = "libspelling";
   };
diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index a64ac2d01fd8..aee80e18b6e7 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -139,6 +139,11 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "nautilus";
diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index c08eaa27c0ef..082cea9763f5 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -111,6 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # test-font: FAIL
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "pango";
diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index aa2d3c53639c..77570ce478a1 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -133,6 +133,11 @@ stdenv.mkDerivation (finalAttrs: {
     install_name_tool -add_rpath "$out/lib" "$out/bin/papers"
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript =
       let
diff --git a/pkgs/by-name/te/template-glib/package.nix b/pkgs/by-name/te/template-glib/package.nix
index 8901df390db1..a664b37b754e 100644
--- a/pkgs/by-name/te/template-glib/package.nix
+++ b/pkgs/by-name/te/template-glib/package.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput share/doc/template-glib-1.0 "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "template-glib";
diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index f070add7248b..685b3093df3a 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -157,6 +157,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/lib
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript { packageName = finalAttrs.pname; };
     tests.pkg-config = testers.hasPkgConfigModules {
diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index f4e86c990942..7d1513605993 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -142,6 +142,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withDevDoc (lib.mesonBool "docs" true)
   ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
 
+  postFixup = ''
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index 142584dc7814..83d610078ce5 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -132,6 +132,11 @@ stdenv.mkDerivation (finalAttrs: {
       src/modes.py
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "vte";
diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index d9cbf49af158..e248510e3843 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -259,6 +259,11 @@ clangStdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   requiredSystemFeatures = [ "big-parallel" ];
 
   passthru = {
diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
index 152353f42183..51dd10e7ebc7 100644
--- a/pkgs/development/libraries/gtksourceview/5.x.nix
+++ b/pkgs/development/libraries/gtksourceview/5.x.nix
@@ -102,6 +102,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gtksourceview";
diff --git a/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix b/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
index c12270b63d7d..fd708d7d735a 100644
--- a/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
@@ -54,6 +54,7 @@ mkDerivation {
     "-DDocBookXSL_DIR=${docbook_xsl_ns}/xml/xsl/docbook"
   ];
   postFixup = ''
+    moveToOutput "share/doc" "$dev"
     moveToOutput "share/man" "$dev"
   '';
 }
diff --git a/pkgs/development/libraries/libpeas/2.x.nix b/pkgs/development/libraries/libpeas/2.x.nix
index 286b336b4597..71334d52ec95 100644
--- a/pkgs/development/libraries/libpeas/2.x.nix
+++ b/pkgs/development/libraries/libpeas/2.x.nix
@@ -96,6 +96,11 @@ stdenv.mkDerivation rec {
         "run_command('${stdenv.hostPlatform.emulator buildPackages}', [lua_prg, "
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "libpeas2";
diff --git a/pkgs/development/libraries/libpeas/default.nix b/pkgs/development/libraries/libpeas/default.nix
index 1d2c3c1f7bdb..903e09aacf08 100644
--- a/pkgs/development/libraries/libpeas/default.nix
+++ b/pkgs/development/libraries/libpeas/default.nix
@@ -72,6 +72,11 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libpeas";
