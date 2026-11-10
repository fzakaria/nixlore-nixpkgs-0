From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: fix build of installedTests
Date: Tue, 10 Nov 2026 16:47:43 +0000
Message-ID: <586247.patch.1e54b8ad2d78@nixpkgs.nixlore.dev>
In-Reply-To: <586247@nixpkgs.nixlore.dev>
References: <586247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586247/commits/1e54b8ad2d78a0701ad2a19d9a338eb39bd0a777
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix installedTests for ibus.

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 nixos/tests/installed-tests/ibus.nix           | 11 ++++++++++-
 pkgs/by-name/ib/ibus/package.nix               | 11 +++++++++++
 pkgs/by-name/ib/ibus/system-compose-path.patch | 11 +++++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ib/ibus/system-compose-path.patch

diff --git a/nixos/tests/installed-tests/ibus.nix b/nixos/tests/installed-tests/ibus.nix
index 8cae29112f98..7da4736b3125 100644
--- a/nixos/tests/installed-tests/ibus.nix
+++ b/nixos/tests/installed-tests/ibus.nix
@@ -4,17 +4,26 @@ makeInstalledTest {
   tested = pkgs.ibus;
 
   testConfig = {
+    # These input-method tests do not need GPU rendering. Use Cairo to avoid
+    # probing unavailable Vulkan devices, whose warnings are fatal under GTest.
+    environment.variables.GSK_RENDERER = "cairo";
+
     i18n.supportedLocales = [ "all" ];
     i18n.inputMethod = {
       enable = true;
       type = "ibus";
     };
     systemd.user.services.ibus-daemon = {
-      serviceConfig.ExecStart = "${pkgs.ibus}/bin/ibus-daemon --xim --verbose";
+      path = [ pkgs.ibus ];
+      script = "ibus-daemon --xim --verbose --panel=disable";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
     };
   };
 
+  preTestScript = ''
+    machine.wait_for_unit("ibus-daemon.service", user="root", timeout=30)
+  '';
+
   withX11 = true;
 }
diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 0ecea6d713a3..6bec6deca117 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   autoreconfHook,
+  bash,
   gettext,
   makeWrapper,
   pkg-config,
@@ -99,6 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ibus/ibus/commit/c534999a9dbea2666864250d74e058ecfb46e76f.patch";
       hash = "sha256-1h48hvdrDh2Qh4+SufL147CxlfiwvP/Jv509X0WnbrA=";
     })
+
+    # IBus recognizes system compose files by FHS paths such as /usr,
+    # but libX11 installs them in the Nix store. This patch adds the
+    # nix managed files as system compose files.
+    ./system-compose-path.patch
   ];
 
   outputs = [
@@ -117,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace configure.ac --replace "m4_define([ibus_released], [0])" "m4_define([ibus_released], [1])"
 
     patchShebangs --build data/dconf/make-dconf-override-db.sh
+    # xkb-latin-layouts needs echo and glib's gsettings command to enumerate layouts.
+    substituteInPlace src/tests/xkb-latin-layouts \
+      --replace-fail '/usr/bin/echo' 'echo' \
+      --replace-fail 'gsettings get' '${lib.getExe' glib "gsettings"} get'
     cp ${buildPackages.gtk-doc}/share/gtk-doc/data/gtk-doc.make .
     substituteInPlace bus/services/org.freedesktop.IBus.session.GNOME.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
     substituteInPlace bus/services/org.freedesktop.IBus.session.generic.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
@@ -188,6 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bash
     dbus
     dconf
     isocodes
diff --git a/pkgs/by-name/ib/ibus/system-compose-path.patch b/pkgs/by-name/ib/ibus/system-compose-path.patch
new file mode 100644
index 000000000000..24a3f6eb6f14
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/system-compose-path.patch
@@ -0,0 +1,11 @@
+diff --git a/src/ibuscomposetable.c b/src/ibuscomposetable.c
+--- a/src/ibuscomposetable.c
++++ b/src/ibuscomposetable.c
+@@ -1583,6 +1583,7 @@
+     if (!g_ascii_strncasecmp (compose_file, "/usr/", 5) ||
+         !g_ascii_strncasecmp (compose_file, "/etc/", 5) ||
+         !g_ascii_strncasecmp (compose_file, "/opt/", 5) ||
++        g_str_has_prefix (compose_file, X11_LOCALEDATADIR "/") ||
+         !g_ascii_strncasecmp (compose_file, "/var/opt/", 9)) {
+         return TRUE;
+     }
