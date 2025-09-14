From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/pantheon, pantheon.elementary-greeter: Default to pantheon-wayland session
Date: Sun, 14 Sep 2025 04:35:14 +0000
Message-ID: <442810.patch.f5a800015072@nixpkgs.nixlore.dev>
In-Reply-To: <442810@nixpkgs.nixlore.dev>
References: <442810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442810/commits/f5a80001507213f1cfd309259d8b81edae70344a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See elementary/session-settings issue 91.
---
 nixos/doc/manual/release-notes/rl-2511.section.md      |  2 ++
 nixos/modules/services/desktop-managers/pantheon.nix   |  9 ++++++++-
 nixos/tests/pantheon.nix                               |  1 -
 .../pantheon/desktop/elementary-greeter/default.nix    | 10 +++++++---
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index fbc2a0a100dd..636be077d135 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -244,6 +244,8 @@
 
 - mate-wayland-session 1.28.4 is now using the default wayfire decorator instead of firedecor, thus `services.xserver.desktopManager.mate.enableWaylandSession` is no longer shipping firedecor. If you are experiencing broken window decorations after upgrade, backup and remove `~/.config/mate/wayfire.ini` and re-login.
 
+- Due to [deprecation of gnome-session X11 support](https://blogs.gnome.org/alatiera/2025/06/08/the-x11-session-removal/), `services.desktopManager.pantheon` now defaults to pantheon-wayland session. The X11 session will be removed before gnome-session 49 lands.
+
 - `services.gitea` supports sending notifications with sendmail again. To do this, activate the parameter `services.gitea.mailerUseSendmail` and configure SMTP server.
 
 - Revamp of the ACME certificate acquisication and renewal process to help scale systems with lots (100+) of certificates.
diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 407f31cda7ff..d8beeca81b0d 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -121,7 +121,14 @@ in
 
       # Without this, elementary LightDM greeter will pre-select non-existent `default` session
       # https://github.com/elementary/greeter/issues/368
-      services.displayManager.defaultSession = mkDefault "pantheon";
+      services.displayManager.defaultSession = mkDefault "pantheon-wayland";
+      programs.dconf.profiles.user.databases = [
+        {
+          settings."io/elementary/greeter" = {
+            last-session-type = "pantheon-wayland";
+          };
+        }
+      ];
 
       environment.extraInit = ''
         ${concatMapStrings (p: ''
diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index 6b92811ea316..7ceba2e30cb3 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -33,7 +33,6 @@
       services.displayManager = {
         autoLogin.enable = true;
         autoLogin.user = nodes.machine.users.users.alice.name;
-        defaultSession = "pantheon-wayland";
       };
 
       # We ship pantheon.appcenter by default when this is enabled.
diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index 819742643724..fd296dd49790 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -20,6 +20,7 @@
   gnome-settings-daemon,
   mutter,
   elementary-icon-theme,
+  elementary-settings-daemon,
   wingpanel-with-indicators,
   elementary-gtk-theme,
   nixos-artwork,
@@ -33,13 +34,15 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-greeter";
-  version = "8.0.1";
+  # To allow overriding last-session-type.
+  # nixpkgs-update: no auto update
+  version = "8.0.1-unstable-2025-09-14";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "greeter";
-    rev = version;
-    sha256 = "sha256-T/tI8WRVbTLdolDYa98M2Vm26p0xhGiai74lXAlpQ8k=";
+    rev = "2461ad1be4a4d0e541879abe869cf8911f505215";
+    hash = "sha256-rDlaL2KCm0tz73cwHLgNAD7Ddbn1QFJVa+Syh5eTfWo=";
   };
 
   patches = [
@@ -65,6 +68,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     accountsservice
     elementary-icon-theme
+    elementary-settings-daemon
     gala # for io.elementary.desktop.background
     gnome-desktop
     gnome-settings-daemon
