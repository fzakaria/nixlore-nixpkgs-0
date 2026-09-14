From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gtk3: generate hardcode-gsettings patch automatically
Date: Mon, 14 Sep 2026 15:08:48 +0000
Message-ID: <563250.patch.e1d3354c14d6@nixpkgs.nixlore.dev>
In-Reply-To: <563250@nixpkgs.nixlore.dev>
References: <563250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563250/commits/e1d3354c14d6ae24cbce14a5287e04bb151f822b
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `makeHardcodeGsettingsPatch` with the new default-first lookup mode
and fold patch regeneration into `updateScript`.

The generated patch currently covers the full GTK source tree, so the
checked-in patch now includes the demo and example schema callsites
again in addition to the library callsites that motivated the original
fix.

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/gt/gtk3/package.nix              |  31 +-
 .../gtk3/patches/3.0-hardcode-gsettings.patch | 517 +++++++++++++++---
 2 files changed, 483 insertions(+), 65 deletions(-)

diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
index 16ecce98ca74..e3363c7a11d2 100644
--- a/pkgs/by-name/gt/gtk3/package.nix
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -57,6 +57,8 @@
   cups,
   broadwaySupport ? true,
   wayland-scanner,
+  _experimental-update-script-combinators,
+  makeHardcodeGsettingsPatch,
   testers,
 }:
 
@@ -281,11 +283,32 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gtk";
-      attrPath = "gtk3";
-      freeze = true;
+    hardcodeGsettingsPatch = makeHardcodeGsettingsPatch {
+      schemaIdToVariableMapping = {
+        "org.gtk.Settings.ColorChooser" = "gtk";
+        "org.gtk.Settings.EmojiChooser" = "gtk";
+        "org.gtk.Settings.FileChooser" = "gtk";
+        "org.gtk.Demo" = "gtk";
+        "org.gtk.exampleapp" = "gtk"; # Not actually installed.
+      };
+      inherit (finalAttrs) src;
+      preferDefaultSchemaSource = true;
     };
