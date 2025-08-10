From: "Score_Under" <seejay.11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/display-managers: fix double xprofile sourcing issue
Date: Sun, 10 Aug 2025 01:31:32 +0000
Message-ID: <432404.patch.6c4e9c1ad165@nixpkgs.nixlore.dev>
In-Reply-To: <432404@nixpkgs.nixlore.dev>
References: <432404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432404/commits/6c4e9c1ad16530665b36f3ff8aadf3bb3d72213b
X-GitHub-Login: ScoreUnder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 .../services/x11/display-managers/default.nix | 38 ++++++++++++-------
 2 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index eca0f9b880d6..3ee9a7e18152 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -436,6 +436,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
   the kernel ring buffer (dmesg) to rotate quickly and potentially discard more
   relevant diagnostic information.
 
+- The default xsession script provided by `services.x11.display-managers` has been changed to avoid running `~/.xprofile` twice. The `_DID_SYSTEMD_CAT` variable is now no longer available to xsession scripts.
+
 - The `services.calibre-web` systemd service has been hardened with additional sandboxing restrictions.
 
 - `services.kanidm` options for server, client and unix were moved under dedicated namespaces.
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 2f9a8dcb210a..9ce2f5c0469f 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -63,6 +63,31 @@ let
   xsessionWrapper = pkgs.writeScript "xsession-wrapper" ''
     #! ${pkgs.bash}/bin/bash
 
+    ${optionalString config.services.displayManager.logToJournal ''
+      # Pass logging to systemd's journal.
+      # Must come first, as this re-executes the whole script and we shouldn't
+      # be re-executing most of the remaining commands in here.
+      if [ -z "$_DID_SYSTEMD_CAT" ]; then
+        export _DID_SYSTEMD_CAT=1
+        exec ${config.systemd.package}/bin/systemd-cat -t xsession "$0" "$@"
+      fi
+      unset _DID_SYSTEMD_CAT
+    ''}
+
+    ${optionalString
+      (config.services.displayManager.logToJournal && config.services.displayManager.logToFile)
+      ''
+        exec > >(tee ~/.xsession-errors) 2>&1
+      ''
+    }
+
+    ${optionalString
+      (!config.services.displayManager.logToJournal && config.services.displayManager.logToFile)
+      ''
+        exec > ~/.xsession-errors 2>&1
+      ''
+    }
+
     # Shared environment setup for graphical sessions.
 
     . /etc/profile
@@ -77,17 +102,6 @@ let
         source ~/.xprofile
     fi
 
-    ${optionalString config.services.displayManager.logToJournal ''
-      if [ -z "$_DID_SYSTEMD_CAT" ]; then
-        export _DID_SYSTEMD_CAT=1
-        exec ${config.systemd.package}/bin/systemd-cat -t xsession "$0" "$@"
-      fi
-    ''}
-
-    ${optionalString config.services.displayManager.logToFile ''
-      exec &> >(tee ~/.xsession-errors)
-    ''}
-
     # Load X defaults. This should probably be safe on wayland too.
     ${pkgs.xrdb}/bin/xrdb -merge ${xresourcesXft}
     if test -e ~/.Xresources; then
@@ -117,8 +131,6 @@ let
     # .local/share doesn't exist yet.
     mkdir -p "''${XDG_DATA_HOME:-$HOME/.local/share}"
 
-    unset _DID_SYSTEMD_CAT
-
     ${cfg.displayManager.sessionCommands}
 
     ${fakeSession "start"}
