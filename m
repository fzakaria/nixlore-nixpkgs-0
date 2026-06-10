From: "Lloyd Hazlett" <366728+lloydhazlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpaste: 45.3 -> 50.1
Date: Wed, 10 Jun 2026 06:01:57 +0000
Message-ID: <530230.patch.e3ef27873700@nixpkgs.nixlore.dev>
In-Reply-To: <530230@nixpkgs.nixlore.dev>
References: <530230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530230/commits/e3ef2787370076593cdaa8b77feab34d7c4d81f4
X-GitHub-Login: lloydhazlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpaste/fix-paths.patch | 10 ++++++----
 pkgs/by-name/gp/gpaste/package.nix     |  8 ++------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gp/gpaste/fix-paths.patch b/pkgs/by-name/gp/gpaste/fix-paths.patch
index ebebc8a20bd6..fbfbe30266a8 100644
--- a/pkgs/by-name/gp/gpaste/fix-paths.patch
+++ b/pkgs/by-name/gp/gpaste/fix-paths.patch
@@ -1,16 +1,18 @@
 diff --git a/src/libgpaste/gpaste/gpaste-settings.c b/src/libgpaste/gpaste/gpaste-settings.c
-index 830f5e0b..c8df0e11 100644
+index 10d9ad00..1be971a5 100644
 --- a/src/libgpaste/gpaste/gpaste-settings.c
 +++ b/src/libgpaste/gpaste/gpaste-settings.c
-@@ -1039,7 +1039,10 @@ create_g_settings (void)
+@@ -1071,7 +1071,12 @@ create_g_settings (void)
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
diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
index f71819236b18..64b3026960f9 100644
--- a/pkgs/by-name/gp/gpaste/package.nix
+++ b/pkgs/by-name/gp/gpaste/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpaste";
-  version = "45.3";
+  version = "50.1";
 
   src = fetchurl {
     url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UU8pw7bqEwg2Vh7S6GTx8swI/2IhlwjQgkGNZCzoMwc=";
+    hash = "sha256-h30xl8bqpQjx4mLXxLYJXm8D9XovmSpUvK9RUC60WUg=";
   };
 
   patches = [
@@ -36,10 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace src/libgpaste/gpaste/gpaste-settings.c \
       --subst-var-by gschemasCompiled ${glib.makeSchemaPath (placeholder "out") "${finalAttrs.pname}-${finalAttrs.version}"}
-
-    substituteInPlace src/gnome-shell/metadata.json.in --replace-fail \
-      '"shell-version": [ "45", "46", "47", "48" ],' \
-      '"shell-version": [ "45", "46", "47", "48", "49" ],'
   '';
 
   nativeBuildInputs = [
