From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: move to by-name
Date: Sat, 30 May 2026 17:36:46 +0000
Message-ID: <526047.patch.8c61236de36e@nixpkgs.nixlore.dev>
In-Reply-To: <526047@nixpkgs.nixlore.dev>
References: <526047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526047/commits/8c61236de36e1dbd81fa53535ed28455dd46ae81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
(cherry picked from commit fefc9af5ddf3997b27f9e60b83a8a799145ca6c3)
---
 .../fix-icon-validation.patch                 |  31 +++
 .../fix-sound-validation.patch                |  30 +++
 .../installed-tests-path.patch                |  27 +++
 .../nix-pkgdatadir-env.patch                  |  11 +
 .../by-name/xd/xdg-desktop-portal/package.nix | 210 ++++++++++++++++++
 .../xd/xdg-desktop-portal/trash-test.patch    |  18 ++
 .../libraries/xdg-desktop-portal/default.nix  | 209 -----------------
 .../fix-icon-validation.patch                 |  31 ---
 .../fix-sound-validation.patch                |  30 ---
 .../installed-tests-path.patch                |  27 ---
 .../nix-pkgdatadir-env.patch                  |  11 -
 .../xdg-desktop-portal/trash-test.patch       |  18 --
 pkgs/top-level/all-packages.nix               |   2 -
 13 files changed, 327 insertions(+), 328 deletions(-)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/fix-icon-validation.patch
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/fix-sound-validation.patch
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/installed-tests-path.patch
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/nix-pkgdatadir-env.patch
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/package.nix
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/trash-test.patch
 delete mode 100644 pkgs/development/libraries/xdg-desktop-portal/default.nix
 delete mode 100644 pkgs/development/libraries/xdg-desktop-portal/fix-icon-validation.patch
 delete mode 100644 pkgs/development/libraries/xdg-desktop-portal/fix-sound-validation.patch
 delete mode 100644 pkgs/development/libraries/xdg-desktop-portal/installed-tests-path.patch
 delete mode 100644 pkgs/development/libraries/xdg-desktop-portal/nix-pkgdatadir-env.patch
 delete mode 100644 pkgs/development/libraries/xdg-desktop-portal/trash-test.patch

