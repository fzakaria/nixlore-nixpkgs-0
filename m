From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] makeHardcodeGsettingsPatch: add default-first lookup mode
Date: Mon, 14 Sep 2026 15:08:46 +0000
Message-ID: <563250.patch.923e692118ba@nixpkgs.nixlore.dev>
In-Reply-To: <563250@nixpkgs.nixlore.dev>
References: <563250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563250/commits/923e692118ba98b23479468d3974e01c4febe530
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing generator always prefers the hardcoded schema directory and
only uses the default schema source as a parent. Some consumers, such as
`gtk3`, need the opposite precedence so environment-driven overrides
continue to work.

Add an opt-in `preferDefaultSchemaSource` mode that first looks up the
schema in the default source and only falls back to the hardcoded
directory when it is missing there. Keep the current hardcoded-first
behavior as the default and cover the new mode with a fixture test.
---
 .../make-hardcode-gsettings-patch/default.nix |  14 +-
 .../hardcode-gsettings-default-first.cocci    | 192 ++++++++++++++++++
 .../make-hardcode-gsettings-patch/default.nix |  14 ++
 .../main.c                                    | 183 +++++++++++++++++
 4 files changed, 402 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/make-hardcode-gsettings-patch/hardcode-gsettings-default-first.cocci
 create mode 100644 pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c

diff --git a/pkgs/build-support/make-hardcode-gsettings-patch/default.nix b/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
index c218a5a4a1ee..e531d91c3770 100644
--- a/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
+++ b/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
@@ -31,6 +31,10 @@
     if optional schema exists. Its invocation will be replaced with TRUE
     for known schemas.
 
+  - `preferDefaultSchemaSource`: when true, generated patches will first
+    look up the schema in the default schema source and only fall back to
+    the hardcoded schema directory if it is missing there.
+
   - `patches`: A list of patches to apply before generating the patch.
 
   Example:
@@ -59,8 +63,16 @@
   patches ? [ ],
   schemaIdToVariableMapping,
   schemaExistsFunction ? null,
+  preferDefaultSchemaSource ? false,
 }:
 
