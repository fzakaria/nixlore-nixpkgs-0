From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder: 1.4.4 -> 1.4.6
Date: Sun, 02 Nov 2025 01:07:53 +0000
Message-ID: <457681.patch.63d682f13561@nixpkgs.nixlore.dev>
In-Reply-To: <457681@nixpkgs.nixlore.dev>
References: <457681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457681/commits/63d682f13561fe887851537b6a0b3dafbe21a87d
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/flatpak-builder/default.nix         |  9 ++-
 .../tools/flatpak-builder/fix-paths.patch     | 75 ++++++++++++-------
 2 files changed, 54 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index 9f26830f9833..1498288c6ed5 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -33,18 +33,18 @@
   gnupg,
   gnutar,
   json-glib,
+  libarchive,
   libcap,
   libyaml,
   ostree,
   patch,
   rpm,
-  unzip,
   attr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak-builder";
-  version = "1.4.4";
+  version = "1.4.6";
 
   outputs = [
     "out"
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   # fetchFromGitHub fetches an archive which does not contain the full source (https://github.com/flatpak/flatpak-builder/issues/558)
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak-builder/releases/download/${finalAttrs.version}/flatpak-builder-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3CcVk5S6qiy1I/Uvh0Ry/1DRYZgyMyZMoqIuhQdB7Ho=";
+    hash = "sha256-qODlxSI3y79zKVfhQeykl6LqemSrIMASrrf5LBbqE7E=";
   };
 
   patches = [
@@ -65,11 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Hardcode paths
     (replaceVars ./fix-paths.patch {
+      appstreamcli = "${appstream}/bin/appstreamcli";
+      bsdunzip = "${libarchive}/bin/bsdunzip";
       brz = "${breezy}/bin/brz";
       cp = "${coreutils}/bin/cp";
       patch = "${patch}/bin/patch";
       tar = "${gnutar}/bin/tar";
-      unzip = "${unzip}/bin/unzip";
       rpm2cpio = "${rpm}/bin/rpm2cpio";
       cpio = "${cpio}/bin/cpio";
       git = "${gitMinimal}/bin/git";
diff --git a/pkgs/development/tools/flatpak-builder/fix-paths.patch b/pkgs/development/tools/flatpak-builder/fix-paths.patch
index 10b630156681..0b8deac675ed 100644
--- a/pkgs/development/tools/flatpak-builder/fix-paths.patch
+++ b/pkgs/development/tools/flatpak-builder/fix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/src/builder-context.c b/src/builder-context.c
-index dde12790..3a379297 100644
+index 4458a229..44497610 100644
 --- a/src/builder-context.c
 +++ b/src/builder-context.c
-@@ -256,7 +256,7 @@ builder_context_init (BuilderContext *self)
+@@ -263,7 +263,7 @@ builder_context_init (BuilderContext *self)
    g_autofree char *path = NULL;
  
    self->rofiles_file_lock = init;
@@ -11,17 +11,17 @@ index dde12790..3a379297 100644
    self->have_rofiles = path != NULL;
  }
  
-@@ -800,7 +800,7 @@ builder_context_enable_rofiles (BuilderContext *self,
+@@ -888,7 +888,7 @@ builder_context_enable_rofiles (BuilderContext *self,
    g_autoptr(GFile) rofiles_base = NULL;
    g_autoptr(GFile) rofiles_dir = NULL;
    g_autofree char *tmpdir_name = NULL;
 -  char *argv[] = { "rofiles-fuse",
 +  char *argv[] = { "@rofilesfuse@",
                     "-o",
-                    "kernel_cache,entry_timeout=60,attr_timeout=60,splice_write,splice_move",
-                    (char *)flatpak_file_get_path_cached (self->app_dir),
+                    (
+                     "kernel_cache,entry_timeout=60,attr_timeout=60"
 diff --git a/src/builder-git.c b/src/builder-git.c
-index ef517adb..6ab095f0 100644
+index b1f14063..33c84609 100644
 --- a/src/builder-git.c
 +++ b/src/builder-git.c
 @@ -44,7 +44,7 @@ git (GFile   *dir,
@@ -42,29 +42,42 @@ index ef517adb..6ab095f0 100644
    va_end (ap);
  
    return res;
+diff --git a/src/builder-manifest.c b/src/builder-manifest.c
+index 0fc94ebe..ab228fd2 100644
+--- a/src/builder-manifest.c
++++ b/src/builder-manifest.c
+@@ -2431,7 +2431,7 @@ appstreamcli_compose (GError             **error,
+   va_list ap;
+ 
+   args = g_ptr_array_new_with_free_func (g_free);
+-  g_ptr_array_add (args, g_strdup ("appstreamcli"));
++  g_ptr_array_add (args, g_strdup ("@appstreamcli@"));
+   g_ptr_array_add (args, g_strdup ("compose"));
+ 
+   if (as_url_policy == BUILDER_AS_URL_POLICY_FULL)
 diff --git a/src/builder-source-archive.c b/src/builder-source-archive.c
-index ed66d5b..9ca9486 100644
+index b45b17bf..0270c709 100644
 --- a/src/builder-source-archive.c
 +++ b/src/builder-source-archive.c
-@@ -484,7 +484,7 @@ tar (GFile   *dir,
+@@ -495,7 +495,7 @@ tar (GFile   *dir,
    va_list ap;
-
+ 
    va_start (ap, error);
 -  res = flatpak_spawn (dir, NULL, 0, error, "tar", ap);
 +  res = flatpak_spawn (dir, NULL, 0, error, "@tar@", ap);
    va_end (ap);
-
+ 
    return res;
-@@ -496,7 +496,7 @@ unzip (GFile       *dir,
+@@ -507,7 +507,7 @@ unzip (GFile       *dir,
         GError     **error)
  {
    gboolean res;
--  const char *argv[] = { "unzip", "-q", zip_path, NULL };
-+  const char *argv[] = { "@unzip@", "-q", zip_path, NULL };
-
+-  const char *argv[] = { "bsdunzip", "-q", zip_path, NULL };
++  const char *argv[] = { "@bsdunzip@", "-q", zip_path, NULL };
+ 
    res = flatpak_spawnv (dir, NULL, 0, error, argv, NULL);
-
-@@ -522,7 +522,7 @@ unrpm (GFile   *dir,
+ 
+@@ -533,7 +533,7 @@ unrpm (GFile   *dir,
         GError **error)
  {
    gboolean res;
@@ -73,17 +86,17 @@ index ed66d5b..9ca9486 100644
        "sh", /* shell's $0 */
        rpm_path, /* shell's $1 */
        NULL };
-@@ -677,7 +677,7 @@ git (GFile   *dir,
+@@ -688,7 +688,7 @@ git (GFile   *dir,
    va_list ap;
-
+ 
    va_start (ap, error);
 -  res = flatpak_spawn (dir, NULL, 0, error, "git", ap);
 +  res = flatpak_spawn (dir, NULL, 0, error, "@git@", ap);
    va_end (ap);
-
+ 
    return res;
 diff --git a/src/builder-source-bzr.c b/src/builder-source-bzr.c
-index ceeec94a..8abe6f53 100644
+index 244db912..7ae14643 100644
 --- a/src/builder-source-bzr.c
 +++ b/src/builder-source-bzr.c
 @@ -124,7 +124,7 @@ bzr (GFile   *dir,
@@ -96,10 +109,10 @@ index ceeec94a..8abe6f53 100644
    va_start (ap, error);
    res = flatpak_spawn (dir, output, 0, error, brz ? brz : "bzr", ap);
 diff --git a/src/builder-source-patch.c b/src/builder-source-patch.c
-index 8721e1e4..d7f4d840 100644
+index eedd7b29..0a86895e 100644
 --- a/src/builder-source-patch.c
 +++ b/src/builder-source-patch.c
-@@ -247,15 +247,15 @@ patch (GFile      *dir,
+@@ -249,16 +249,16 @@ patch (GFile      *dir,
  
    args = g_ptr_array_new ();
    if (use_git) {
@@ -112,6 +125,7 @@ index 8721e1e4..d7f4d840 100644
 +    g_ptr_array_add (args, "@git@");
      g_ptr_array_add (args, "am");
      g_ptr_array_add (args, "--keep-cr");
+     g_ptr_array_add (args, "--no-gpg-sign");
    } else {
 -    g_ptr_array_add (args, "patch");
 +    g_ptr_array_add (args, "@patch@");
@@ -119,10 +133,10 @@ index 8721e1e4..d7f4d840 100644
    for (i = 0; extra_options != NULL && extra_options[i] != NULL; i++)
      g_ptr_array_add (args, (gchar *) extra_options[i]);
 diff --git a/src/builder-utils.c b/src/builder-utils.c
-index f1c06db5..2e3347c5 100644
+index 7a8b0083..d432b45f 100644
 --- a/src/builder-utils.c
 +++ b/src/builder-utils.c
-@@ -149,7 +149,7 @@ strip (GError **error,
+@@ -151,7 +151,7 @@ strip (GError **error,
    va_list ap;
  
    va_start (ap, error);
@@ -131,7 +145,7 @@ index f1c06db5..2e3347c5 100644
    va_end (ap);
  
    return res;
-@@ -163,7 +163,7 @@ eu_strip (GError **error,
+@@ -165,7 +165,7 @@ eu_strip (GError **error,
    va_list ap;
  
    va_start (ap, error);
@@ -140,7 +154,7 @@ index f1c06db5..2e3347c5 100644
    va_end (ap);
  
    return res;
-@@ -177,7 +177,7 @@ eu_elfcompress (GError **error,
+@@ -179,7 +179,7 @@ eu_elfcompress (GError **error,
    va_list ap;
  
    va_start (ap, error);
@@ -149,3 +163,12 @@ index f1c06db5..2e3347c5 100644
    va_end (ap);
  
    return res;
+@@ -1851,7 +1851,7 @@ appstream_has_version (int major,
+       as_minor == 0 &&
+       as_micro == 0)
+     {
+-      const char * argv[] = { "appstreamcli", "--version", NULL };
++      const char * argv[] = { "@appstreamcli@", "--version", NULL };
+       g_autoptr(GSubprocess) subp = NULL;
+       g_autofree char *out = NULL;
+       g_auto(GStrv) lines = NULL;