diff --git a/pkgs/by-name/xd/xdg-desktop-portal/fix-icon-validation.patch b/pkgs/by-name/xd/xdg-desktop-portal/fix-icon-validation.patch
new file mode 100644
index 000000000000..4511b20dae97
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/fix-icon-validation.patch
@@ -0,0 +1,31 @@
+--- a/src/validate-icon.c
++++ b/src/validate-icon.c
+@@ -254,7 +254,7 @@ flatpak_get_bwrap (void)
+ static int
+ rerun_in_sandbox (int input_fd)
+ {
+-  const char * const usrmerged_dirs[] = { "bin", "lib32", "lib64", "lib", "sbin" };
++  const char * const usrmerged_dirs[] = { };
+   g_autoptr(GPtrArray) args = g_ptr_array_new_with_free_func (g_free);
+   g_autofree char* arg_input_fd = NULL;
+   char validate_icon[PATH_MAX + 1];
+@@ -276,8 +276,7 @@ rerun_in_sandbox (int input_fd)
+             "--tmpfs", "/tmp",
+             "--proc", "/proc",
+             "--dev", "/dev",
+-            "--ro-bind", "/usr", "/usr",
+-            "--ro-bind-try", "/etc/ld.so.cache", "/etc/ld.so.cache",
++            "--ro-bind", "@storeDir@", "@storeDir@",
+             "--ro-bind", validate_icon, validate_icon,
+             NULL);
+ 
+@@ -320,6 +319,9 @@ rerun_in_sandbox (int input_fd)
+   if (g_getenv ("G_MESSAGES_PREFIXED"))
+     add_args (args, "--setenv", "G_MESSAGES_PREFIXED", g_getenv ("G_MESSAGES_PREFIXED"), NULL);
+ 
++  if (g_getenv ("GDK_PIXBUF_MODULE_FILE"))
++    add_args (args, "--setenv", "GDK_PIXBUF_MODULE_FILE", g_getenv ("GDK_PIXBUF_MODULE_FILE"), NULL);
++
+   arg_input_fd = g_strdup_printf ("%d", input_fd);
+   add_args (args,
+             validate_icon,
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/fix-sound-validation.patch b/pkgs/by-name/xd/xdg-desktop-portal/fix-sound-validation.patch
new file mode 100644
index 000000000000..3c716d96cde7
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/fix-sound-validation.patch
@@ -0,0 +1,30 @@
+--- a/src/validate-sound.c
++++ b/src/validate-sound.c
+@@ -234,7 +234,7 @@ flatpak_get_bwrap (void)
+ static int
+ rerun_in_sandbox (int input_fd)
+ {
+-  const char * const usrmerged_dirs[] = { "bin", "lib32", "lib64", "lib", "sbin" };
++  const char * const usrmerged_dirs[] = { };
+   int i;
+   g_autoptr(GPtrArray) args = g_ptr_array_new_with_free_func (g_free);
+   char validate_sound[PATH_MAX + 1];
+@@ -255,8 +255,7 @@ rerun_in_sandbox (int input_fd)
+             "--tmpfs", "/tmp",
+             "--proc", "/proc",
+             "--dev", "/dev",
+-            "--ro-bind", "/usr", "/usr",
+-            "--ro-bind-try", "/etc/ld.so.cache", "/etc/ld.so.cache",
++            "--ro-bind", "@storeDir@", "@storeDir@",
+             "--ro-bind", validate_sound, validate_sound,
+             NULL);
+ 
+@@ -299,6 +298,8 @@ rerun_in_sandbox (int input_fd)
+   if (g_getenv ("G_MESSAGES_PREFIXED"))
+     add_args (args, "--setenv", "G_MESSAGES_PREFIXED", g_getenv ("G_MESSAGES_PREFIXED"), NULL);
+ 
++  if (g_getenv ("GST_PLUGIN_SYSTEM_PATH_1_0"))
++    add_args (args, "--setenv", "GST_PLUGIN_SYSTEM_PATH_1_0", g_getenv ("GST_PLUGIN_SYSTEM_PATH_1_0"), NULL);
+ 
+   arg_input_fd = g_strdup_printf ("%d", input_fd);
+   add_args (args, validate_sound, "--fd", arg_input_fd, NULL);
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/installed-tests-path.patch b/pkgs/by-name/xd/xdg-desktop-portal/installed-tests-path.patch
new file mode 100644
index 000000000000..9de427d86307
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/installed-tests-path.patch
@@ -0,0 +1,27 @@
+diff --git a/meson.build b/meson.build
+index 4238adb..d3f89fd 100644
+--- a/meson.build
++++ b/meson.build
+@@ -43,8 +43,8 @@ if dataroot_dir == ''
+     dataroot_dir = datadir
+ endif
+ 
+-installed_tests_dir = prefix / libexecdir / 'installed-tests' / meson.project_name()
+-installed_tests_data_dir = prefix / datadir / 'installed-tests' / meson.project_name()
++installed_tests_dir = get_option('installed_test_prefix') / 'libexec' / 'installed-tests' / meson.project_name()
++installed_tests_data_dir = get_option('installed_test_prefix') / 'share' / 'installed-tests' / meson.project_name()
+ docs_dir = datadir / 'doc' / meson.project_name()
+ 
+ summary({
+diff --git a/meson_options.txt b/meson_options.txt
+index ed8c311..0a2bf7e 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -54,3 +54,7 @@ option('sandboxed-sound-validation',
+        type: 'feature',
+        value: 'enabled',
+        description: 'Use Bubblewrap to sandbox sound validation. Disabling this option may lead to security vulnerabilities.')
++option('installed_test_prefix',
++       type: 'string',
++       value: '',
++       description: 'Prefix for installed tests')
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/nix-pkgdatadir-env.patch b/pkgs/by-name/xd/xdg-desktop-portal/nix-pkgdatadir-env.patch
new file mode 100644
index 000000000000..369dd2a860f1
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/nix-pkgdatadir-env.patch
@@ -0,0 +1,11 @@
+--- a/src/xdp-portal-impl.c
++++ b/src/xdp-portal-impl.c
+@@ -277,6 +277,8 @@ load_installed_portals (gboolean opt_verbose)
+ 
+   /* We need to override this in the tests */
+   portal_dir = g_getenv ("XDG_DESKTOP_PORTAL_DIR");
++  if (portal_dir == NULL)
++    portal_dir = g_getenv ("NIX_XDG_DESKTOP_PORTAL_DIR");
+   if (portal_dir != NULL)
+     {
+ 
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/package.nix b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
new file mode 100644
index 000000000000..fc618622942a
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
@@ -0,0 +1,210 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  flatpak,
+  fuse3,
+  bubblewrap,
+  docutils,
+  systemdMinimal,
+  geoclue2,
+  glib,
+  gsettings-desktop-schemas,
+  json-glib,
+  meson,
+  ninja,
+  nixosTests,
+  pipewire,
+  gdk-pixbuf,
+  librsvg,
+  gobject-introspection,
+  python3,
+  pkg-config,
+  stdenv,
+  runCommand,
+  wrapGAppsNoGuiHook,
+  bash,
+  dbus,
+  gst_all_1,
+  libgudev,
+  umockdev,
+  zynaddsubfx,
+  replaceVars,
+  enableGeoLocation ? true,
+  enableSystemd ? true,
+}:
+
+let
+  # Update this revision when updating this package, found in https://github.com/flatpak/xdg-desktop-portal/blob/master/subprojects/libglnx.wrap
+  libglnxSrc = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libglnx";
+    rev = "ccea836b799256420788c463a638ded0636b1632";
+    hash = "sha256-H8Bg9QCSkt/aBOaHLyHYC2ei6OU7UpcLq8zLurkYOuA=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdg-desktop-portal";
+  version = "1.20.4";
+
+  outputs = [
+    "out"
+    "installedTests"
+  ];
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "flatpak";
+    repo = "xdg-desktop-portal";
+    tag = finalAttrs.version;
+    hash = "sha256-wLQgJsVicOb8G7M5Qwd+t90UgNYTD04bZ5Ki85Alr1w=";
+  };
+
+  patches = [
+    # The icon validator copied from Flatpak needs to access the gdk-pixbuf loaders
+    # in the Nix store and cannot bind FHS paths since those are not available on NixOS.
+    (replaceVars ./fix-icon-validation.patch {
+      inherit (builtins) storeDir;
+    })
+
+    # Same for the sound validator, except the gdk-pixbuf part.
+    (replaceVars ./fix-sound-validation.patch {
+      inherit (builtins) storeDir;
+    })
+
+    # Allow installing installed tests to a separate output.
+    ./installed-tests-path.patch
+
+    # Look for portal definitions under path from `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable.
+    # While upstream has `XDG_DESKTOP_PORTAL_DIR`, it is meant for tests and actually blocks
+    # any configs from being loaded from anywhere else.
+    ./nix-pkgdatadir-env.patch
+
+    # test tries to read /proc/cmdline, which is not intended to be accessible in the sandbox
+    ./trash-test.patch
+  ];
+
+  nativeBuildInputs = [
+    docutils # for rst2man
+    glib
+    meson
+    ninja
+    pkg-config
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    flatpak
+    fuse3
+    bubblewrap
+    glib
+    gsettings-desktop-schemas
+    json-glib
+    pipewire
+    gst_all_1.gst-plugins-base
+    libgudev
+
+    # For icon validator
+    gdk-pixbuf
+    librsvg
+    bash
+  ]
+  ++ lib.optionals enableGeoLocation [
+    geoclue2
+  ]
+  ++ lib.optionals enableSystemd [
+    systemdMinimal # libsystemd
+  ];
+
+  nativeCheckInputs = [
+    dbus
+    gdk-pixbuf
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-good
+    gobject-introspection
+
+    # NB: this Python is used both for build-time tests
+    # and for installed (VM) tests, so it includes dependencies
+    # for both
+    (python3.withPackages (ps: [
+      ps.pytest
+      ps.python-dbusmock
+      ps.pygobject3
+      ps.dbus-python
+    ]))
+    umockdev
+  ];
+
+  checkInputs = [ umockdev ];
+
+  mesonFlags = [
+    "--sysconfdir=/etc"
+    "-Dinstalled-tests=true"
+    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+    "-Ddocumentation=disabled" # pulls in a whole lot of extra stuff
+    (lib.mesonEnable "systemd" enableSystemd)
+  ]
+  ++ lib.optionals (!enableGeoLocation) [
+    "-Dgeoclue=disabled"
+  ]
+  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
+    "-Dtests=disabled"
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  postPatch = ''
+    mkdir -p subprojects/libglnx
+    cp -r ${libglnxSrc}/* subprojects/libglnx/
+
+    # until/unless bubblewrap ships a pkg-config file, meson has no way to find it when cross-compiling.
+    substituteInPlace meson.build \
+      --replace-fail "find_program('bwrap'"  "find_program('${lib.getExe bubblewrap}'"
+
+    patchShebangs src/generate-method-info.py
+    patchShebangs tests/run-test.sh
+  '';
+
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    # For test_trash_file
+    export HOME=$(mktemp -d)
+
+    # Upstream disables a few tests in CI upstream as they are known to
+    # be flaky. Let's disable those downstream as hydra exhibits similar
+    # flakes:
+    #   https://github.com/NixOS/nixpkgs/pull/270085#issuecomment-1840053951
+    export XDP_TEST_IN_CI=1
+
+    # need to set this ourselves, because the tests will set LD_PRELOAD=libumockdev-preload.so,
+    # which can't be found because it's not in default rpath
+    export LD_PRELOAD=${lib.getLib umockdev}/lib/libumockdev-preload.so
+  '';
+
+  # We can't disable the installedTests output when doCheck is disabled,
+  # because that produces an infinite recursion.
+  preFixup = lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+    mkdir $installedTests
+  '';
+
+  passthru = {
+    tests = {
+      installedTests = nixosTests.installed-tests.xdg-desktop-portal;
+
+      validate-icon = runCommand "test-icon-validation" { } ''
+        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --ruleset=desktop --sandbox --path=${finalAttrs.src}/doc/website/favicon.svg > "$out"
+        grep format=svg "$out"
+      '';
+    };
+  };
+
+  meta = {
+    description = "Desktop integration portals for sandboxed apps";
+    homepage = "https://flatpak.github.io/xdg-desktop-portal";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/trash-test.patch b/pkgs/by-name/xd/xdg-desktop-portal/trash-test.patch
new file mode 100644
index 000000000000..23991fd87020
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/trash-test.patch
@@ -0,0 +1,18 @@
+diff --git a/tests/test_trash.py b/tests/test_trash.py
+index 2637256..e89d45c 100644
+--- a/tests/test_trash.py
++++ b/tests/test_trash.py
+@@ -13,13 +13,6 @@ class TestTrash:
+     def test_version(self, portals, dbus_con):
+         xdp.check_version(dbus_con, "Trash", 1)
+ 
+-    def test_trash_file_fails(self, portals, dbus_con):
+-        trash_intf = xdp.get_portal_iface(dbus_con, "Trash")
+-        with open("/proc/cmdline") as fd:
+-            result = trash_intf.TrashFile(fd.fileno())
+-
+-        assert result == 0
+-
+     def test_trash_file(self, portals, dbus_con):
+         trash_intf = xdp.get_portal_iface(dbus_con, "Trash")
+ 
diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
deleted file mode 100644
index 31c4fa4a8685..000000000000
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ /dev/null
@@ -1,209 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchFromGitLab,
-  flatpak,
-  fuse3,
-  bubblewrap,
-  docutils,
-  systemdMinimal,
-  geoclue2,
-  glib,
-  gsettings-desktop-schemas,
-  json-glib,
-  meson,
-  ninja,
-  nixosTests,
-  pipewire,
-  gdk-pixbuf,
-  librsvg,
-  gobject-introspection,
-  python3,
-  pkg-config,
-  stdenv,
-  runCommand,
-  wrapGAppsNoGuiHook,
-  bash,
-  dbus,
-  gst_all_1,
-  libgudev,
-  umockdev,
-  replaceVars,
-  enableGeoLocation ? true,
-  enableSystemd ? true,
-}:
-
-let
-  # Update this revision when updating this package, found in https://github.com/flatpak/xdg-desktop-portal/blob/master/subprojects/libglnx.wrap
-  libglnxSrc = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "libglnx";
-    rev = "ccea836b799256420788c463a638ded0636b1632";
-    hash = "sha256-H8Bg9QCSkt/aBOaHLyHYC2ei6OU7UpcLq8zLurkYOuA=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xdg-desktop-portal";
-  version = "1.20.4";
-
-  outputs = [
-    "out"
-    "installedTests"
-  ];
-  separateDebugInfo = true;
-
-  src = fetchFromGitHub {
-    owner = "flatpak";
-    repo = "xdg-desktop-portal";
-    tag = finalAttrs.version;
-    hash = "sha256-wLQgJsVicOb8G7M5Qwd+t90UgNYTD04bZ5Ki85Alr1w=";
-  };
-
-  patches = [
-    # The icon validator copied from Flatpak needs to access the gdk-pixbuf loaders
-    # in the Nix store and cannot bind FHS paths since those are not available on NixOS.
-    (replaceVars ./fix-icon-validation.patch {
-      inherit (builtins) storeDir;
-    })
-
-    # Same for the sound validator, except the gdk-pixbuf part.
-    (replaceVars ./fix-sound-validation.patch {
-      inherit (builtins) storeDir;
-    })
-
-    # Allow installing installed tests to a separate output.
-    ./installed-tests-path.patch
-
-    # Look for portal definitions under path from `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable.
-    # While upstream has `XDG_DESKTOP_PORTAL_DIR`, it is meant for tests and actually blocks
-    # any configs from being loaded from anywhere else.
-    ./nix-pkgdatadir-env.patch
-
-    # test tries to read /proc/cmdline, which is not intended to be accessible in the sandbox
-    ./trash-test.patch
-  ];
-
-  nativeBuildInputs = [
-    docutils # for rst2man
-    glib
-    meson
-    ninja
-    pkg-config
-    wrapGAppsNoGuiHook
-  ];
-
-  buildInputs = [
-    flatpak
-    fuse3
-    bubblewrap
-    glib
-    gsettings-desktop-schemas
-    json-glib
-    pipewire
-    gst_all_1.gst-plugins-base
-    libgudev
-
-    # For icon validator
-    gdk-pixbuf
-    librsvg
-    bash
-  ]
-  ++ lib.optionals enableGeoLocation [
-    geoclue2
-  ]
-  ++ lib.optionals enableSystemd [
-    systemdMinimal # libsystemd
-  ];
-
-  nativeCheckInputs = [
-    dbus
-    gdk-pixbuf
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-good
-    gobject-introspection
-
-    # NB: this Python is used both for build-time tests
-    # and for installed (VM) tests, so it includes dependencies
-    # for both
-    (python3.withPackages (ps: [
-      ps.pytest
-      ps.python-dbusmock
-      ps.pygobject3
-      ps.dbus-python
-    ]))
-    umockdev
-  ];
-
-  checkInputs = [ umockdev ];
-
-  mesonFlags = [
-    "--sysconfdir=/etc"
-    "-Dinstalled-tests=true"
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
-    "-Ddocumentation=disabled" # pulls in a whole lot of extra stuff
-    (lib.mesonEnable "systemd" enableSystemd)
-  ]
-  ++ lib.optionals (!enableGeoLocation) [
-    "-Dgeoclue=disabled"
-  ]
-  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
-    "-Dtests=disabled"
-  ];
-
-  strictDeps = true;
-
-  doCheck = true;
-
-  postPatch = ''
-    mkdir -p subprojects/libglnx
-    cp -r ${libglnxSrc}/* subprojects/libglnx/
-
-    # until/unless bubblewrap ships a pkg-config file, meson has no way to find it when cross-compiling.
-    substituteInPlace meson.build \
-      --replace-fail "find_program('bwrap'"  "find_program('${lib.getExe bubblewrap}'"
-
-    patchShebangs src/generate-method-info.py
-    patchShebangs tests/run-test.sh
-  '';
-
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    # For test_trash_file
-    export HOME=$(mktemp -d)
-
-    # Upstream disables a few tests in CI upstream as they are known to
-    # be flaky. Let's disable those downstream as hydra exhibits similar
-    # flakes:
-    #   https://github.com/NixOS/nixpkgs/pull/270085#issuecomment-1840053951
-    export XDP_TEST_IN_CI=1
-
-    # need to set this ourselves, because the tests will set LD_PRELOAD=libumockdev-preload.so,
-    # which can't be found because it's not in default rpath
-    export LD_PRELOAD=${lib.getLib umockdev}/lib/libumockdev-preload.so
-  '';
-
-  # We can't disable the installedTests output when doCheck is disabled,
-  # because that produces an infinite recursion.
-  preFixup = lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-    mkdir $installedTests
-  '';
-
-  passthru = {
-    tests = {
-      installedTests = nixosTests.installed-tests.xdg-desktop-portal;
-
-      validate-icon = runCommand "test-icon-validation" { } ''
-        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --ruleset=desktop --sandbox --path=${../../../by-name/zy/zynaddsubfx/ZynLogo.svg} > "$out"
-        grep format=svg "$out"
-      '';
-    };
-  };
-
-  meta = {
-    description = "Desktop integration portals for sandboxed apps";
-    homepage = "https://flatpak.github.io/xdg-desktop-portal";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ jtojnar ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/development/libraries/xdg-desktop-portal/fix-icon-validation.patch b/pkgs/development/libraries/xdg-desktop-portal/fix-icon-validation.patch
deleted file mode 100644
index 4511b20dae97..000000000000
--- a/pkgs/development/libraries/xdg-desktop-portal/fix-icon-validation.patch
+++ /dev/null
@@ -1,31 +0,0 @@
---- a/src/validate-icon.c
-+++ b/src/validate-icon.c
-@@ -254,7 +254,7 @@ flatpak_get_bwrap (void)
- static int
- rerun_in_sandbox (int input_fd)
- {
--  const char * const usrmerged_dirs[] = { "bin", "lib32", "lib64", "lib", "sbin" };
-+  const char * const usrmerged_dirs[] = { };
-   g_autoptr(GPtrArray) args = g_ptr_array_new_with_free_func (g_free);
-   g_autofree char* arg_input_fd = NULL;
-   char validate_icon[PATH_MAX + 1];
-@@ -276,8 +276,7 @@ rerun_in_sandbox (int input_fd)
-             "--tmpfs", "/tmp",
-             "--proc", "/proc",
-             "--dev", "/dev",
--            "--ro-bind", "/usr", "/usr",
--            "--ro-bind-try", "/etc/ld.so.cache", "/etc/ld.so.cache",
-+            "--ro-bind", "@storeDir@", "@storeDir@",
-             "--ro-bind", validate_icon, validate_icon,
-             NULL);
- 
-@@ -320,6 +319,9 @@ rerun_in_sandbox (int input_fd)
-   if (g_getenv ("G_MESSAGES_PREFIXED"))
-     add_args (args, "--setenv", "G_MESSAGES_PREFIXED", g_getenv ("G_MESSAGES_PREFIXED"), NULL);
- 
-+  if (g_getenv ("GDK_PIXBUF_MODULE_FILE"))
-+    add_args (args, "--setenv", "GDK_PIXBUF_MODULE_FILE", g_getenv ("GDK_PIXBUF_MODULE_FILE"), NULL);
-+
-   arg_input_fd = g_strdup_printf ("%d", input_fd);
-   add_args (args,
-             validate_icon,
diff --git a/pkgs/development/libraries/xdg-desktop-portal/fix-sound-validation.patch b/pkgs/development/libraries/xdg-desktop-portal/fix-sound-validation.patch
deleted file mode 100644
index 3c716d96cde7..000000000000
--- a/pkgs/development/libraries/xdg-desktop-portal/fix-sound-validation.patch
+++ /dev/null
@@ -1,30 +0,0 @@
---- a/src/validate-sound.c
-+++ b/src/validate-sound.c
-@@ -234,7 +234,7 @@ flatpak_get_bwrap (void)
- static int
- rerun_in_sandbox (int input_fd)
- {
--  const char * const usrmerged_dirs[] = { "bin", "lib32", "lib64", "lib", "sbin" };
-+  const char * const usrmerged_dirs[] = { };
-   int i;
-   g_autoptr(GPtrArray) args = g_ptr_array_new_with_free_func (g_free);
-   char validate_sound[PATH_MAX + 1];
-@@ -255,8 +255,7 @@ rerun_in_sandbox (int input_fd)
-             "--tmpfs", "/tmp",
-             "--proc", "/proc",
-             "--dev", "/dev",
--            "--ro-bind", "/usr", "/usr",
--            "--ro-bind-try", "/etc/ld.so.cache", "/etc/ld.so.cache",
-+            "--ro-bind", "@storeDir@", "@storeDir@",
-             "--ro-bind", validate_sound, validate_sound,
-             NULL);
- 
-@@ -299,6 +298,8 @@ rerun_in_sandbox (int input_fd)
-   if (g_getenv ("G_MESSAGES_PREFIXED"))
-     add_args (args, "--setenv", "G_MESSAGES_PREFIXED", g_getenv ("G_MESSAGES_PREFIXED"), NULL);
- 
-+  if (g_getenv ("GST_PLUGIN_SYSTEM_PATH_1_0"))
-+    add_args (args, "--setenv", "GST_PLUGIN_SYSTEM_PATH_1_0", g_getenv ("GST_PLUGIN_SYSTEM_PATH_1_0"), NULL);
- 
-   arg_input_fd = g_strdup_printf ("%d", input_fd);
-   add_args (args, validate_sound, "--fd", arg_input_fd, NULL);
diff --git a/pkgs/development/libraries/xdg-desktop-portal/installed-tests-path.patch b/pkgs/development/libraries/xdg-desktop-portal/installed-tests-path.patch
deleted file mode 100644
index 9de427d86307..000000000000
--- a/pkgs/development/libraries/xdg-desktop-portal/installed-tests-path.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 4238adb..d3f89fd 100644
---- a/meson.build
-+++ b/meson.build
-@@ -43,8 +43,8 @@ if dataroot_dir == ''
-     dataroot_dir = datadir
- endif
- 
--installed_tests_dir = prefix / libexecdir / 'installed-tests' / meson.project_name()
--installed_tests_data_dir = prefix / datadir / 'installed-tests' / meson.project_name()
-+installed_tests_dir = get_option('installed_test_prefix') / 'libexec' / 'installed-tests' / meson.project_name()
-+installed_tests_data_dir = get_option('installed_test_prefix') / 'share' / 'installed-tests' / meson.project_name()
- docs_dir = datadir / 'doc' / meson.project_name()
- 
- summary({
-diff --git a/meson_options.txt b/meson_options.txt
-index ed8c311..0a2bf7e 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -54,3 +54,7 @@ option('sandboxed-sound-validation',
-        type: 'feature',
-        value: 'enabled',
-        description: 'Use Bubblewrap to sandbox sound validation. Disabling this option may lead to security vulnerabilities.')
-+option('installed_test_prefix',
-+       type: 'string',
-+       value: '',
-+       description: 'Prefix for installed tests')
diff --git a/pkgs/development/libraries/xdg-desktop-portal/nix-pkgdatadir-env.patch b/pkgs/development/libraries/xdg-desktop-portal/nix-pkgdatadir-env.patch
deleted file mode 100644
index 369dd2a860f1..000000000000
--- a/pkgs/development/libraries/xdg-desktop-portal/nix-pkgdatadir-env.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/xdp-portal-impl.c
-+++ b/src/xdp-portal-impl.c
-@@ -277,6 +277,8 @@ load_installed_portals (gboolean opt_verbose)
- 
-   /* We need to override this in the tests */
-   portal_dir = g_getenv ("XDG_DESKTOP_PORTAL_DIR");
-+  if (portal_dir == NULL)
-+    portal_dir = g_getenv ("NIX_XDG_DESKTOP_PORTAL_DIR");
-   if (portal_dir != NULL)
-     {
- 
diff --git a/pkgs/development/libraries/xdg-desktop-portal/trash-test.patch b/pkgs/development/libraries/xdg-desktop-portal/trash-test.patch
deleted file mode 100644
index 23991fd87020..000000000000
--- a/pkgs/development/libraries/xdg-desktop-portal/trash-test.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/tests/test_trash.py b/tests/test_trash.py
-index 2637256..e89d45c 100644
---- a/tests/test_trash.py
-+++ b/tests/test_trash.py
-@@ -13,13 +13,6 @@ class TestTrash:
-     def test_version(self, portals, dbus_con):
-         xdp.check_version(dbus_con, "Trash", 1)
- 
--    def test_trash_file_fails(self, portals, dbus_con):
--        trash_intf = xdp.get_portal_iface(dbus_con, "Trash")
--        with open("/proc/cmdline") as fd:
--            result = trash_intf.TrashFile(fd.fileno())
--
--        assert result == 0
--
-     def test_trash_file(self, portals, dbus_con):
-         trash_intf = xdp.get_portal_iface(dbus_con, "Trash")
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c8b5b43ab37..c9212e397279 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10430,8 +10430,6 @@ with pkgs;
     gbmSupport = true;
   };
 
-  xdg-desktop-portal = callPackage ../development/libraries/xdg-desktop-portal { };
-
   xdg-desktop-portal-hyprland =
     callPackage ../applications/window-managers/hyprwm/xdg-desktop-portal-hyprland
       {
