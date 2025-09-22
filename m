From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder: 1.4.4 -> 1.4.6
Date: Mon, 22 Sep 2025 19:36:15 +0000
Message-ID: <445311.patch.c838ba03c415@nixpkgs.nixlore.dev>
In-Reply-To: <445311@nixpkgs.nixlore.dev>
References: <445311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445311/commits/c838ba03c415ade041fbd8e18edb3dc4dc485940
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/flatpak-builder/default.nix         |  37 +----
 .../tools/flatpak-builder/fix-paths.patch     | 151 ------------------
 pkgs/top-level/all-packages.nix               |   4 +-
 3 files changed, 8 insertions(+), 184 deletions(-)
 delete mode 100644 pkgs/development/tools/flatpak-builder/fix-paths.patch

diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index 9f26830f9833..a94eedccb29e 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -17,11 +17,7 @@
 
   acl,
   appstream,
-  breezy,
-  binutils,
   bzip2,
-  coreutils,
-  cpio,
   curl,
   debugedit,
   elfutils,
@@ -31,20 +27,16 @@
   glibcLocales,
   gnumake,
   gnupg,
-  gnutar,
   json-glib,
   libcap,
   libyaml,
   ostree,
-  patch,
-  rpm,
-  unzip,
   attr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak-builder";
