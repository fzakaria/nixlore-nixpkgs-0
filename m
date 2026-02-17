From: "Bastian Oppermann" <contact@bastian-oppermann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.gtk4-desktop-icons-ng-ding: use GTK4 schema for FileChooser
Date: Tue, 17 Feb 2026 14:07:50 +0000
Message-ID: <491400.patch.b9fe711145ea@nixpkgs.nixlore.dev>
In-Reply-To: <491400@nixpkgs.nixlore.dev>
References: <491400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491400/commits/b9fe711145ea03fdd91336b4b992481ed1c5f4d8
X-GitHub-Login: Bastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DING extension subprocess crashes in a loop because gnome-shell's
XDG_DATA_DIRS no longer includes GTK3 schema paths on NixOS 25.11. This
causes the lookup of org.gtk.Settings.FileChooser via
GioSSS.get_default() to return null, and the subsequent new
Gio.Settings({settings_schema: null}) throws.

Fixed by switching to the GTK4 equivalent
(org.gtk.gtk4.Settings.FileChooser) which is already available in
gnome-shell's environment.
---
 .../gtk4-ding_at_smedius.gitlab.com.patch     | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
index 7de9259d30dd..8653e5a061b5 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
@@ -1,5 +1,5 @@
 diff --git a/app/adw-ding.js b/app/adw-ding.js
-index 42cb878c..929ddce2 100755
+index 0515c64..ca27c42 100755
 --- a/app/adw-ding.js
 +++ b/app/adw-ding.js
 @@ -1,4 +1,4 @@
@@ -8,7 +8,7 @@ index 42cb878c..929ddce2 100755
  
  /* ADW-DING: Desktop Icons New Generation for GNOME Shell
   *
-@@ -535,7 +535,7 @@ const adWDingApp = GObject.registerClass(
+@@ -539,7 +539,7 @@ const adWDingApp = GObject.registerClass(
                  ]);
  
                  const updated = await GLib.spawn_command_line_async(
@@ -17,7 +17,7 @@ index 42cb878c..929ddce2 100755
                      '-q -t -f ' +
                      `${iconCachePath}`
                  );
-@@ -566,7 +566,7 @@ const adWDingApp = GObject.registerClass(
+@@ -570,7 +570,7 @@ const adWDingApp = GObject.registerClass(
                  // and we need to do it manually for the app to be
                  // available sooner
                  const updated = await GLib.spawn_command_line_async(
@@ -27,9 +27,18 @@ index 42cb878c..929ddce2 100755
                  );
  
 diff --git a/app/enums.js b/app/enums.js
-index 5434fa7a..e36d3670 100644
+index 658a206..eb31378 100644
 --- a/app/enums.js
 +++ b/app/enums.js
+@@ -121,7 +121,7 @@ export const DEFAULT_ATTRIBUTES = 'metadata::*,standard::*,access::*,time::modif
+ export const TERMINAL_SCHEMA = 'org.gnome.desktop.default-applications.terminal';
+ export const SCHEMA_NAUTILUS = 'org.gnome.nautilus.preferences';
+ export const SCHEMA_NAUTILUS_COMPRESSION = 'org.gnome.nautilus.compression';
+-export const SCHEMA_GTK = 'org.gtk.Settings.FileChooser';
++export const SCHEMA_GTK = 'org.gtk.gtk4.Settings.FileChooser';
+ export const SCHEMA = 'org.gnome.shell.extensions.gtk4-ding';
+ export const SCHEMA_MUTTER = 'org.gnome.mutter';
+ export const SCHEMA_GNOME_SETTINGS = 'org.gnome.desktop.interface';
 @@ -134,7 +134,8 @@ export const THUMBNAILS_DIR = '.cache/thumbnails';
  export const DND_HOVER_TIMEOUT = 1500; // In milliseconds
  export const DND_SHELL_HOVER_POLL = 200; // In milliseconds
@@ -41,7 +50,7 @@ index 5434fa7a..e36d3670 100644
  export const ZIP_CMD = 'zip';
  export const ZIP_CMD_OPTIONS = '-r';
 diff --git a/app/preferences.js b/app/preferences.js
-index 95ffe60b..75370403 100644
+index 575d26d..a376f36 100644
 --- a/app/preferences.js
 +++ b/app/preferences.js
 @@ -30,6 +30,7 @@ const Preferences = class {
@@ -71,10 +80,10 @@ index 95ffe60b..75370403 100644
          if (!compressionSchema) {
              this.nautilusCompression = null;
 diff --git a/dingManager.js b/dingManager.js
-index 7a0de9e3..bbc23704 100644
+index 9c18d5a..866c887 100644
 --- a/dingManager.js
 +++ b/dingManager.js
-@@ -482,7 +482,7 @@ const DingManager = class {
+@@ -494,7 +494,7 @@ const DingManager = class {
      async _doKillAllOldDesktopProcesses() {
          const procFolder = Gio.File.new_for_path('/proc');
          const processes = await FileUtils.enumerateDir(procFolder);
@@ -83,7 +92,7 @@ index 7a0de9e3..bbc23704 100644
              this.path,
              'app',
              'adw-ding.js',
-@@ -510,7 +510,7 @@ const DingManager = class {
+@@ -522,7 +522,7 @@ const DingManager = class {
  
                  if (contents.startsWith(thisPath)) {
                      let proc =
@@ -93,10 +102,10 @@ index 7a0de9e3..bbc23704 100644
                      proc.init(null);
                      console.log(`Killing old DING process ${filename}`);
 diff --git a/prefs.js b/prefs.js
-index 50430fa5..82fca2e3 100644
+index a6e36de..64aad80 100644
 --- a/prefs.js
 +++ b/prefs.js
-@@ -34,7 +34,8 @@ export default class dingPreferences extends ExtensionPreferences {
+@@ -38,7 +38,8 @@ export default class dingPreferences extends ExtensionPreferences {
          const schemaSource = GioSSS.get_default();
          const schemaGtk = schemaSource.lookup(Enums.SCHEMA_GTK, true);
          const gtkSettings = new Gio.Settings({settings_schema: schemaGtk});
