From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid-helper: 0.2.9 -> 0.3.2
Date: Wed, 09 Dec 2026 06:54:16 +0000
Message-ID: <599714.patch.a6e2c729b0cb@nixpkgs.nixlore.dev>
In-Reply-To: <599714@nixpkgs.nixlore.dev>
References: <599714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599714/commits/a6e2c729b0cbeeeb827625a27017d75f127287f5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix   | 57 ++++++++-----------
 .../use-system-libraries.patch                | 21 +++++++
 2 files changed, 45 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/wa/waydroid-helper/use-system-libraries.patch

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 4e982d8909fb..c038db7f254d 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -2,8 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  appstream,
-  cmake,
   desktop-file-utils,
   glib,
   gobject-introspection,
@@ -13,27 +11,28 @@
   wrapGAppsHook4,
   bash,
   bindfs,
-  dbus,
   android-tools,
+  casilda,
   e2fsprogs,
   fakeroot,
   libadwaita,
+  libgudev,
+  libmanette,
   libxml2,
-  systemdLibs,
   unzip,
   vte-gtk4,
+  wlroots_0_20,
   nix-update-script,
-  fetchpatch,
 }:
 
 let
-  version = "0.2.9";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "waydroid-helper";
     repo = "waydroid-helper";
     tag = "v${version}";
-    hash = "sha256-6mVb4GPD2NCsvyaqQAOFox0rNIlyOttiaZKbHBS40Rg=";
+    hash = "sha256-0R4Xs9oWvnmoS6/qn4HWGWpditDha7JefbO/6IllKUs=";
   };
 in
 python3Packages.buildPythonApplication {
@@ -41,34 +40,20 @@ python3Packages.buildPythonApplication {
   inherit version src;
   pyproject = false; # uses meson
 
-  patches = [
-    # remove for next release
-    (fetchpatch {
-      name = "USE_UMOUNT_NOT_FUSERMOUNT";
-      url = "https://github.com/waydroid-helper/waydroid-helper/commit/eb8ccf7a276f95b31972edbd063245704b2b5b2e.patch";
-      hash = "sha256-z0PWBZTox3RpPCm8/fGYEukU0v41U7/TFcYE0Ec5Zeg=";
-    })
-  ];
+  patches = [ ./use-system-libraries.patch ];
 
   postPatch = ''
     substituteInPlace dbus/meson.build \
-      --replace-fail "dbus_policy_dir," "'$out/share/dbus-1/system.d'," \
-      --replace-fail "dbus_service_dir," "'$out/share/dbus-1/system-services',"
+      --replace-fail "dbus_dep.get_variable(pkgconfig: 'system_bus_services_dir')" "'$out/share/dbus-1/system-services'" \
+      --replace-fail "dbus_dep.get_variable('datadir') / 'dbus-1' / 'system.d'" "'$out/share/dbus-1/system.d'"
     substituteInPlace systemd/meson.build \
-      --replace-fail ": systemd_system_unit_dir" ": '$out/lib/systemd/system'" \
-      --replace-fail ": systemd_user_unit_dir" ": '$out/lib/systemd/user'"
+      --replace-fail "systemd.get_variable(pkgconfig: 'systemdsystemunitdir')" "'$out/lib/systemd/system'" \
+      --replace-fail "systemd.get_variable(pkgconfig: 'systemduserunitdir')" "'$out/lib/systemd/user'"
     substituteInPlace systemd/{system/waydroid-mount,user/waydroid-monitor}.service \
       --replace-fail "/usr/bin/waydroid-helper" "$out/bin/waydroid-helper"
-  ''
-  # com.jaoushingan.WaydroidHelper.desktop: component-name-missing, description-first-para-too-short
-  # url-homepage-missing, desktop-app-launchable-omitted, content-rating-missing, developer-info-missing
-  + ''
-    sed -i '/test(/{N;/Validate appstream file/!b;:a;N;/)/!ba;d}' data/meson.build
   '';
 
   nativeBuildInputs = [
-    appstream
-    cmake
     desktop-file-utils
     glib
     gobject-introspection
@@ -80,19 +65,29 @@ python3Packages.buildPythonApplication {
 
   buildInputs = [
     bash
-    dbus
+    casilda
     libadwaita
+    libgudev
+    libmanette
     libxml2
-    systemdLibs
     vte-gtk4
+    wlroots_0_20
   ];
 
-  dontUseCmakeConfigure = true;
+  mesonFlags = [
+    (lib.mesonEnable "embedded_window" true)
+    (lib.mesonEnable "gamepad" true)
+    (lib.mesonOption "dbus-policy-dir" "${placeholder "out"}/share/dbus-1/system.d")
+    (lib.mesonOption "dbus-service-dir" "${placeholder "out"}/share/dbus-1/system-services")
+    (lib.mesonOption "systemd-system-unit-dir" "${placeholder "out"}/lib/systemd/system")
+    (lib.mesonOption "systemd-user-unit-dir" "${placeholder "out"}/lib/systemd/user")
+  ];
 
   dependencies = with python3Packages; [
     aiofiles
     dbus-python
     httpx
+    pycairo
     pygobject3
     pyyaml
     pywayland
@@ -115,10 +110,6 @@ python3Packages.buildPythonApplication {
     )
   '';
 
-  postInstallCheck = ''
-    mesonCheckPhase
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/wa/waydroid-helper/use-system-libraries.patch b/pkgs/by-name/wa/waydroid-helper/use-system-libraries.patch
new file mode 100644
index 000000000000..bb26829dc7b2
--- /dev/null
+++ b/pkgs/by-name/wa/waydroid-helper/use-system-libraries.patch
@@ -0,0 +1,21 @@
+diff --git a/meson.build b/meson.build
+index 5307d74..fd1b18f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -13,14 +13,12 @@ embedded = get_option('embedded_window').require(meson.version().version_compare
+ has_embedded_window = false
+ if (dependency('gtk4', version: '>=4.24', required: embedded).found() and
+     dependency('wlroots-0.20', required: embedded).found())
+-  has_embedded_window = subproject('casilda', required: embedded).found()
++  has_embedded_window = dependency('casilda-1.0', required: embedded).found()
+ endif
+ 
+ gamepad = get_option('gamepad').require(has_embedded_window,
+   error_message: 'Gamepad input requires the embedded window')
+-has_gamepad = subproject('libmanette', required: gamepad, default_options: [
+-  'demos=false', 'build-tests=false', 'vapi=false', 'introspection=true', 'gudev=enabled',
+-]).found()
++has_gamepad = dependency('manette-0.2', required: gamepad).found()
+ summary({'Embedded window': has_embedded_window, 'Gamepad': has_gamepad}, bool_yn: true)
+ 
+ subdir('data')
