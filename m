From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp3: fix Darwin build
Date: Sat, 25 Apr 2026 21:41:20 +0000
Message-ID: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
In-Reply-To: <513484@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484/commits/4f6ad581f9181cfdc177300884f63b0f95a42e6d
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable `gimp3` on Linux and Darwin so it can evaluate and build on macOS.
- Add `libxcursor` only on Darwin to satisfy GIMP's Darwin dependency.
- Adapt nixpkgs' Darwin test environment: upstream's macOS packaging job builds
  and installs a fixed prefix without running this suite, while nixpkgs runs
  the checks from a temporary build tree.
  - Restore the user/system Script-Fu path invariant expected by GIMP.
  - Add generated libgimp C-test plug-ins to Darwin's temporary rpath set.
- Set Darwin-only `GIMP_NO_WRAPPER=1` so GIMP preserves nixpkgs' relocatable
  runtime paths.

Assisted-by: Cursor (GPT-5.6 Luna)
---
 pkgs/applications/graphics/gimp/default.nix   | 19 ++++++++++++++++++-
 .../graphics/gimp/gimp-c-test-rpath-env.patch |  7 +++++++
 .../gimp/gimp-testing-scriptfu-path.patch     | 18 ++++++++++++++++++
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/graphics/gimp/gimp-c-test-rpath-env.patch
 create mode 100644 pkgs/applications/graphics/gimp/gimp-testing-scriptfu-path.patch

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 333a5328851a..ebf96e7c4d1e 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -52,6 +52,7 @@
   appstream,
   desktop-file-utils,
   libxpm,
+  libxcursor,
   libxmu,
   glib-networking,
   json-glib,
@@ -117,6 +118,17 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./tests-dbus-conf.patch {
       session_conf = "${dbus.out}/share/dbus-1/session.conf";
     })
+
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Upstream's macOS packaging job builds and installs a fixed prefix without
+    # running this test suite; nixpkgs runs these checks from a temporary build tree.
+    # Keep Script-Fu's testing path compatible with its two-directory lookup.
+    ./gimp-testing-scriptfu-path.patch
+
+    # nixpkgs's C tests run copied plug-ins from the temporary build directory, so
+    # their Darwin rpaths need patching; upstream's macOS job does not run this suite.
+    ./gimp-c-test-rpath-env.patch
   ];
 
   nativeBuildInputs = [
@@ -212,6 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
     gjs
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libxcursor
     llvmPackages.openmp
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -315,6 +328,10 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     }"
     --suffix XDG_DATA_DIRS : "${adwaita-icon-theme}/share")
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Prevent GIMP from overriding the relocatable runtime paths set by Nix.
+    gappsWrapperArgs+=(--set GIMP_NO_WRAPPER 1)
   '';
 
   postFixup = ''
@@ -351,7 +368,7 @@ stdenv.mkDerivation (finalAttrs: {
       bddvlpr
     ];
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     # Build invokes built binary to convert assets, binary hangs during plugin loading on big-endian platforms (s390x, ppc64)
     # https://gitlab.gnome.org/GNOME/gimp/-/issues/12522
     broken = stdenv.hostPlatform.isBigEndian;
diff --git a/pkgs/applications/graphics/gimp/gimp-c-test-rpath-env.patch b/pkgs/applications/graphics/gimp/gimp-c-test-rpath-env.patch
new file mode 100644
index 000000000000..429f9aecd983
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/gimp-c-test-rpath-env.patch
@@ -0,0 +1,7 @@
+--- a/libgimp/tests/meson.build
++++ b/libgimp/tests/meson.build
+@@ -60,1 +60,3 @@
+-  plugin_executables += [meson.current_build_dir() / 'c-tests' / basename / fs.name(c_test_exe.full_path())]
++  c_test_plugin = meson.current_build_dir() / 'c-tests' / basename / fs.name(c_test_exe.full_path())
++  test_env.append('GIMP_TEMP_UPDATE_RPATH', c_test_plugin)
++  plugin_executables += [c_test_plugin]
diff --git a/pkgs/applications/graphics/gimp/gimp-testing-scriptfu-path.patch b/pkgs/applications/graphics/gimp/gimp-testing-scriptfu-path.patch
new file mode 100644
index 000000000000..dce198f914c7
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/gimp-testing-scriptfu-path.patch
@@ -0,0 +1,18 @@
+--- a/libgimpconfig/gimpconfig-path.c
++++ b/libgimpconfig/gimpconfig-path.c
+@@ -214,9 +214,11 @@ gimp_config_build_data_path (const gchar *name)
+   if (g_getenv ("GIMP_TESTING_ABS_TOP_SRCDIR"))
+     /* Unit-testing mode: the source directory is where data is found. */
+-    return g_strconcat (g_getenv ("GIMP_TESTING_ABS_TOP_SRCDIR"),
+-                        G_DIR_SEPARATOR_S, "data",
+-                        G_DIR_SEPARATOR_S, name,
+-                        NULL);
++    return g_strconcat ("${gimp_dir}", G_DIR_SEPARATOR_S, name,
++                        G_SEARCHPATH_SEPARATOR_S,
++                        g_getenv ("GIMP_TESTING_ABS_TOP_SRCDIR"),
++                        G_DIR_SEPARATOR_S, "data",
++                        G_DIR_SEPARATOR_S, name,
++                        NULL);
+   else
+     return g_strconcat ("${gimp_dir}", G_DIR_SEPARATOR_S, name,
+                         G_SEARCHPATH_SEPARATOR_S,