+let
+  spFile =
+    if preferDefaultSchemaSource then
+      ./hardcode-gsettings-default-first.cocci
+    else
+      ./hardcode-gsettings.cocci;
+in
 runCommand "hardcode-gsettings.patch"
   {
     inherit src patches;
@@ -79,6 +91,6 @@ runCommand "hardcode-gsettings.patch"
     cp ${builtins.toFile "glib-schema-exists-function.json" (builtins.toJSON schemaExistsFunction)} ./glib-schema-exists-function.json
     git init
     git add -A
-    spatch --sp-file "${./hardcode-gsettings.cocci}" --dir . --in-place
+    spatch --sp-file "${spFile}" --dir . --in-place
     git diff > "$out"
   ''
diff --git a/pkgs/build-support/make-hardcode-gsettings-patch/hardcode-gsettings-default-first.cocci b/pkgs/build-support/make-hardcode-gsettings-patch/hardcode-gsettings-default-first.cocci
new file mode 100644
index 000000000000..ac88ae2a4f0b
--- /dev/null
+++ b/pkgs/build-support/make-hardcode-gsettings-patch/hardcode-gsettings-default-first.cocci
@@ -0,0 +1,192 @@
+/**
+ * Since Nix does not have a standard location like /usr/share where GSettings system
+ * could look for schemas, we need to point the software to a correct location somehow.
+ * For executables, we handle this using wrappers but this is not an option for libraries like e-d-s.
+ * Instead, we patch the source code to look for the schema in a schema source
+ * through a hardcoded path to the schema.
+ *
+ * This variant keeps the default schema source first and only falls back to a hardcoded
+ * directory when the schema is missing there.
+ *
+ * For each schema id referenced in the source code (e.g. org.gnome.evolution),
+ * a variable name such as `EVOLUTION` must be provided in the ./glib-schema-to-var.json JSON file.
+ * It will end up in the resulting patch as `@EVOLUTION@` placeholder, which should be replaced at build time
+ * with a path to the directory containing a `gschemas.compiled` file that includes the schema.
+ */
+
+@initialize:python@
+@@
+import json
+
+cpp_constants = {}
+
+def register_cpp_constant(const_name, val):
+    cpp_constants[const_name] = val.strip()
+
+def resolve_cpp_constant(const_name):
+    return cpp_constants.get(const_name, const_name)
+
+with open("./glib-schema-to-var.json") as mapping_file:
+    schema_to_var = json.load(mapping_file);
+
+def get_schema_directory(schema_id):
+    # Sometimes the schema id is referenced using C preprocessor #define constant in the same file
+    # let’s try to resolve it first.
+    schema_id = resolve_cpp_constant(schema_id.strip()).strip('"')
+    if schema_id in schema_to_var:
+        return f'"@{schema_to_var[schema_id]}@"'
+    raise Exception(f"Unknown schema path {schema_id!r}, please add it to ./glib-schema-to-var.json")
+
+
+@script:python schema_exists_fn@
+fn;
+@@
+import json
+
+with open("./glib-schema-exists-function.json") as fn_file:
+    if (fn := json.load(fn_file)):
+        coccinelle.fn = fn
+
+
+@find_cpp_constants@
+identifier const_name;
+expression val;
+@@
+
+#define const_name val
+
+@script:python record_cpp_constants depends on find_cpp_constants@
+const_name << find_cpp_constants.const_name;
+val << find_cpp_constants.val;
+@@
+
+register_cpp_constant(const_name, val)
+
+
+@depends on ever record_cpp_constants || never record_cpp_constants@
+// We want to run after #define constants have been collected but even if there are no #defines.
+expression SCHEMA_ID;
+expression settings;
+// Coccinelle does not like autocleanup macros in + sections,
+// let’s use fresh id with concatenation to produce the code as a string.
+fresh identifier schema_source_decl = "g_autoptr(GSettingsSchemaSource) " ## "schema_source = NULL";
+fresh identifier schema_decl = "g_autoptr(GSettingsSchema) " ## "schema = NULL";
+fresh identifier SCHEMA_DIRECTORY = script:python(SCHEMA_ID) { get_schema_directory(SCHEMA_ID) };
+@@
+-settings = g_settings_new(SCHEMA_ID);
++{
++	GSettingsSchemaSource *default_schema_source;
++	schema_source_decl;
++	schema_decl;
++	default_schema_source = g_settings_schema_source_get_default();
++	if (default_schema_source != NULL)
++		schema = g_settings_schema_source_lookup(default_schema_source, SCHEMA_ID, TRUE);
++	if (schema == NULL) {
++		schema_source = g_settings_schema_source_new_from_directory(SCHEMA_DIRECTORY,
++		                                                            default_schema_source,
++		                                                            TRUE,
++		                                                            NULL);
++		schema = g_settings_schema_source_lookup(schema_source, SCHEMA_ID, FALSE);
++	}
++	settings = g_settings_new_full(schema, NULL, NULL);
++}
+
+
+@depends on ever record_cpp_constants || never record_cpp_constants@
+// We want to run after #define constants have been collected but even if there are no #defines.
+expression SCHEMA_ID;
+expression settings;
+expression BACKEND;
+// Coccinelle does not like autocleanup macros in + sections,
+// let’s use fresh id with concatenation to produce the code as a string.
+fresh identifier schema_source_decl = "g_autoptr(GSettingsSchemaSource) " ## "schema_source = NULL";
+fresh identifier schema_decl = "g_autoptr(GSettingsSchema) " ## "schema = NULL";
+fresh identifier SCHEMA_DIRECTORY = script:python(SCHEMA_ID) { get_schema_directory(SCHEMA_ID) };
+@@
+-settings = g_settings_new_with_backend(SCHEMA_ID, BACKEND);
++{
++   GSettingsSchemaSource *default_schema_source;
++   schema_source_decl;
++   schema_decl;
++   default_schema_source = g_settings_schema_source_get_default();
++   if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source, SCHEMA_ID, TRUE);
++   if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory(SCHEMA_DIRECTORY,
++		                                                            default_schema_source,
++		                                                            TRUE,
++		                                                            NULL);
++      schema = g_settings_schema_source_lookup(schema_source, SCHEMA_ID, FALSE);
++   }
++   settings = g_settings_new_full(schema, BACKEND, NULL);
++}
+
+
+@depends on ever record_cpp_constants || never record_cpp_constants@
+// We want to run after #define constants have been collected but even if there are no #defines.
+expression SCHEMA_ID;
+expression settings;
+expression BACKEND;
+expression PATH;
+// Coccinelle does not like autocleanup macros in + sections,
+// let’s use fresh id with concatenation to produce the code as a string.
+fresh identifier schema_source_decl = "g_autoptr(GSettingsSchemaSource) " ## "schema_source = NULL";
+fresh identifier schema_decl = "g_autoptr(GSettingsSchema) " ## "schema = NULL";
+fresh identifier SCHEMA_DIRECTORY = script:python(SCHEMA_ID) { get_schema_directory(SCHEMA_ID) };
+@@
+-settings = g_settings_new_with_backend_and_path(SCHEMA_ID, BACKEND, PATH);
++{
++   GSettingsSchemaSource *default_schema_source;
++   schema_source_decl;
++   schema_decl;
++   default_schema_source = g_settings_schema_source_get_default();
++   if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source, SCHEMA_ID, TRUE);
++   if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory(SCHEMA_DIRECTORY,
++		                                                            default_schema_source,
++		                                                            TRUE,
++		                                                            NULL);
++      schema = g_settings_schema_source_lookup(schema_source, SCHEMA_ID, FALSE);
++   }
++   settings = g_settings_new_full(schema, BACKEND, PATH);
++}
+
+
+@depends on ever record_cpp_constants || never record_cpp_constants@
+// We want to run after #define constants have been collected but even if there are no #defines.
+expression SCHEMA_ID;
+expression settings;
+expression PATH;
+// Coccinelle does not like autocleanup macros in + sections,
+// let’s use fresh id with concatenation to produce the code as a string.
+fresh identifier schema_source_decl = "g_autoptr(GSettingsSchemaSource) " ## "schema_source = NULL";
+fresh identifier schema_decl = "g_autoptr(GSettingsSchema) " ## "schema = NULL";
+fresh identifier SCHEMA_DIRECTORY = script:python(SCHEMA_ID) { get_schema_directory(SCHEMA_ID) };
+@@
+-settings = g_settings_new_with_path(SCHEMA_ID, PATH);
++{
++   GSettingsSchemaSource *default_schema_source;
++   schema_source_decl;
++   schema_decl;
++   default_schema_source = g_settings_schema_source_get_default();
++   if (default_schema_source != NULL)
++      schema = g_settings_schema_source_lookup(default_schema_source, SCHEMA_ID, TRUE);
++   if (schema == NULL) {
++      schema_source = g_settings_schema_source_new_from_directory(SCHEMA_DIRECTORY,
++		                                                            default_schema_source,
++		                                                            TRUE,
++		                                                            NULL);
++      schema = g_settings_schema_source_lookup(schema_source, SCHEMA_ID, FALSE);
++   }
++   settings = g_settings_new_full(schema, NULL, PATH);
++}
+
+
+@replace_schema_exists_fns depends on ever record_cpp_constants || never record_cpp_constants@
+// We want to run after #define constants have been collected but even if there are no #defines.
+expression SCHEMA_ID;
+identifier schema_exists_fn.fn;
+@@
+-fn(SCHEMA_ID)
++TRUE
diff --git a/pkgs/test/make-hardcode-gsettings-patch/default.nix b/pkgs/test/make-hardcode-gsettings-patch/default.nix
index 2bf63f56aa46..f6d6e9c61224 100644
--- a/pkgs/test/make-hardcode-gsettings-patch/default.nix
+++ b/pkgs/test/make-hardcode-gsettings-patch/default.nix
@@ -66,6 +66,20 @@ in
     expected = ./fixtures/example-project-patched;
   };
 