+
+    updateScript =
+      let
+        updateSource = gnome.updateScript {
+          packageName = "gtk";
+          attrPath = "gtk3";
+          freeze = true;
+        };
+        updatePatch = _experimental-update-script-combinators.copyAttrOutputToFile "gtk3.hardcodeGsettingsPatch" ./patches/3.0-hardcode-gsettings.patch;
+      in
+      _experimental-update-script-combinators.sequence [
+        updateSource
+        updatePatch
+      ];
+
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
diff --git a/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch b/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch
index 5ad24826db7e..0f01951dbf46 100644
--- a/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch
+++ b/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch
@@ -1,98 +1,493 @@
+diff --git a/demos/gtk-demo/application.c b/demos/gtk-demo/application.c
+index 289f73a..43491e6 100644
+--- a/demos/gtk-demo/application.c
++++ b/demos/gtk-demo/application.c
+@@ -384,7 +384,23 @@ demo_application_init (DemoApplication *app)
+   GSettings *settings;
+   GAction *action;
+ 
+-  settings = g_settings_new ("org.gtk.Demo");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.Demo", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source, "org.gtk.Demo",
++                                               FALSE);
++    }
++    settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_action_map_add_action_entries (G_ACTION_MAP (app),
+                                    app_entries, G_N_ELEMENTS (app_entries),
+@@ -411,7 +427,23 @@ demo_application_window_store_state (DemoApplicationWindow *win)
+ {
+   GSettings *settings;
+ 
+-  settings = g_settings_new ("org.gtk.Demo");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.Demo", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source, "org.gtk.Demo",
++                                               FALSE);
++    }
++    settings = g_settings_new_full(schema, NULL, NULL);
++  }
+   g_settings_set (settings, "window-size", "(ii)", win->width, win->height);
+   g_settings_set_boolean (settings, "maximized", win->maximized);
+   g_settings_set_boolean (settings, "fullscreen", win->fullscreen);
+@@ -423,7 +455,23 @@ demo_application_window_load_state (DemoApplicationWindow *win)
+ {
+   GSettings *settings;
+ 
+-  settings = g_settings_new ("org.gtk.Demo");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.Demo", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source, "org.gtk.Demo",
++                                               FALSE);
++    }
++    settings = g_settings_new_full(schema, NULL, NULL);
++  }
+   g_settings_get (settings, "window-size", "(ii)", &win->width, &win->height);
+   win->maximized = g_settings_get_boolean (settings, "maximized");
+   win->fullscreen = g_settings_get_boolean (settings, "fullscreen");
+diff --git a/examples/application10/exampleappprefs.c b/examples/application10/exampleappprefs.c
+index 9b3cc33..6c646aa 100644
+--- a/examples/application10/exampleappprefs.c
++++ b/examples/application10/exampleappprefs.c
+@@ -27,7 +27,23 @@ example_app_prefs_init (ExampleAppPrefs *prefs)
+ 
+   priv = example_app_prefs_get_instance_private (prefs);
+   gtk_widget_init_template (GTK_WIDGET (prefs));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "font",
+                    priv->font, "font",
+diff --git a/examples/application10/exampleappwin.c b/examples/application10/exampleappwin.c
+index 294650f..7d9c37b 100644
+--- a/examples/application10/exampleappwin.c
++++ b/examples/application10/exampleappwin.c
+@@ -203,7 +203,23 @@ example_app_window_init (ExampleAppWindow *win)
+ 
+   priv = example_app_window_get_instance_private (win);
+   gtk_widget_init_template (GTK_WIDGET (win));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "transition",
+                    priv->stack, "transition-type",
+diff --git a/examples/application5/exampleappwin.c b/examples/application5/exampleappwin.c
+index d716f2a..db256e6 100644
+--- a/examples/application5/exampleappwin.c
++++ b/examples/application5/exampleappwin.c
+@@ -25,7 +25,23 @@ example_app_window_init (ExampleAppWindow *win)
+ 
+   priv = example_app_window_get_instance_private (win);
+   gtk_widget_init_template (GTK_WIDGET (win));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "transition",
+                    priv->stack, "transition-type",
+diff --git a/examples/application6/exampleappprefs.c b/examples/application6/exampleappprefs.c
+index 9b3cc33..6c646aa 100644
+--- a/examples/application6/exampleappprefs.c
++++ b/examples/application6/exampleappprefs.c
+@@ -27,7 +27,23 @@ example_app_prefs_init (ExampleAppPrefs *prefs)
+ 
+   priv = example_app_prefs_get_instance_private (prefs);
+   gtk_widget_init_template (GTK_WIDGET (prefs));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "font",
+                    priv->font, "font",
+diff --git a/examples/application6/exampleappwin.c b/examples/application6/exampleappwin.c
+index 45e7de4..1b3b90e 100644
+--- a/examples/application6/exampleappwin.c
++++ b/examples/application6/exampleappwin.c
+@@ -25,7 +25,23 @@ example_app_window_init (ExampleAppWindow *win)
+ 
+   priv = example_app_window_get_instance_private (win);
+   gtk_widget_init_template (GTK_WIDGET (win));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "transition",
+                    priv->stack, "transition-type",
+diff --git a/examples/application7/exampleappprefs.c b/examples/application7/exampleappprefs.c
+index 9b3cc33..6c646aa 100644
+--- a/examples/application7/exampleappprefs.c
++++ b/examples/application7/exampleappprefs.c
+@@ -27,7 +27,23 @@ example_app_prefs_init (ExampleAppPrefs *prefs)
+ 
+   priv = example_app_prefs_get_instance_private (prefs);
+   gtk_widget_init_template (GTK_WIDGET (prefs));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "font",
+                    priv->font, "font",
+diff --git a/examples/application7/exampleappwin.c b/examples/application7/exampleappwin.c
+index 2980393..0fb293d 100644
+--- a/examples/application7/exampleappwin.c
++++ b/examples/application7/exampleappwin.c
+@@ -77,7 +77,23 @@ example_app_window_init (ExampleAppWindow *win)
+ 
+   priv = example_app_window_get_instance_private (win);
+   gtk_widget_init_template (GTK_WIDGET (win));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "transition",
+                    priv->stack, "transition-type",
+diff --git a/examples/application8/exampleappprefs.c b/examples/application8/exampleappprefs.c
+index 9b3cc33..6c646aa 100644
+--- a/examples/application8/exampleappprefs.c
++++ b/examples/application8/exampleappprefs.c
+@@ -27,7 +27,23 @@ example_app_prefs_init (ExampleAppPrefs *prefs)
+ 
+   priv = example_app_prefs_get_instance_private (prefs);
+   gtk_widget_init_template (GTK_WIDGET (prefs));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "font",
+                    priv->font, "font",
+diff --git a/examples/application8/exampleappwin.c b/examples/application8/exampleappwin.c
+index 3570d45..f6258e6 100644
+--- a/examples/application8/exampleappwin.c
++++ b/examples/application8/exampleappwin.c
+@@ -166,7 +166,23 @@ example_app_window_init (ExampleAppWindow *win)
+ 
+   priv = example_app_window_get_instance_private (win);
+   gtk_widget_init_template (GTK_WIDGET (win));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "transition",
+                    priv->stack, "transition-type",
+diff --git a/examples/application9/exampleappprefs.c b/examples/application9/exampleappprefs.c
+index 9b3cc33..6c646aa 100644
+--- a/examples/application9/exampleappprefs.c
++++ b/examples/application9/exampleappprefs.c
+@@ -27,7 +27,23 @@ example_app_prefs_init (ExampleAppPrefs *prefs)
+ 
+   priv = example_app_prefs_get_instance_private (prefs);
+   gtk_widget_init_template (GTK_WIDGET (prefs));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "font",
+                    priv->font, "font",
+diff --git a/examples/application9/exampleappwin.c b/examples/application9/exampleappwin.c
+index 15ceb1e..945b930 100644
+--- a/examples/application9/exampleappwin.c
++++ b/examples/application9/exampleappwin.c
+@@ -203,7 +203,23 @@ example_app_window_init (ExampleAppWindow *win)
+ 
+   priv = example_app_window_get_instance_private (win);
+   gtk_widget_init_template (GTK_WIDGET (win));
+-  priv->settings = g_settings_new ("org.gtk.exampleapp");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++    default_schema_source = g_settings_schema_source_get_default();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.exampleapp", TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.exampleapp", FALSE);
++    }
++    priv->settings = g_settings_new_full(schema, NULL, NULL);
++  }
+ 
+   g_settings_bind (priv->settings, "transition",
+                    priv->stack, "transition-type",
 diff --git a/gtk/gtkcolorchooserwidget.c b/gtk/gtkcolorchooserwidget.c
-index 9fca31d..b37057b 100644
+index 9fca31d..62a916d 100644
 --- a/gtk/gtkcolorchooserwidget.c
 +++ b/gtk/gtkcolorchooserwidget.c
-@@ -545,7 +545,28 @@ gtk_color_chooser_widget_init (GtkColorChooserWidget *cc)
+@@ -545,7 +545,26 @@ gtk_color_chooser_widget_init (GtkColorChooserWidget *cc)
    gtk_color_swatch_set_selectable (GTK_COLOR_SWATCH (button), FALSE);
    gtk_container_add (GTK_CONTAINER (box), button);
-
+ 
 -  cc->priv->settings = g_settings_new ("org.gtk.Settings.ColorChooser");
 +  {
-+    GSettingsSchemaSource *default_schema_source;
-+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
-+    g_autoptr(GSettingsSchema) schema = NULL;
-+
-+    default_schema_source = g_settings_schema_source_get_default ();
-+    if (default_schema_source != NULL)
-+      schema = g_settings_schema_source_lookup (default_schema_source,
-+                                                "org.gtk.Settings.ColorChooser",
-+                                                TRUE);
-+
-+    if (schema == NULL)
-+      {
-+        schema_source = g_settings_schema_source_new_from_directory ("@gtk@", NULL, TRUE, NULL);
-+        schema = g_settings_schema_source_lookup (schema_source,
-+                                                  "org.gtk.Settings.ColorChooser",
-+                                                  FALSE);
++      GSettingsSchemaSource *default_schema_source;
++      g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++      g_autoptr(GSettingsSchema) schema = NULL;
++      default_schema_source = g_settings_schema_source_get_default();
++      if (default_schema_source != NULL)
++        schema = g_settings_schema_source_lookup(default_schema_source,
++                                                 "org.gtk.Settings.ColorChooser",
++                                                 TRUE);
++      if (schema == NULL) {
++        schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                    default_schema_source,
++                                                                    TRUE,
++                                                                    NULL);
++        schema = g_settings_schema_source_lookup(schema_source,
++                                                 "org.gtk.Settings.ColorChooser",
++                                                 FALSE);
 +      }
-+
-+    cc->priv->settings = g_settings_new_full (schema, NULL, NULL);
++      cc->priv->settings = g_settings_new_full(schema, NULL, NULL);
 +  }
-+
    variant = g_settings_get_value (cc->priv->settings, "custom-colors");
    g_variant_iter_init (&iter, variant);
    i = 0;
 diff --git a/gtk/gtkemojichooser.c b/gtk/gtkemojichooser.c
-index 1ef9e51..16de780 100644
+index 1ef9e51..7fd8c7b 100644
 --- a/gtk/gtkemojichooser.c
 +++ b/gtk/gtkemojichooser.c
 @@ -851,7 +851,25 @@ gtk_emoji_chooser_init (GtkEmojiChooser *chooser)
  {
    GtkAdjustment *adj;
-
+ 
 -  chooser->settings = g_settings_new ("org.gtk.Settings.EmojiChooser");
 +  {
 +    GSettingsSchemaSource *default_schema_source;
 +    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
 +    g_autoptr(GSettingsSchema) schema = NULL;
-+
-+    default_schema_source = g_settings_schema_source_get_default ();
++    default_schema_source = g_settings_schema_source_get_default();
 +    if (default_schema_source != NULL)
-+      schema = g_settings_schema_source_lookup (default_schema_source,
-+                                                "org.gtk.Settings.EmojiChooser",
-+                                                TRUE);
-+
-+    if (schema == NULL)
-+      {
-+        schema_source = g_settings_schema_source_new_from_directory ("@gtk@", NULL, TRUE, NULL);
-+        schema = g_settings_schema_source_lookup (schema_source, "org.gtk.Settings.EmojiChooser", FALSE);
-+      }
-+
-+    chooser->settings = g_settings_new_full (schema, NULL, NULL);
++      schema = g_settings_schema_source_lookup(default_schema_source,
++                                               "org.gtk.Settings.EmojiChooser",
++                                               TRUE);
++    if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                  default_schema_source,
++                                                                  TRUE, NULL);
++      schema = g_settings_schema_source_lookup(schema_source,
++                                               "org.gtk.Settings.EmojiChooser",
++                                               FALSE);
++    }
++    chooser->settings = g_settings_new_full(schema, NULL, NULL);
 +  }
  
    gtk_widget_init_template (GTK_WIDGET (chooser));
