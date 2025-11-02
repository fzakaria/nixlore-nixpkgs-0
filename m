From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] budgie-desktop: Switch to libpeas-2
Date: Sun, 02 Nov 2025 20:05:56 +0000
Message-ID: <457894.patch.e88680add207@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/e88680add207a06fec978b3a10f086862ad20197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 pkgs/by-name/bu/budgie-desktop/package.nix   |  12 +-
 pkgs/by-name/bu/budgie-desktop/plugins.patch | 198 ++++---------------
 2 files changed, 40 insertions(+), 170 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index 78ab0acaa191..8e14de959279 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -9,6 +9,7 @@
   glib,
   gnome-desktop,
   gnome-settings-daemon,
+  gobject-introspection,
   graphene,
   gst_all_1,
   gtk-doc,
@@ -20,7 +21,7 @@
   libGL,
   libgudev,
   libnotify,
-  libpeas,
+  libpeas2,
   libpulseaudio,
   libuuid,
   libwacom,
@@ -47,14 +48,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-desktop";
-  version = "10.9.3";
+  version = "10.9.3-unstable-2025-09-13";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-desktop";
-    tag = "v${finalAttrs.version}";
+    rev = "68d5136613fa1b15d39cc67ada3085590ec162ae";
     fetchSubmodules = true;
