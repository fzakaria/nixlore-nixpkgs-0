From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/52] mate.mate-wayland-session: move to top-level
Date: Sun, 08 Feb 2026 21:25:23 +0000
Message-ID: <488488.patch.429c04e13750@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/429c04e13750155e7f7ea262db478bcfa80f28d1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-wayland-session/package.nix       | 56 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-wayland-session/default.nix     | 56 -------------------
 3 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-wayland-session/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-wayland-session/default.nix

diff --git a/pkgs/by-name/ma/mate-wayland-session/package.nix b/pkgs/by-name/ma/mate-wayland-session/package.nix
new file mode 100644
index 000000000000..d9f9ca89ef30
--- /dev/null
+++ b/pkgs/by-name/ma/mate-wayland-session/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  glib,
+  mate-polkit,
+  mate-notification-daemon,
+  mate-settings-daemon,
+  wayfire,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mate-wayland-session";
+  version = "1.28.4";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-wayland-session";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-jcYkiJOo1k0bMP/LkBW+QIrSyoj6qi8zZMTxqmuNQd0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    glib
+  ];
+
+  postPatch = ''
+    substituteInPlace session/mate-wayland-components.sh \
+      --replace-fail "polkit-mate-authentication-agent-1" "${mate-polkit}/libexec/polkit-mate-authentication-agent-1" \
+      --replace-fail "mate-notification-daemon" "${mate-notification-daemon}/libexec/mate-notification-daemon" \
+      --replace-fail "mate-settings-daemon" "${mate-settings-daemon}/libexec/mate-settings-daemon" \
+      --replace-fail "cat /usr/bin/blueman-applet" "command -v blueman-applet" \
+      --replace-fail "cat /usr/bin/gnome-keyring-daemon" "command -v gnome-keyring-daemon"
+
+    substituteInPlace session/mate-wayland.sh \
+      --replace-fail "/usr/share/doc/wayfire/examples/wayfire.ini" "${wayfire.src}/wayfire.ini"
+  '';
+
+  passthru = {
+    providedSessions = [ "MATE" ];
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = {
+    description = "Wayland session using Wayfire for the MATE desktop";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index f91feb7cf5bc..80c43633997d 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-wayland-session = callPackage ./mate-wayland-session { };
       mozo = callPackage ./mozo { };
       pluma = callPackage ./pluma { };
       python-caja = callPackage ./python-caja { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-user-guide = lib.warnOnInstantiate "‘mate.mate-user-guide’ was moved to top-level. Please use ‘pkgs.mate-user-guide’ directly" pkgs.mate-user-guide; # Added on 2026-02-08
   mate-user-share = lib.warnOnInstantiate "‘mate.mate-user-share’ was moved to top-level. Please use ‘pkgs.mate-user-share’ directly" pkgs.mate-user-share; # Added on 2026-02-08
   mate-utils = lib.warnOnInstantiate "‘mate.mate-utils’ was moved to top-level. Please use ‘pkgs.mate-utils’ directly" pkgs.mate-utils; # Added on 2026-02-08
+  mate-wayland-session = lib.warnOnInstantiate "‘mate.mate-wayland-session’ was moved to top-level. Please use ‘pkgs.mate-wayland-session’ directly" pkgs.mate-wayland-session; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-wayland-session/default.nix b/pkgs/desktops/mate/mate-wayland-session/default.nix
deleted file mode 100644
index d9f9ca89ef30..000000000000
--- a/pkgs/desktops/mate/mate-wayland-session/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  glib,
-  mate-polkit,
-  mate-notification-daemon,
-  mate-settings-daemon,
-  wayfire,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "mate-wayland-session";
-  version = "1.28.4";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "mate-wayland-session";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-jcYkiJOo1k0bMP/LkBW+QIrSyoj6qi8zZMTxqmuNQd0=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    glib
-  ];
-
-  postPatch = ''
-    substituteInPlace session/mate-wayland-components.sh \
-      --replace-fail "polkit-mate-authentication-agent-1" "${mate-polkit}/libexec/polkit-mate-authentication-agent-1" \
-      --replace-fail "mate-notification-daemon" "${mate-notification-daemon}/libexec/mate-notification-daemon" \
-      --replace-fail "mate-settings-daemon" "${mate-settings-daemon}/libexec/mate-settings-daemon" \
-      --replace-fail "cat /usr/bin/blueman-applet" "command -v blueman-applet" \
-      --replace-fail "cat /usr/bin/gnome-keyring-daemon" "command -v gnome-keyring-daemon"
-
-    substituteInPlace session/mate-wayland.sh \
-      --replace-fail "/usr/share/doc/wayfire/examples/wayfire.ini" "${wayfire.src}/wayfire.ini"
-  '';
-
-  passthru = {
-    providedSessions = [ "MATE" ];
-    updateScript = gitUpdater { rev-prefix = "v"; };
-  };
-
-  meta = {
-    description = "Wayland session using Wayfire for the MATE desktop";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