-
-   adj = gtk_scrolled_window_get_vadjustment (GTK_SCROLLED_WINDOW (chooser->scrolled_window));
+ 
 diff --git a/gtk/gtkfilechooserutils.c b/gtk/gtkfilechooserutils.c
-index 7965ab0..865a4fc 100644
+index 7965ab0..72f8385 100644
 --- a/gtk/gtkfilechooserutils.c
 +++ b/gtk/gtkfilechooserutils.c
 @@ -455,7 +455,26 @@ _gtk_file_chooser_get_settings_for_widget (GtkWidget *widget)
-
+ 
    if (G_UNLIKELY (settings == NULL))
      {
 -      settings = g_settings_new ("org.gtk.Settings.FileChooser");
-+      GSettingsSchemaSource *default_schema_source;
-+      g_autoptr(GSettingsSchemaSource) schema_source = NULL;
-+      g_autoptr(GSettingsSchema) schema = NULL;
-+
-+      default_schema_source = g_settings_schema_source_get_default ();
-+      if (default_schema_source != NULL)
-+        schema = g_settings_schema_source_lookup (default_schema_source,
-+                                                  "org.gtk.Settings.FileChooser",
-+                                                  TRUE);
-+
-+      if (schema == NULL)
-+        {
-+          schema_source = g_settings_schema_source_new_from_directory ("@gtk@", NULL, TRUE, NULL);
-+          schema = g_settings_schema_source_lookup (schema_source,
-+                                                    "org.gtk.Settings.FileChooser",
-+                                                    FALSE);
++      {
++        GSettingsSchemaSource *default_schema_source;
++        g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++        g_autoptr(GSettingsSchema) schema = NULL;
++        default_schema_source = g_settings_schema_source_get_default();
++        if (default_schema_source != NULL)
++          schema = g_settings_schema_source_lookup(default_schema_source,
++                                                   "org.gtk.Settings.FileChooser",
++                                                   TRUE);
++        if (schema == NULL) {
++          schema_source = g_settings_schema_source_new_from_directory("@gtk@",
++                                                                      default_schema_source,
++                                                                      TRUE,
++                                                                      NULL);
++          schema = g_settings_schema_source_lookup(schema_source,
++                                                   "org.gtk.Settings.FileChooser",
++                                                   FALSE);
 +        }
-+
-+      settings = g_settings_new_full (schema, NULL, NULL);
-+
++        settings = g_settings_new_full(schema, NULL, NULL);
++      }
        g_settings_delay (settings);
-
+ 
        g_object_set_qdata_full (G_OBJECT (gtksettings),
