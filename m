From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: don't restart gnome-terminal-server.service on switch
Date: Tue, 08 Sep 2026 17:33:56 +0000
Message-ID: <561338.patch.f91967d57577@nixpkgs.nixlore.dev>
In-Reply-To: <561338@nixpkgs.nixlore.dev>
References: <561338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561338/commits/f91967d57577ce1a4a220c3b2da42a3215fcb12c
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/gnome.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index d6537622102f..9fcdc6e80e9e 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -400,14 +400,12 @@ in
         pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
       ];
 
-      # Restarting this unit terminates the active GNOME session.
-      systemd.user.services.gnome-session-monitor = {
-        restartIfChanged = false;
+      # Suppress restarting some units to avoid terminating active GNOME sessions and windows.
+      systemd.user.services = lib.genAttrs [ "gnome-session-monitor" "gnome-terminal-server" ] (_: {
         overrideStrategy = "asDropin";
-        # No need to add the NixOS default Environment="Path=coreutils:...",
-        # to the gnome-session-monitor service.
-        enableDefaultPath = false;
-      };
+        restartIfChanged = false;
+        enableDefaultPath = false; # No need to add the NixOS default Environment="Path=coreutils:..."
+      });
 
       services.udev.packages = [
         # Force enable KMS modifiers for devices that require them.
