From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: don't restart gnome-session-monitor.service on switch
Date: Sun, 28 Jun 2026 21:50:22 +0000
Message-ID: <536457.patch.27ed79c4e58b@nixpkgs.nixlore.dev>
In-Reply-To: <536457@nixpkgs.nixlore.dev>
References: <536457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536457/commits/27ed79c4e58bbf156598af7fcfb1eafc31015e32
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses `overrideStrategy = "asDropin";` to force the creation of a drop-in.

Without this, by default, NixOS would create `gnome-session-monitor.service`
if not present. That could cause some issues as described in:

https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4457203746
---
 nixos/modules/services/desktop-managers/gnome.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 1d850f1f26e5..6dd4ceec4370 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -400,6 +400,15 @@ in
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
