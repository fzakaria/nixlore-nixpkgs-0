From: "Gurkul Sahoo" <gurkulsahoo47@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpaste: 45.5 -> 50.11
Date: Sun, 01 Nov 2026 04:24:06 +0000
Message-ID: <581644.patch.527b5cbb00f2@nixpkgs.nixlore.dev>
In-Reply-To: <581644@nixpkgs.nixlore.dev>
References: <581644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581644/commits/527b5cbb00f201b4d63e5ff092f2159ee856966e
X-GitHub-Login: gurkulsahoo08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Keruspe/GPaste/blob/v50.11/NEWS
Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/gp/gpaste/fix-paths.patch        | 10 ++++++----
 pkgs/by-name/gp/gpaste/fix-test-autoptr.patch | 11 +++++++++++
 pkgs/by-name/gp/gpaste/package.nix            |  9 +++------
 3 files changed, 20 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpaste/fix-test-autoptr.patch

diff --git a/pkgs/by-name/gp/gpaste/fix-paths.patch b/pkgs/by-name/gp/gpaste/fix-paths.patch
index ebebc8a20bd6..fa97fc425fc6 100644
--- a/pkgs/by-name/gp/gpaste/fix-paths.patch
+++ b/pkgs/by-name/gp/gpaste/fix-paths.patch
@@ -1,16 +1,18 @@
 diff --git a/src/libgpaste/gpaste/gpaste-settings.c b/src/libgpaste/gpaste/gpaste-settings.c
-index 830f5e0b..c8df0e11 100644
+index 5dd7842..156bdb3 100644
 --- a/src/libgpaste/gpaste/gpaste-settings.c
 +++ b/src/libgpaste/gpaste/gpaste-settings.c
-@@ -1039,7 +1039,10 @@ create_g_settings (void)
+@@ -1141,7 +1141,12 @@ create_g_settings (void)
+         return g_settings_new_with_backend (G_PASTE_SETTINGS_NAME, backend);
      }
      else
-     {
 -        return g_settings_new (G_PASTE_SETTINGS_NAME);
++    {
 +        // library used by introspection requires schemas but we cannot set XDG_DATA_DIRS for the library
 +        g_autoptr (GSettingsSchemaSource) schema_source = g_settings_schema_source_new_from_directory ("@gschemasCompiled@", NULL, FALSE, NULL);
 +        g_autoptr (GSettingsSchema) schema = g_settings_schema_source_lookup (schema_source, G_PASTE_SETTINGS_NAME, FALSE);
 +        return g_settings_new_full (schema, NULL, NULL);
-     }
++    }
  }
  
+ static void
diff --git a/pkgs/by-name/gp/gpaste/fix-test-autoptr.patch b/pkgs/by-name/gp/gpaste/fix-test-autoptr.patch
new file mode 100644
index 000000000000..9464ff5f0a81
--- /dev/null
+++ b/pkgs/by-name/gp/gpaste/fix-test-autoptr.patch
@@ -0,0 +1,11 @@
+--- a/tests/clipboard/test-clipboard.c
++++ b/tests/clipboard/test-clipboard.c
+@@ -7,7 +7,7 @@
+ content_for (gboolean images_support,
+              ...)
+ {
+-    g_autoptr (GdkContentFormatsBuilder) builder = gdk_content_formats_builder_new ();
++    GdkContentFormatsBuilder *builder = gdk_content_formats_builder_new ();
+     va_list types;
+ 
+     va_start (types, images_support);
diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
index 2060367540c0..44beca7d10f1 100644
--- a/pkgs/by-name/gp/gpaste/package.nix
+++ b/pkgs/by-name/gp/gpaste/package.nix
@@ -2,10 +2,8 @@
   stdenv,
   lib,
   fetchurl,
-  gjs,
   glib,
   gobject-introspection,
-  gtk3,
   gtk4,
   gcr_4,
   libadwaita,
@@ -21,15 +19,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpaste";
-  version = "45.5";
+  version = "50.11";
 
   src = fetchurl {
     url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";
-    hash = "sha256-seoPqmec9F4/zwmLjpAOUBBIVvLbFRMVPZ3jcloRrZE=";
+    hash = "sha256-RtFKvSuFBuyWbuPCj+ZadFLCK7LCmgJSQwZnszD2Bwo=";
   };
 
   patches = [
     ./fix-paths.patch
+    ./fix-test-autoptr.patch
   ];
 
   # TODO: switch to substituteAll with placeholder
@@ -50,9 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gjs
     glib
-    gtk3
     gtk4
     gcr_4
     libadwaita
