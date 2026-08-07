From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workrave: 1.10.54 -> 1.11.1
Date: Fri, 07 Aug 2026 13:01:40 +0000
Message-ID: <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
In-Reply-To: <550174@nixpkgs.nixlore.dev>
References: <550174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550174/commits/e6c937b20a8830107a396ef3686b54458aa1da48
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wo/workrave/fix-workrave-paths.patch      | 171 ++++++++++++++++++
 pkgs/by-name/wo/workrave/package.nix          |  47 ++++-
 2 files changed, 208 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/wo/workrave/fix-workrave-paths.patch

diff --git a/pkgs/by-name/wo/workrave/fix-workrave-paths.patch b/pkgs/by-name/wo/workrave/fix-workrave-paths.patch
new file mode 100644
index 000000000000..ddd2243123bf
--- /dev/null
+++ b/pkgs/by-name/wo/workrave/fix-workrave-paths.patch
@@ -0,0 +1,171 @@
+diff -ru 1.11.0-rc.3.orig/libs/config/src/GSettingsConfigurator.cc 1.11.0-rc.3/libs/config/src/GSettingsConfigurator.cc
+--- 1.11.0-rc.3.orig/libs/config/src/GSettingsConfigurator.cc	2025-11-25 13:03:40.000000000 -0500
++++ 1.11.0-rc.3/libs/config/src/GSettingsConfigurator.cc	2025-11-25 19:34:09.334474401 -0500
+@@ -22,6 +22,8 @@
+ #include "GSettingsConfigurator.hh"
+ #include "IConfiguratorListener.hh"
+ 
++#include "utils/Exception.hh"
++
+ #include <array>
+ #include <boost/algorithm/string/replace.hpp>
+ 
+@@ -228,19 +230,38 @@
+   TRACE_ENTRY();
+   std::size_t len = schema_base.length();
+ 
++  GSettingsSchemaSource *global_schema_source =
++    g_settings_schema_source_new_from_directory("@workrave_schema_path@",
++                                                g_settings_schema_source_get_default(),
++                                                TRUE, nullptr);
++
+   gchar **schemas = nullptr;
+-  g_settings_schema_source_list_schemas(g_settings_schema_source_get_default(), TRUE, &schemas, nullptr);
++  g_settings_schema_source_list_schemas(global_schema_source, TRUE, &schemas, nullptr);
+ 
+   for (int i = 0; schemas[i] != nullptr; i++)
+     {
+       if (g_ascii_strncasecmp(schemas[i], schema_base.c_str(), len) == 0)
+         {
+-          GSettings *gsettings = g_settings_new(schemas[i]);
++	  GSettingsSchema *schema = g_settings_schema_source_lookup(global_schema_source,
++                                                                    schemas[i], FALSE);
++	  
++          if (schema == nullptr) {
++	    std::string err_msg = "schema for schema id ";
++            err_msg += schemas[i];
++            err_msg += " not found!";
++            
++            TRACE_MSG(err_msg);
++            throw workrave::utils::Exception(err_msg);
++          }
++          
++          GSettings *gsettings = g_settings_new_full(schema, nullptr, nullptr);
+ 
+           settings[schemas[i]] = gsettings;
+           g_signal_connect(gsettings, "changed", G_CALLBACK(on_settings_changed), this);
+         }
+     }
++
++  g_settings_schema_source_unref(global_schema_source);
+ }
+ 
+ void
+diff -ru 1.11.0-rc.3.orig/ui/applets/common/src/control.c 1.11.0-rc.3/ui/applets/common/src/control.c
+--- 1.11.0-rc.3.orig/ui/applets/common/src/control.c	2025-11-25 13:03:40.000000000 -0500
++++ 1.11.0-rc.3/ui/applets/common/src/control.c	2025-11-25 19:34:09.335474435 -0500
+@@ -510,9 +510,21 @@
+ workrave_timerbox_control_create_dbus(WorkraveTimerboxControl *self)
+ {
+   WorkraveTimerboxControlPrivate *priv = workrave_timerbox_control_get_instance_private(self);
+-  GSettings *settings = g_settings_new("org.workrave.gui");
++  
++  GSettingsSchemaSource *global_schema_source =
++    g_settings_schema_source_new_from_directory("@workrave_schema_path@",
++                                                g_settings_schema_source_get_default(),
++                                                TRUE, NULL);
++
++  GSettingsSchema *schema = g_settings_schema_source_lookup(global_schema_source,
++                                                            "org.workrave.gui", FALSE);
++  
++  GSettings *settings = g_settings_new_full(schema, NULL, NULL);
+   gboolean autostart = g_settings_get_boolean(settings, "autostart");
++  
+   g_object_unref(settings);
++  g_settings_schema_unref(schema);
++  g_settings_schema_source_unref(global_schema_source);
+ 
+   GDBusProxyFlags flags = autostart ? 0 : G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START;
+ 
+diff -ru 1.11.0-rc.3.orig/ui/applets/common/src/timerbox.c 1.11.0-rc.3/ui/applets/common/src/timerbox.c
+--- 1.11.0-rc.3.orig/ui/applets/common/src/timerbox.c	2025-11-25 13:03:40.000000000 -0500
++++ 1.11.0-rc.3/ui/applets/common/src/timerbox.c	2025-11-25 19:34:09.336474469 -0500
+@@ -104,13 +104,26 @@
+   priv->enabled = FALSE;
+   priv->force_icon = FALSE;
+   priv->mode = g_strdup("normal");
+-  priv->settings = g_settings_new("org.workrave.gui");
++  
++  GSettingsSchemaSource *global_schema_source =
++    g_settings_schema_source_new_from_directory("@workrave_schema_path@",
++                                                g_settings_schema_source_get_default(),
++                                                TRUE, NULL);
++
++  GSettingsSchema *schema = g_settings_schema_source_lookup(global_schema_source,
++                                                            "org.workrave.gui", FALSE);
++  
++  priv->settings = g_settings_new_full(schema, NULL, NULL);
++  
+   g_signal_connect(priv->settings, "changed", G_CALLBACK(workrave_on_settings_changed), self);
+ 
+   priv->normal_sheep_icon = NULL;
+   priv->quiet_sheep_icon = NULL;
+   priv->suspended_sheep_icon = NULL;
+ 
++  g_settings_schema_unref(schema);
++  g_settings_schema_source_unref(global_schema_source);
++
+   workrave_timerbox_init_images(self);
+ }
+ 
+diff -ru 1.11.0-rc.3.orig/ui/applets/gnome-shell-45/src/extension.js 1.11.0-rc.3/ui/applets/gnome-shell-45/src/extension.js
+--- 1.11.0-rc.3.orig/ui/applets/gnome-shell-45/src/extension.js	2025-11-25 13:03:40.000000000 -0500
++++ 1.11.0-rc.3/ui/applets/gnome-shell-45/src/extension.js	2025-12-02 18:59:41.150022164 -0500
+@@ -11,9 +11,13 @@
+   gettext as _,
+ } from "resource:///org/gnome/shell/extensions/extension.js";
+ 
+-import Workrave from "gi://Workrave?version=2.0";
++import GIRepository from 'gi://GIRepository';
+ import * as PreludeManager from "./prelude_manager.js";
+ 
++const repo = GIRepository.Repository.dup_default();
++repo.prepend_search_path('@workrave_typelib_path@');
++const Workrave = (await import("gi://Workrave?version=2.0")).default;
++
+ let start = GLib.get_monotonic_time();
+ console.log("workrave-applet: start @ " + start);
+ 
+diff -ru 1.11.0-rc.3.orig/ui/applets/gnome-shell-45/src/prelude_window.js 1.11.0-rc.3/ui/applets/gnome-shell-45/src/prelude_window.js
+--- 1.11.0-rc.3.orig/ui/applets/gnome-shell-45/src/prelude_window.js	2025-11-25 13:03:40.000000000 -0500
++++ 1.11.0-rc.3/ui/applets/gnome-shell-45/src/prelude_window.js	2025-12-02 18:58:40.185041678 -0500
+@@ -4,7 +4,11 @@
+ import GObject from "gi://GObject";
+ import St from "gi://St";
+ import { gettext as _ } from "resource:///org/gnome/shell/extensions/extension.js";
+-import Workrave from "gi://Workrave?version=2.0";
++import GIRepository from 'gi://GIRepository';
++
++const repo = GIRepository.Repository.dup_default();
++repo.prepend_search_path('@workrave_typelib_path@');
++const Workrave = (await import("gi://Workrave?version=2.0")).default;
+ 
+ var TimeBarConstraint = GObject.registerClass(
+   class TimeBarConstraint extends Clutter.Constraint {
+diff -ru 1.11.0-rc.3.orig/ui/applets/indicator/src/indicator-workrave.c 1.11.0-rc.3/ui/applets/indicator/src/indicator-workrave.c
+--- 1.11.0-rc.3.orig/ui/applets/indicator/src/indicator-workrave.c	2025-11-25 13:03:40.000000000 -0500
++++ 1.11.0-rc.3/ui/applets/indicator/src/indicator-workrave.c	2025-11-25 19:34:09.337474503 -0500
+@@ -462,9 +462,21 @@
+ indicator_workrave_create_dbus(IndicatorWorkrave *self)
+ {
+   IndicatorWorkravePrivate *priv = indicator_workrave_get_instance_private(self);
+-  GSettings *settings = g_settings_new("org.workrave.gui");
++  
++  GSettingsSchemaSource *global_schema_source =
++    g_settings_schema_source_new_from_directory("@workrave_schema_path@",
++                                                g_settings_schema_source_get_default(),
++                                                TRUE, NULL);
++
++  GSettingsSchema *schema = g_settings_schema_source_lookup(global_schema_source,
++                                                            "org.workrave.gui", FALSE);
++  
++  GSettings *settings = g_settings_new_full(schema, NULL, NULL);
+   gboolean autostart = g_settings_get_boolean(settings, "autostart");
++  
+   g_object_unref(settings);
++  g_settings_schema_unref(schema);
++  g_settings_schema_source_unref(global_schema_source);
+ 
+   GDBusProxyFlags flags = autostart ?: G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START;
+ 
+
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 033167a6788d..4f392cd9bca1 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -3,9 +3,7 @@
   stdenv,
   fetchFromGitHub,
   wrapGAppsHook3,
-  autoconf,
-  autoconf-archive,
-  automake,
+  cmake,
   gettext,
   intltool,
   libtool,
@@ -18,6 +16,7 @@
   glib,
   glibmm,
   gtkmm3,
+  gtk4,
   atk,
   pango,
   pangomm,
@@ -29,23 +28,26 @@
   libsigcxx,
   boost,
   python3Packages,
+  wayland,
+  wayland-scanner,
+  libayatana-appindicator,
+  fmt,
+  spdlog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "workrave";
-  version = "1.10.54";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     repo = "workrave";
     owner = "rcaelers";
-    rev = "v" + lib.concatStringsSep "_" (lib.splitVersion finalAttrs.version);
-    sha256 = "sha256-pbMkzwxgKc4vjFhBeOf513hFytYiTPST19L8Nq4CVTg=";
+    tag = ("v" + (lib.replaceString "." "_" finalAttrs.version));
+    sha256 = "sha256-NfGgcJyTKokcAIffO7YrW3Zs8AHFJGyRaXOvw+n5KZk=";
   };
 
   nativeBuildInputs = [
-    autoconf
-    autoconf-archive
-    automake
+    cmake
     gettext
     intltool
     libtool
@@ -53,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
     python3Packages.jinja2
     gobject-introspection
+    wayland-scanner
+    spdlog
   ];
 
   buildInputs = [
@@ -63,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glibmm
     gtkmm3
+    gtk4
     atk
     pango
     pangomm
@@ -75,9 +80,31 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     libsigcxx
     boost
+    wayland
+    libayatana-appindicator
+    fmt
   ];
 
-  preConfigure = "./autogen.sh";
+  cmakeFlags = [
+    "-DLOCALINSTALL:BOOL=TRUE"
+    "-DGSETTINGS_COMPILE:BOOL=ON"
+  ];
+
+  # patching gnome shell extension
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package
+  patches = [ ./fix-workrave-paths.patch ];
+
+  postPatch = ''
+    substituteInPlace ui/applets/gnome-shell-45/src/extension.js \
+       ui/applets/gnome-shell-45/src/prelude_window.js \
+       --subst-var-by workrave_typelib_path "$out/lib/girepository-1.0"
+
+    substituteInPlace libs/config/src/GSettingsConfigurator.cc \
+       ui/applets/common/src/control.c \
+       ui/applets/common/src/timerbox.c \
+       ui/applets/indicator/src/indicator-workrave.c \
+       --subst-var-by workrave_schema_path ${glib.makeSchemaPath "$out" "${finalAttrs.pname}-${finalAttrs.version}"}
+  '';
 
   enableParallelBuilding = true;
 
