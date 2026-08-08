From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qtile: 0.36.0 -> 0.37.0
Date: Sat, 08 Aug 2026 22:30:48 +0000
Message-ID: <550623.patch.a9edf093d740@nixpkgs.nixlore.dev>
In-Reply-To: <550623@nixpkgs.nixlore.dev>
References: <550623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550623/commits/a9edf093d74059718d65f526e840ddcc7e7d0b26
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incorporate https://github.com/qtile/qtile/pull/6020 becasue we need it,
to avoid doing a uneeded refactoring of the module.
---
 .../python-modules/qtile/default.nix          | 51 ++++++++++---------
 .../qtile/restore-generic-desktop-file.patch  | 39 ++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 67 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/python-modules/qtile/restore-generic-desktop-file.patch

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 9ab7e86dbb58..59184381e8e7 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -53,7 +53,6 @@
   pytest-asyncio,
   pytest-httpbin,
   pytest-rerunfailures,
-  pytest-xdist,
   writableTmpDirAsHomeHook,
   anyio,
   fontconfig,
@@ -71,7 +70,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qtile";
-  version = "0.36.0";
+  version = "0.37.0";
   # nixpkgs-update: no auto update
   # should be updated alongside with `qtile-extras`
 
@@ -81,9 +80,13 @@ buildPythonPackage (finalAttrs: {
     owner = "qtile";
     repo = "qtile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yFh9h3djV52zdZjPYwOWaMzN9ZNhFdZYyxFJreoJBCk=";
+    hash = "sha256-04oSoqKzr9OKb7xOTmLzRUJl8x6aQzH7t9d4LYlgkO8=";
   };
 
+  patches = [
+    ./restore-generic-desktop-file.patch
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -154,7 +157,6 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-httpbin
     pytest-rerunfailures
-    pytest-xdist
     writableTmpDirAsHomeHook
     anyio
     gdk-pixbuf
@@ -176,26 +178,27 @@ buildPythonPackage (finalAttrs: {
   '';
 
   disabledTests = [
-    # caused by dbus-fast trying to read '/var/lib/dbus/machine-id'
-    "test_defaults"
-    "test_device_actions"
-    "test_adapter_actions"
-    "test_statusnotifier_defaults"
-    "test_custom_symbols"
-    "test_statusnotifier_defaults_vertical_bar"
-    "test_default_show_battery"
-    "test_statusnotifier_icon_size"
-    "test_missing_adapter"
-    "test_statusnotifier_left_click"
-    "test_default_text"
-    "test_statusnotifier_left_click_vertical_bar"
-    "test_default_device"
-
+    # Client disconnect prematurely
+    "test_repl_server_executes_code"
+    # Import Error
+    "test_init_import_error_no_fallback"
+    # Misising corresponding device (Headphone / BT)
+    "test_defaults[1-x11]"
+    "test_device_actions[1-x11]"
+    "test_adapter_actions[1-x11]"
+    "test_custom_symbols[1-x11-bluetooth_manager0]"
+    "test_default_show_battery[1-x11-bluetooth_manager0]"
+    "test_missing_adapter[1-x11-bluetooth_manager0]"
+    "test_default_text[1-x11-bluetooth_manager0]"
+    "test_default_device[1-x11-bluetooth_manager0]"
+    # Runtime window has not appeared yet
+    "test_statusnotifier_defaults[1-x11]"
+    "test_statusnotifier_defaults_vertical_bar[1-x11]"
+    "test_statusnotifier_icon_size[1-x11-sni_config0]"
+    "test_statusnotifier_left_click[1-x11]"
+    "test_statusnotifier_left_click_vertical_bar[1-x11]"
     # PermissionError: [Errno 13] Permission denied: '/var'
     "test_thermal_zone_getting_value"
-
-    # Probably won't work in the Nix sandbox due to `xcffib.ConnectionException`
-    "test_urgent_hook_fire"
   ];
 
   passthru = {
@@ -204,8 +207,8 @@ buildPythonPackage (finalAttrs: {
   };
 
   postInstall = ''
-    install resources/qtile.desktop -Dt $out/share/xsessions
-    install resources/qtile-wayland.desktop -Dt $out/share/wayland-sessions
+    install resources/qtile-generic.desktop -Dt $out/share/xsessions
+    install resources/qtile-generic.desktop -Dt $out/share/wayland-sessions
   '';
 
   meta = {
diff --git a/pkgs/development/python-modules/qtile/restore-generic-desktop-file.patch b/pkgs/development/python-modules/qtile/restore-generic-desktop-file.patch
new file mode 100644
index 000000000000..9c54b082be93
--- /dev/null
+++ b/pkgs/development/python-modules/qtile/restore-generic-desktop-file.patch
@@ -0,0 +1,39 @@
+From 3c3cf5beb4557af2616f3e4e0bdc3d22e7fd1536 Mon Sep 17 00:00:00 2001
+From: Kai Stian Olstad <kai.stian.olstad@gmail.com>
+Date: Sat, 8 Aug 2026 23:47:56 +0200
+Subject: [PATCH] Plain desktop file for distro that does not use systemd
+
+---
+ resources/README                | 4 ++++
+ resources/qtile-generic.desktop | 6 ++++++
+ 2 files changed, 10 insertions(+)
+ create mode 100644 resources/qtile-generic.desktop
+
+diff --git a/resources/README b/resources/README
+index 3e12a454e8..0e4a34d65d 100644
+--- a/resources/README
++++ b/resources/README
+@@ -2,6 +2,10 @@ qtile.desktop: A desktop file for qtile telling session managers about qtile
+     and how to run it. Install it to /usr/share/xsessions (to offer an X11
+     session) and/or /usr/share/wayland-sessions (to offer a Wayland session).
+ 
++qtile-generic.desktop: A qtile desktop file for non sytemd users.
++    Install it to /usr/share/xsessions (to offer an X11 session) and/or
++    /usr/share/wayland-sessions (to offer a Wayland session).
++
+ 99-qtile.rules: udev rules for hardware that qtile can manage
+ 
+ qtile-session.target, qtile.service: systemd user units that start qtile as a
+diff --git a/resources/qtile-generic.desktop b/resources/qtile-generic.desktop
+new file mode 100644
+index 0000000000..0ea0a2fe62
+--- /dev/null
++++ b/resources/qtile-generic.desktop
+@@ -0,0 +1,6 @@
++[Desktop Entry]
++Name=Qtile
++Comment=Qtile Session
++Exec=qtile start
++Type=Application
++Keywords=wm;tiling
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 478243941647..4b8676593716 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17387,7 +17387,7 @@ self: super: with self; {
 
   qtconsole = callPackage ../development/python-modules/qtconsole { };
 
-  qtile = callPackage ../development/python-modules/qtile { wlroots = pkgs.wlroots_0_19; };
+  qtile = callPackage ../development/python-modules/qtile { wlroots = pkgs.wlroots_0_20; };
 
   qtile-bonsai = callPackage ../development/python-modules/qtile-bonsai { };
 