+  defaultFirst = mkTest {
+    name = "default-first";
+    src = ./fixtures/example-project;
+    args = {
+      schemaIdToVariableMapping = {
+        "org.gnome.evolution-data-server.addressbook" = "EDS";
+        "org.gnome.evolution.calendar" = "EVO";
+        "org.gnome.seahorse.nautilus.window" = "SEANAUT";
+      };
+      preferDefaultSchemaSource = true;
+    };
+    expected = ./fixtures/example-project-patched-default-first;
+  };
+
   patches = mkTest {
     name = "patches";
     src = ./fixtures/example-project-wrapped-settings-constructor;
diff --git a/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c b/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c
new file mode 100644
index 000000000000..0562f5405a57
--- /dev/null
+++ b/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c
@@ -0,0 +1,183 @@
+#include <gio/gio.h>
+#include <glib-object.h>
+
+void schema_id_literal() {
+  GSettings *settings;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.evolution-data-server.addressbook", TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@EDS@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, "org.gnome.evolution-data-server.addressbook", FALSE);
+    }
+    settings = g_settings_new_full(schema, NULL, NULL);
+  }
+  g_object_unref(settings);
+}
+
+#define SELF_UID_PATH_ID "org.gnome.evolution-data-server.addressbook"
+int schema_id_from_constant() {
+  GSettings *settings;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, SELF_UID_PATH_ID, TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@EDS@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, SELF_UID_PATH_ID, FALSE);
+    }
+    settings = g_settings_new_full(schema, NULL, NULL);
+  }
+  g_object_unref(settings);
+}
+
+void schema_id_autoptr() {
+  g_autoptr(GSettings) settings = NULL;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.evolution.calendar", TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@EVO@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, "org.gnome.evolution.calendar", FALSE);
+    }
+    settings = g_settings_new_full(schema, NULL, NULL);
+  }
+}
+
+void schema_id_with_backend() {
+  GSettings *settings;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.evolution-data-server.addressbook", TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@EDS@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, "org.gnome.evolution-data-server.addressbook", FALSE);
+    }
+    settings = g_settings_new_full(schema, g_settings_backend_get_default(), NULL);
+  }
+  g_object_unref(settings);
+}
+
+void schema_id_with_backend_and_path() {
+  GSettings *settings;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.seahorse.nautilus.window", TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@SEANAUT@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, "org.gnome.seahorse.nautilus.window", FALSE);
+    }
+    settings = g_settings_new_full(schema, g_settings_backend_get_default(), "/org/gnome/seahorse/nautilus/windows/123/");
+  }
+  g_object_unref(settings);
+}
+
+void schema_id_with_path() {
+  GSettings *settings;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.seahorse.nautilus.window", TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@SEANAUT@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, "org.gnome.seahorse.nautilus.window", FALSE);
+    }
+    settings = g_settings_new_full(schema, NULL, "/org/gnome/seahorse/nautilus/windows/123/");
+  }
+  g_object_unref(settings);
+}
+
+void exists_fn_guard() {
+  if (!e_ews_common_utils_gsettings_schema_exists("org.gnome.evolution.calendar")) {
+    return;
+  }
+
+  g_autoptr(GSettings) settings = NULL;
+  {
+    GSettingsSchemaSource *default_schema_source;
+    g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+    g_autoptr(GSettingsSchema) schema = NULL;
+    default_schema_source = g_settings_schema_source_get_default();
+    if (default_schema_source != NULL)
+      schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.evolution.calendar", TRUE);
+    if (schema == NULL) {
+      schema_source = g_settings_schema_source_new_from_directory("@EVO@", default_schema_source, TRUE, NULL);
+      schema = g_settings_schema_source_lookup(schema_source, "org.gnome.evolution.calendar", FALSE);
+    }
+    settings = g_settings_new_full(schema, NULL, NULL);
+  }
+}
+
+void exists_fn_nested() {
+  if (e_ews_common_utils_gsettings_schema_exists("org.gnome.evolution.calendar")) {
+    g_autoptr(GSettings) settings = NULL;
+    {
+      GSettingsSchemaSource *default_schema_source;
+      g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+      g_autoptr(GSettingsSchema) schema = NULL;
+      default_schema_source = g_settings_schema_source_get_default();
+      if (default_schema_source != NULL)
+        schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.evolution.calendar", TRUE);
+      if (schema == NULL) {
+        schema_source = g_settings_schema_source_new_from_directory("@EVO@", default_schema_source, TRUE, NULL);
+        schema = g_settings_schema_source_lookup(schema_source, "org.gnome.evolution.calendar", FALSE);
+      }
+      settings = g_settings_new_full(schema, NULL, NULL);
+    }
+  }
+}
+
+void exists_fn_unknown() {
+  if (e_ews_common_utils_gsettings_schema_exists("org.gnome.foo")) {
+    g_autoptr(GSettings) settings = NULL;
+    {
+      GSettingsSchemaSource *default_schema_source;
+      g_autoptr(GSettingsSchemaSource) schema_source = NULL;
+      g_autoptr(GSettingsSchema) schema = NULL;
+      default_schema_source = g_settings_schema_source_get_default();
+      if (default_schema_source != NULL)
+        schema = g_settings_schema_source_lookup(default_schema_source, "org.gnome.evolution.calendar", TRUE);
+      if (schema == NULL) {
+        schema_source = g_settings_schema_source_new_from_directory("@EVO@", default_schema_source, TRUE, NULL);
+        schema = g_settings_schema_source_lookup(schema_source, "org.gnome.evolution.calendar", FALSE);
+      }
+      settings = g_settings_new_full(schema, NULL, NULL);
+    }
+  }
+}
+
+int main() {
+  schema_id_literal();
+  schema_id_from_constant();
+  schema_id_autoptr();
+  schema_id_with_backend();
+  schema_id_with_backend_and_path();
+  schema_id_with_path();
+  exists_fn_guard();
+  exists_fn_nested();
+  exists_fn_unknown();
+
+  return 0;
+}