-    hash = "sha256-hiDEsDV/meYMORZ4aSPD7UP28SQVcv6cM7N89fOZeT8=";
+    hash = "sha256-xqN06CGS4xyUwnJCsLplYzKtO/V8hDmb6UNJu/nhQHs=";
   };
 
   outputs = [
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook-xsl-nons
+    gobject-introspection
     gtk-doc
     intltool
     meson
@@ -113,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     # budgie-1.0.pc, budgie-raven-plugin-1.0.pc
-    libpeas
+    libpeas2
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/bu/budgie-desktop/plugins.patch b/pkgs/by-name/bu/budgie-desktop/plugins.patch
index 9fa40adaa5dc..f8d5ac40adfe 100644
--- a/pkgs/by-name/bu/budgie-desktop/plugins.patch
+++ b/pkgs/by-name/bu/budgie-desktop/plugins.patch
@@ -1,175 +1,45 @@
-diff --git a/meson.build b/meson.build
-index 6c6e473e..9b8fb73a 100644
---- a/meson.build
-+++ b/meson.build
-@@ -88,11 +88,6 @@ datadir = join_paths(prefix, get_option('datadir'))
- localedir = join_paths(prefix, get_option('localedir'))
- podir = join_paths(meson.source_root(), 'po')
+diff --git a/src/panel/plugin/plugin-manager.c b/src/panel/plugin/plugin-manager.c
+index 1f0d32d60..2f46cee6e 100644
+--- a/src/panel/plugin/plugin-manager.c
++++ b/src/panel/plugin/plugin-manager.c
+@@ -115,12 +115,26 @@ static void budgie_panel_plugin_manager_init(BudgiePanelPluginManager *self) {
+ 	}
  
--cdata.set_quoted('DATADIR', datadir)
--cdata.set_quoted('SYSCONFDIR', confdir)
--cdata.set_quoted('LOCALEDIR', localedir)
--cdata.set_quoted('PACKAGE_URL', 'https://buddiesofbudgie.org')
--
- # Handle i18n on the .desktop file
- # Originally stolem from TingPing:
- # https://github.com/vinszent/gnome-twitch/blob/master/data/meson.build
-@@ -111,23 +106,10 @@ cdata.set_quoted('MODULEDIR', plugin_libdir)
- cdata.set_quoted('MODULE_DATA_DIR', plugin_datadir)
- cdata.set_quoted('RAVEN_PLUGIN_LIBDIR', raven_plugin_libdir)
- cdata.set_quoted('RAVEN_PLUGIN_DATADIR', raven_plugin_datadir)
--
--if prefix == '/usr' or prefix == '/usr/local'
--    cdata.set('HAS_SECONDARY_PLUGIN_DIRS', true)
--
--    if prefix == '/usr'
--        secondary_libdir_root = join_paths(prefix, 'local', get_option('libdir'), meson.project_name())
--        secondary_datadir_root = join_paths(prefix, 'local', get_option('datadir'), meson.project_name())
--    else
--        secondary_libdir_root = join_paths('/usr', get_option('libdir'), meson.project_name())
--        secondary_datadir_root = join_paths('/usr', get_option('datadir'), meson.project_name())
--    endif
--
--    cdata.set_quoted('MODULEDIR_SECONDARY', join_paths(secondary_libdir_root, 'plugins'))
--    cdata.set_quoted('MODULE_DATA_DIR_SECONDARY', join_paths(secondary_datadir_root, 'plugins'))
--    cdata.set_quoted('RAVEN_PLUGIN_LIBDIR_SECONDARY', join_paths(secondary_libdir_root, 'raven-plugins'))
--    cdata.set_quoted('RAVEN_PLUGIN_DATADIR_SECONDARY', join_paths(secondary_datadir_root, 'raven-plugins'))
--endif
-+cdata.set_quoted('DATADIR', datadir)
-+cdata.set_quoted('SYSCONFDIR', confdir)
-+cdata.set_quoted('LOCALEDIR', localedir)
-+cdata.set_quoted('PACKAGE_URL', 'https://buddiesofbudgie.org')
+ 	/* System path */
+-	peas_engine_add_search_path(self->engine, BUDGIE_MODULE_DIRECTORY, BUDGIE_MODULE_DATA_DIRECTORY);
++	const gchar* libdir = NULL;
++	const gchar* datadir = NULL;
++	libdir = g_getenv("BUDGIE_PLUGIN_LIBDIR");
++	if (libdir != NULL) {
++		g_debug("BUDGIE_PLUGIN_LIBDIR is set to %s", libdir);
++	} else {
++		g_debug("BUDGIE_PLUGIN_LIBDIR is unset, defaulting to %s", BUDGIE_MODULE_DIRECTORY);
++		libdir = BUDGIE_MODULE_DIRECTORY;
++	}
  
- with_bluetooth = get_option('with-bluetooth')
- if with_bluetooth == true
-diff --git a/src/config/budgie-config.c b/src/config/budgie-config.c
-index 3ffe3632..da53e054 100644
---- a/src/config/budgie-config.c
-+++ b/src/config/budgie-config.c
-@@ -11,7 +11,6 @@
+-	if (BUDGIE_HAS_SECONDARY_PLUGIN_DIRS) {
+-		peas_engine_add_search_path(self->engine, BUDGIE_MODULE_DIRECTORY_SECONDARY, BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY);
++	datadir = g_getenv("BUDGIE_PLUGIN_DATADIR");
++	if (datadir != NULL) {
++		g_debug("BUDGIE_PLUGIN_DATADIR is set to %s", datadir);
++	} else {
++		g_debug("BUDGIE_PLUGIN_DATADIR is unset, defaulting to %s", BUDGIE_MODULE_DATA_DIRECTORY);
++		datadir = BUDGIE_MODULE_DATA_DIRECTORY;
+ 	}
  
- #ifndef CONFIG_H_INCLUDED
- #include "config.h"
--#include <stdbool.h>
- #include <stddef.h>
- 
- /**
-@@ -22,20 +21,6 @@ const char* BUDGIE_MODULE_DATA_DIRECTORY = MODULE_DATA_DIR;
- const char* BUDGIE_RAVEN_PLUGIN_LIBDIR = RAVEN_PLUGIN_LIBDIR;
- const char* BUDGIE_RAVEN_PLUGIN_DATADIR = RAVEN_PLUGIN_DATADIR;
- 
--#ifdef HAS_SECONDARY_PLUGIN_DIRS
--const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS = true;
--const char* BUDGIE_MODULE_DIRECTORY_SECONDARY = MODULEDIR_SECONDARY;
--const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY = MODULE_DATA_DIR_SECONDARY;
--const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY = RAVEN_PLUGIN_LIBDIR_SECONDARY;
--const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY = RAVEN_PLUGIN_DATADIR_SECONDARY;
--#else
--const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS = false;
--const char* BUDGIE_MODULE_DIRECTORY_SECONDARY = NULL;
--const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY = NULL;
--const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY = NULL;
--const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY = NULL;
--#endif
--
- const char* BUDGIE_DATADIR = DATADIR;
- const char* BUDGIE_VERSION = PACKAGE_VERSION;
- const char* BUDGIE_WEBSITE = PACKAGE_URL;
-diff --git a/src/config/budgie-config.h b/src/config/budgie-config.h
-index b7581203..11df4347 100644
---- a/src/config/budgie-config.h
-+++ b/src/config/budgie-config.h
-@@ -12,7 +12,6 @@
- #ifndef _BUDGIE_CONFIG_H_
- #define _BUDGIE_CONFIG_H_
- 
--#include <stdbool.h>
- #include <stddef.h>
- 
- /* i.e. /usr/lib/budgie-desktop */
-@@ -27,12 +26,6 @@ extern const char* BUDGIE_RAVEN_PLUGIN_LIBDIR;
- /* i.e. /usr/share/budgie-desktop/raven-plugins */
- extern const char* BUDGIE_RAVEN_PLUGIN_DATADIR;
- 
--extern const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS;
--extern const char* BUDGIE_MODULE_DIRECTORY_SECONDARY;
--extern const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY;
--extern const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY;
--extern const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY;
--
- /* i.e. /usr/share/ */
- extern const char* BUDGIE_DATADIR;
- 
-diff --git a/src/config/budgie-config.vapi b/src/config/budgie-config.vapi
-index 5eb445d1..7d27e348 100644
---- a/src/config/budgie-config.vapi
-+++ b/src/config/budgie-config.vapi
-@@ -22,21 +22,6 @@ namespace Budgie {
- 	[CCode (cheader_filename="budgie-config.h")]
- 	public extern const string RAVEN_PLUGIN_DATADIR;
- 
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const bool HAS_SECONDARY_PLUGIN_DIRS;
--
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const string? MODULE_DIRECTORY_SECONDARY;
--
--	[CCode (cheader_filename="budgie-config.h")]
--    public extern const string? MODULE_DATA_DIRECTORY_SECONDARY;
--
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const string? RAVEN_PLUGIN_LIBDIR_SECONDARY;
--
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const string? RAVEN_PLUGIN_DATADIR_SECONDARY;
--
-     [CCode (cheader_filename="budgie-config.h")]
-     public extern const string DATADIR;
- 
-diff --git a/src/panel/plugin_manager.vala b/src/panel/plugin_manager.vala
-index f4f2e4da..3dfee49a 100644
---- a/src/panel/plugin_manager.vala
-+++ b/src/panel/plugin_manager.vala
-@@ -40,13 +40,26 @@ namespace Budgie {
- 			}
- 
- 			/* System path */
--			var dir = Environment.get_user_data_dir();
--			engine.add_search_path(Budgie.MODULE_DIRECTORY, Budgie.MODULE_DATA_DIRECTORY);
--			if (Budgie.HAS_SECONDARY_PLUGIN_DIRS) {
--				engine.add_search_path(Budgie.MODULE_DIRECTORY_SECONDARY, Budgie.MODULE_DATA_DIRECTORY_SECONDARY);
-+			var libdir = Environment.get_variable("BUDGIE_PLUGIN_LIBDIR");
-+			if (libdir != null) {
-+				debug("BUDGIE_PLUGIN_LIBDIR is set to %s", libdir);
-+			} else {
-+				debug("BUDGIE_PLUGIN_LIBDIR is unset, defaulting to %s", Budgie.MODULE_DIRECTORY);
-+				libdir = Budgie.MODULE_DIRECTORY;
-+ 			}
++	peas_engine_add_search_path(self->engine, libdir, datadir);
 +
-+			var datadir = Environment.get_variable("BUDGIE_PLUGIN_DATADIR");
-+			if (datadir != null) {
-+				debug("BUDGIE_PLUGIN_DATADIR is set to %s", datadir);
-+			} else {
-+				debug("BUDGIE_PLUGIN_DATADIR is unset, defaulting to %s", Budgie.MODULE_DATA_DIRECTORY);
-+				datadir = Budgie.MODULE_DATA_DIRECTORY;
- 			}
- 
-+			engine.add_search_path(libdir, datadir);
-+
- 			/* User path */
-+			var dir = Environment.get_user_data_dir();
- 			var user_mod = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "plugins");
- 			var hdata = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "data");
- 			engine.add_search_path(user_mod, hdata);
+ 	/* User path */
+ 	user_data_dir = g_get_user_data_dir();
+ 	user_mod_dir = g_build_path(G_DIR_SEPARATOR_S, user_data_dir, "budgie-desktop", "plugins", NULL);
 diff --git a/src/raven/plugin_manager.vala b/src/raven/plugin_manager.vala
-index 01f32553..2826b7e5 100644
+index 1ff139c9a..809b9b82a 100644
 --- a/src/raven/plugin_manager.vala
 +++ b/src/raven/plugin_manager.vala
-@@ -51,13 +51,26 @@ namespace Budgie {
- 			}
+@@ -51,11 +51,24 @@ namespace Budgie {
  
  			/* System path */
--			var dir = Environment.get_user_data_dir();
+ 			var dir = Environment.get_user_data_dir();
 -			engine.add_search_path(Budgie.RAVEN_PLUGIN_LIBDIR, Budgie.RAVEN_PLUGIN_DATADIR);
 -			if (Budgie.HAS_SECONDARY_PLUGIN_DIRS) {
 -				engine.add_search_path(Budgie.RAVEN_PLUGIN_LIBDIR_SECONDARY, Budgie.RAVEN_PLUGIN_DATADIR_SECONDARY);
@@ -192,7 +62,5 @@ index 01f32553..2826b7e5 100644
 +			engine.add_search_path(libdir, datadir);
 +
  			/* User path */
-+			var dir = Environment.get_user_data_dir();
  			var user_mod = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "raven-plugins");
  			var hdata = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "raven-data");
- 			engine.add_search_path(user_mod, hdata);
