From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-translation-layer: 0-unstable-2025-08-06 -> 0-unstable-2025-09-14
Date: Fri, 12 Sep 2025 07:40:00 +0000
Message-ID: <442288.patch.5319f2d87aac@nixpkgs.nixlore.dev>
In-Reply-To: <442288@nixpkgs.nixlore.dev>
References: <442288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442288/commits/5319f2d87aac87c9f5ad59bbe934a80034eacf67
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configure-art-path.patch                  | 28 ++-----------------
 .../configure-microg-path.patch               | 16 +++++++++++
 .../an/android-translation-layer/package.nix  | 21 +++++++++++---
 3 files changed, 35 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/an/android-translation-layer/configure-microg-path.patch

diff --git a/pkgs/by-name/an/android-translation-layer/configure-art-path.patch b/pkgs/by-name/an/android-translation-layer/configure-art-path.patch
index d14a8f4394f6..59000224c351 100644
--- a/pkgs/by-name/an/android-translation-layer/configure-art-path.patch
+++ b/pkgs/by-name/an/android-translation-layer/configure-art-path.patch
@@ -1,26 +1,11 @@
 diff --git a/meson.build b/meson.build
-index 8f525118..ba8027c2 100644
+index ad776069..ba8027c2 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -9,22 +9,15 @@ add_project_dependencies(incdir_dep, language: 'c')
- cc = meson.get_compiler('c')
- dir_base = meson.current_source_dir()
- builddir_base = meson.current_build_dir()
--# FIXME: make art install a pkgconfig file
--libart_dep = [
--	cc.find_library('art', dirs : [ '/usr' / get_option('libdir') / 'art', '/usr/local' / get_option('libdir') / 'art', get_option('prefix') / get_option('libdir') / 'art' ]),
--     	cc.find_library('nativebridge', dirs : [ '/usr' / get_option('libdir') / 'art', '/usr/local' / get_option('libdir') / 'art', get_option('prefix') / get_option('libdir') / 'art' ])
--]
-+libart_dep = dependency('art-standalone')
- libdl_bio_dep = [
- 	cc.find_library('dl_bio')
- ]
+@@ -16,8 +16,8 @@ libdl_bio_dep = [
  libc_bio_dep = [
  	cc.find_library('c_bio')
  ]
--libandroidfw_dep = [
--	cc.find_library('androidfw', dirs : [ '/usr' / get_option('libdir') / 'art', '/usr/local' / get_option('libdir') / 'art', get_option('prefix') / get_option('libdir') / 'art' ]),
--]
 -if fs.is_file('/usr' / get_option('libdir') / 'java/core-all_classes.jar')
 -  bootclasspath_dir = '/usr' / get_option('libdir') / 'java'
 +if fs.is_file('@artStandalonePackageDir@' / get_option('libdir') / 'java/core-all_classes.jar')
@@ -28,12 +13,3 @@ index 8f525118..ba8027c2 100644
  elif fs.is_file('/usr/local' / get_option('libdir') / 'java/core-all_classes.jar')
    bootclasspath_dir = '/usr/local' / get_option('libdir') / 'java'
  elif fs.is_file(get_option('prefix') / get_option('libdir') / 'java/core-all_classes.jar')
-@@ -179,7 +172,7 @@ libtranslationlayer_so = shared_library('translation_layer_main', [
-                                                                   	dependency('gtk4', version: '>=4.14'), dependency('gl'), dependency('egl'), dependency('wayland-client'), dependency('jni'),
-                                                                   	dependency('libportal'), dependency('sqlite3'), dependency('libavcodec', version: '>=59'), dependency('libdrm'),
-                                                                   	dependency('gudev-1.0'), dependency('libswscale'), dependency('webkitgtk-6.0'),
--                                                                  	libandroidfw_dep, wayland_protos_dep
-+                                                                        libart_dep, wayland_protos_dep
-                                                                   ],
-                                                                   link_with: [ libandroid_so ],
-                                                                   link_args: [
diff --git a/pkgs/by-name/an/android-translation-layer/configure-microg-path.patch b/pkgs/by-name/an/android-translation-layer/configure-microg-path.patch
new file mode 100644
index 000000000000..21e8c3d29016
--- /dev/null
+++ b/pkgs/by-name/an/android-translation-layer/configure-microg-path.patch
@@ -0,0 +1,16 @@
+diff --git a/src/main-executable/main.c b/src/main-executable/main.c
+index 545da00f..2f87447d 100644
+--- a/src/main-executable/main.c
++++ b/src/main-executable/main.c
+@@ -390,7 +390,10 @@ static void open(GtkApplication *app, GFile **files, gint nfiles, const gchar *h
+ 
+ 	ret = stat(MICROG_APK_PATH_LOCAL, &dont_care);
+ 	errno_localdir = errno;
+-	if (!ret) {
++	char *env_microg = getenv("MICROG_APK_PATH");
++	if (env_microg && access(env_microg, F_OK) == 0) {
++	    microg_apk = strdup(env_microg);
++	} else if (stat(MICROG_APK_PATH_LOCAL, &dont_care) == 0) {
+ 		microg_apk = strdup(MICROG_APK_PATH_LOCAL); // for running out of builddir; using strdup so we can always safely call free on this
+ 	} else {
+ 		char *microg_install_dir = malloc(strlen(dex_install_dir) + strlen(REL_MICROG_APK_INSTALL_PATH) + 1); // +1 for NULL
diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index 81be75c2c607..83a21c8439c9 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation {
   pname = "android-translation-layer";
-  version = "0-unstable-2025-08-06";
+  version = "0-unstable-2025-09-03";
 
   src = fetchFromGitLab {
     owner = "android_translation_layer";
     repo = "android_translation_layer";
-    rev = "d52985a6df81d73a8f6dfbdee337f7ff90b724cb";
-    hash = "sha256-fJ8S04YucoCzHiIQdiQd+Il0YGNFsOkSiGWjZKNMTIM=";
+    rev = "cf93a172b9238e6612b778c7ab76013acebf0ef8";
+    hash = "sha256-nnwefW8802ctJRY0aqL+D6MK713eoiQ5K6oVnm5fUOQ=";
   };
 
   patches = [
@@ -51,6 +51,9 @@ stdenv.mkDerivation {
 
     # Patch custon Dex install dir
     ./configure-dex-install-dir.patch
+
+    # Patch atl to load microg apk from custom path
+    ./configure-microg-path.patch
   ];
 
   postPatch = ''
@@ -85,10 +88,20 @@ stdenv.mkDerivation {
     webkitgtk_6_0
   ];
 
+  postInstall = ''
+    install -D $src/com.google.android.gms.apk $out/share/com.google.android.gms.apk
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/android-translation-layer \
       --prefix LD_LIBRARY_PATH : ${art-standalone}/lib/art \
-      --prefix PATH : ${lib.makeBinPath [ bintools ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          art-standalone # dex2oat
+          bintools # addr2line
+        ]
+      } \
+      --set MICROG_APK_PATH "$out/share/com.google.android.gms.apk"
   '';
 
   passthru.tests = {
