From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic: use oo7 for Secret portal
Date: Mon, 06 Jul 2026 22:07:23 +0000
Message-ID: <539086.patch.06c8448645ee@nixpkgs.nixlore.dev>
In-Reply-To: <539086@nixpkgs.nixlore.dev>
References: <539086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539086/commits/06c8448645eedab806523d2dbd6a0f184a8d897d
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md  |  2 ++
 nixos/modules/services/desktop-managers/cosmic.nix | 10 ++++++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01507338ec5f..92b5a754ce5c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -75,6 +75,8 @@
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
+- COSMIC now uses `oo7` as its default Secret Service provider, matching COSMIC's upstream portal configuration. Existing GNOME keyring data is not migrated automatically. Users may need to re-enter credentials after switching; set [](#opt-services.gnome.gnome-keyring.enable) to `true` temporarily if access to the old GNOME keyring is still required.
+
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 61e01c090d7a..c80a436141bf 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -117,6 +117,7 @@ in
       portal = {
         enable = true;
         extraPortals = with pkgs; [
+          oo7-portal
           xdg-desktop-portal-cosmic
           xdg-desktop-portal-gtk
         ];
@@ -124,7 +125,10 @@ in
       };
     };
 
-    systemd.packages = [ pkgs.cosmic-session ];
+    systemd.packages = with pkgs; [
+      cosmic-session
+      oo7-server
+    ];
 
     fonts.packages = with pkgs; [
       fira
@@ -164,7 +168,9 @@ in
     networking.networkmanager.enable = lib.mkDefault true;
     services.acpid.enable = lib.mkDefault true;
     services.avahi.enable = lib.mkDefault true;
-    services.gnome.gnome-keyring.enable = lib.mkDefault true;
+    # COSMIC's upstream portal config prefers oo7-portal for
+    # org.freedesktop.impl.portal.Secret, with gnome-keyring only as fallback.
+    services.gnome.gnome-keyring.enable = lib.mkDefault false;
     services.gvfs.enable = lib.mkDefault true;
     services.orca.enable = lib.mkDefault (notExcluded pkgs.orca);
     services.power-profiles-daemon.enable = lib.mkDefault (