-  version = "1.4.4";
+  version = "1.4.6";
 
   outputs = [
     "out"
@@ -56,29 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
   # fetchFromGitHub fetches an archive which does not contain the full source (https://github.com/flatpak/flatpak-builder/issues/558)
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak-builder/releases/download/${finalAttrs.version}/flatpak-builder-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3CcVk5S6qiy1I/Uvh0Ry/1DRYZgyMyZMoqIuhQdB7Ho=";
+    hash = "sha256-qODlxSI3y79zKVfhQeykl6LqemSrIMASrrf5LBbqE7E=";
   };
 
   patches = [
     # patch taken from gtk_doc
     ./respect-xml-catalog-files-var.patch
 
-    # Hardcode paths
-    (replaceVars ./fix-paths.patch {
-      brz = "${breezy}/bin/brz";
-      cp = "${coreutils}/bin/cp";
-      patch = "${patch}/bin/patch";
-      tar = "${gnutar}/bin/tar";
-      unzip = "${unzip}/bin/unzip";
-      rpm2cpio = "${rpm}/bin/rpm2cpio";
-      cpio = "${cpio}/bin/cpio";
-      git = "${gitMinimal}/bin/git";
-      rofilesfuse = "${ostree}/bin/rofiles-fuse";
-      strip = "${binutils}/bin/strip";
-      eustrip = "${elfutils}/bin/eu-strip";
-      euelfcompress = "${elfutils}/bin/eu-elfcompress";
-    })
-
     (replaceVars ./fix-test-paths.patch {
       inherit glibcLocales;
     })
@@ -136,12 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     installedTestsDependencies = [
-      gnupg
-      ostree
-      gnumake
+      appstream
       attr
+      gitMinimal
+      gnumake
+      gnupg
       libxml2
-      appstream
+      ostree
     ];
 
     tests = {
diff --git a/pkgs/development/tools/flatpak-builder/fix-paths.patch b/pkgs/development/tools/flatpak-builder/fix-paths.patch
deleted file mode 100644
index 10b630156681..000000000000
--- a/pkgs/development/tools/flatpak-builder/fix-paths.patch
+++ /dev/null
@@ -1,151 +0,0 @@
-diff --git a/src/builder-context.c b/src/builder-context.c
-index dde12790..3a379297 100644
---- a/src/builder-context.c
-+++ b/src/builder-context.c
-@@ -256,7 +256,7 @@ builder_context_init (BuilderContext *self)
-   g_autofree char *path = NULL;
- 
-   self->rofiles_file_lock = init;
--  path = g_find_program_in_path ("rofiles-fuse");
-+  path = g_find_program_in_path ("@rofilesfuse@");
-   self->have_rofiles = path != NULL;
- }
- 
-@@ -800,7 +800,7 @@ builder_context_enable_rofiles (BuilderContext *self,
-   g_autoptr(GFile) rofiles_base = NULL;
-   g_autoptr(GFile) rofiles_dir = NULL;
-   g_autofree char *tmpdir_name = NULL;
--  char *argv[] = { "rofiles-fuse",
-+  char *argv[] = { "@rofilesfuse@",
-                    "-o",
-                    "kernel_cache,entry_timeout=60,attr_timeout=60,splice_write,splice_move",
-                    (char *)flatpak_file_get_path_cached (self->app_dir),
-diff --git a/src/builder-git.c b/src/builder-git.c
-index ef517adb..6ab095f0 100644
---- a/src/builder-git.c
-+++ b/src/builder-git.c
-@@ -44,7 +44,7 @@ git (GFile   *dir,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (dir, output, flags, error, "git", ap);
-+  res = flatpak_spawn (dir, output, flags, error, "@git@", ap);
-   va_end (ap);
- 
-   return res;
-@@ -58,7 +58,7 @@ cp (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "cp", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@cp@", ap);
-   va_end (ap);
- 
-   return res;
-diff --git a/src/builder-source-archive.c b/src/builder-source-archive.c
-index ed66d5b..9ca9486 100644
---- a/src/builder-source-archive.c
-+++ b/src/builder-source-archive.c
-@@ -484,7 +484,7 @@ tar (GFile   *dir,
-   va_list ap;
-
-   va_start (ap, error);
--  res = flatpak_spawn (dir, NULL, 0, error, "tar", ap);
-+  res = flatpak_spawn (dir, NULL, 0, error, "@tar@", ap);
-   va_end (ap);
-
-   return res;
-@@ -496,7 +496,7 @@ unzip (GFile       *dir,
-        GError     **error)
- {
-   gboolean res;
--  const char *argv[] = { "unzip", "-q", zip_path, NULL };
-+  const char *argv[] = { "@unzip@", "-q", zip_path, NULL };
-
-   res = flatpak_spawnv (dir, NULL, 0, error, argv, NULL);
-
-@@ -522,7 +522,7 @@ unrpm (GFile   *dir,
-        GError **error)
- {
-   gboolean res;
--  const gchar *argv[] = { "sh", "-c", "rpm2cpio \"$1\" | cpio -i -d",
-+  const gchar *argv[] = { "sh", "-c", "@rpm2cpio@ \"$1\" | @cpio@ -i -d",
-       "sh", /* shell's $0 */
-       rpm_path, /* shell's $1 */
-       NULL };
-@@ -677,7 +677,7 @@ git (GFile   *dir,
-   va_list ap;
-
-   va_start (ap, error);
--  res = flatpak_spawn (dir, NULL, 0, error, "git", ap);
-+  res = flatpak_spawn (dir, NULL, 0, error, "@git@", ap);
-   va_end (ap);
-
-   return res;
-diff --git a/src/builder-source-bzr.c b/src/builder-source-bzr.c
-index ceeec94a..8abe6f53 100644
---- a/src/builder-source-bzr.c
-+++ b/src/builder-source-bzr.c
-@@ -124,7 +124,7 @@ bzr (GFile   *dir,
-   gboolean res;
-   va_list ap;
- 
--  brz = g_find_program_in_path ("brz");
-+  brz = g_find_program_in_path ("@brz@");
- 
-   va_start (ap, error);
-   res = flatpak_spawn (dir, output, 0, error, brz ? brz : "bzr", ap);
-diff --git a/src/builder-source-patch.c b/src/builder-source-patch.c
-index 8721e1e4..d7f4d840 100644
---- a/src/builder-source-patch.c
-+++ b/src/builder-source-patch.c
-@@ -247,15 +247,15 @@ patch (GFile      *dir,
- 
-   args = g_ptr_array_new ();
-   if (use_git) {
--    g_ptr_array_add (args, "git");
-+    g_ptr_array_add (args, "@git@");
-     g_ptr_array_add (args, "apply");
-     g_ptr_array_add (args, "-v");
-   } else if (use_git_am) {
--    g_ptr_array_add (args, "git");
-+    g_ptr_array_add (args, "@git@");
-     g_ptr_array_add (args, "am");
-     g_ptr_array_add (args, "--keep-cr");
-   } else {
--    g_ptr_array_add (args, "patch");
-+    g_ptr_array_add (args, "@patch@");
-   }
-   for (i = 0; extra_options != NULL && extra_options[i] != NULL; i++)
-     g_ptr_array_add (args, (gchar *) extra_options[i]);
-diff --git a/src/builder-utils.c b/src/builder-utils.c
-index f1c06db5..2e3347c5 100644
---- a/src/builder-utils.c
-+++ b/src/builder-utils.c
-@@ -149,7 +149,7 @@ strip (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "strip", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@strip@", ap);
-   va_end (ap);
- 
-   return res;
-@@ -163,7 +163,7 @@ eu_strip (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "eu-strip", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@eustrip@", ap);
-   va_end (ap);
- 
-   return res;
-@@ -177,7 +177,7 @@ eu_elfcompress (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "eu-elfcompress", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@euelfcompress@", ap);
-   va_end (ap);
- 
-   return res;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0aa6e787e188..52aae83b7843 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2817,9 +2817,7 @@ with pkgs;
   flannel = callPackage ../tools/networking/flannel { };
   cni-plugin-flannel = callPackage ../tools/networking/flannel/plugin.nix { };
 
-  flatpak-builder = callPackage ../development/tools/flatpak-builder {
-    binutils = binutils-unwrapped;
-  };
+  flatpak-builder = callPackage ../development/tools/flatpak-builder { };
 
   fltrdr = callPackage ../tools/misc/fltrdr {
     icu = icu63;
