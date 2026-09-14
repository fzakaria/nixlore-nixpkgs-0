From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gtk3: fall back to packaged schemas for internal settings
Date: Mon, 14 Sep 2026 15:08:47 +0000
Message-ID: <563250.patch.593dffed0514@nixpkgs.nixlore.dev>
In-Reply-To: <563250@nixpkgs.nixlore.dev>
References: <563250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563250/commits/593dffed05144fa49e270dad92a0520fd2fd3269
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Qt applications load GTK 3 through Qt's GTK platform theme and
crash when GTK's own schemas are not visible through XDG_DATA_DIRS. This
happens most visibly in the file chooser path when apps are wrapped with
wrapQtAppsHook but not wrapGAppsHook3.

Look up the normal default schema source first so environment-based
overrides keep working, then fall back to GTK's own packaged schema
directory for FileChooser, ColorChooser, and EmojiChooser.

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/gt/gtk3/package.nix              |  8 ++
 .../gtk3/patches/3.0-hardcode-gsettings.patch | 98 +++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch

diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
index caf422e37a26..16ecce98ca74 100644
--- a/pkgs/by-name/gt/gtk3/package.nix
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -215,6 +215,14 @@ stdenv.mkDerivation (finalAttrs: {
   # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
   env.NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
 
+  # The patch needs build-time substitution because it hardcodes GTK's own
+  # compiled schema directory in the final $out as a fallback lookup path.
+  prePatch = ''
+    substitute ${./patches/3.0-hardcode-gsettings.patch} hardcode-gsettings.patch \
+      --subst-var-by gtk ${glib.makeSchemaPath "$out" "${finalAttrs.pname}-${finalAttrs.version}"}
+    patches="$patches $PWD/hardcode-gsettings.patch"
+  '';
+
   postPatch = ''
     # See https://github.com/NixOS/nixpkgs/issues/132259
     substituteInPlace meson.build \
diff --git a/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch b/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch
new file mode 100644
index 000000000000..5ad24826db7e
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/patches/3.0-hardcode-gsettings.patch
@@ -0,0 +1,98 @@
+diff --git a/gtk/gtkcolorchooserwidget.c b/gtk/gtkcolorchooserwidget.c
+index 9fca31d..b37057b 100644
+--- a/gtk/gtkcolorchooserwidget.c
++++ b/gtk/gtkcolorchooserwidget.c
+@@ -545,7 +545,28 @@ gtk_color_chooser_widget_init (GtkColorChooserWidget *cc)
+   gtk_color_swatch_set_selectable (GTK_COLOR_SWATCH (button), FALSE);
+   gtk_container_add (GTK_CONTAINER (box), button);
+
+-  cc->priv->settings = g_settings_new ("org.gtk.Settings.ColorChooser");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++
++    default_schema_source = g_settings_schema_source_get_default ();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup (default_schema_source,
++                                                "org.gtk.Settings.ColorChooser",
++                                                TRUE);
++
++    if (schema == NULL)
++      {
++        schema_source = g_settings_schema_source_new_from_directory ("@gtk@", NULL, TRUE, NULL);
++        schema = g_settings_schema_source_lookup (schema_source,
++                                                  "org.gtk.Settings.ColorChooser",
++                                                  FALSE);
++      }
++
++    cc->priv->settings = g_settings_new_full (schema, NULL, NULL);
++  }
++
+   variant = g_settings_get_value (cc->priv->settings, "custom-colors");
+   g_variant_iter_init (&iter, variant);
+   i = 0;
+diff --git a/gtk/gtkemojichooser.c b/gtk/gtkemojichooser.c
+index 1ef9e51..16de780 100644
+--- a/gtk/gtkemojichooser.c
++++ b/gtk/gtkemojichooser.c
+@@ -851,7 +851,25 @@ gtk_emoji_chooser_init (GtkEmojiChooser *chooser)
+ {
+   GtkAdjustment *adj;
+
+-  chooser->settings = g_settings_new ("org.gtk.Settings.EmojiChooser");
++  {
++    GSettingsSchemaSource *default_schema_source;
++    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++    g_autoptr(GSettingsSchema) schema = NULL;
++
++    default_schema_source = g_settings_schema_source_get_default ();
++    if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup (default_schema_source,
++                                                "org.gtk.Settings.EmojiChooser",
++                                                TRUE);
++
++    if (schema == NULL)
++      {
++        schema_source = g_settings_schema_source_new_from_directory ("@gtk@", NULL, TRUE, NULL);
++        schema = g_settings_schema_source_lookup (schema_source, "org.gtk.Settings.EmojiChooser", FALSE);
++      }
++
++    chooser->settings = g_settings_new_full (schema, NULL, NULL);
++  }
+ 
+   gtk_widget_init_template (GTK_WIDGET (chooser));
+
+   adj = gtk_scrolled_window_get_vadjustment (GTK_SCROLLED_WINDOW (chooser->scrolled_window));
+diff --git a/gtk/gtkfilechooserutils.c b/gtk/gtkfilechooserutils.c
+index 7965ab0..865a4fc 100644
+--- a/gtk/gtkfilechooserutils.c
++++ b/gtk/gtkfilechooserutils.c
+@@ -455,7 +455,26 @@ _gtk_file_chooser_get_settings_for_widget (GtkWidget *widget)
+
+   if (G_UNLIKELY (settings == NULL))
+     {
+-      settings = g_settings_new ("org.gtk.Settings.FileChooser");
++      GSettingsSchemaSource *default_schema_source;
++      g_autoptr(GSettingsSchemaSource) schema_source = NULL;
++      g_autoptr(GSettingsSchema) schema = NULL;
++
++      default_schema_source = g_settings_schema_source_get_default ();
++      if (default_schema_source != NULL)
++        schema = g_settings_schema_source_lookup (default_schema_source,
++                                                  "org.gtk.Settings.FileChooser",
++                                                  TRUE);
++
++      if (schema == NULL)
++        {
++          schema_source = g_settings_schema_source_new_from_directory ("@gtk@", NULL, TRUE, NULL);
++          schema = g_settings_schema_source_lookup (schema_source,
++                                                    "org.gtk.Settings.FileChooser",
++                                                    FALSE);
++        }
++
++      settings = g_settings_new_full (schema, NULL, NULL);
++
+       g_settings_delay (settings);
+
+       g_object_set_qdata_full (G_OBJECT (gtksettings),
