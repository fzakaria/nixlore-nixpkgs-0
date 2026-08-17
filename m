From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: don't restart gnome-session-monitor.service on switch
Date: Mon, 17 Aug 2026 06:50:28 +0000
Message-ID: <553542.patch.376e627e26fd@nixpkgs.nixlore.dev>
In-Reply-To: <553542@nixpkgs.nixlore.dev>
References: <553542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553542/commits/376e627e26fdc3a9d3efb6e8e8af43c0a5faec3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses `overrideStrategy = "asDropin";` to force the creation of a drop-in.

Without this, by default, NixOS would create `gnome-session-monitor.service`
if not present. That could cause some issues as described in:

https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4457203746
(cherry picked from commit 27ed79c4e58bbf156598af7fcfb1eafc31015e32)
---
 nixos/modules/services/desktop-managers/gnome.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 3747a491098f..43b0d31c07b8 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -396,6 +396,15 @@ in
         pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
       ];
 
+      # Restarting this unit terminates the active GNOME session.
+      systemd.user.services.gnome-session-monitor = {
+        restartIfChanged = false;
+        overrideStrategy = "asDropin";
+        # No need to add the NixOS default Environment="Path=coreutils:...",
+        # to the gnome-session-monitor service.
+        enableDefaultPath = false;
+      };
+
       services.udev.packages = [
         # Force enable KMS modifiers for devices that require them.
         # https://gitlab.gnome.org/GNOME/pkgs.mutter/-/merge_requests/1443
