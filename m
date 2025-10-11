From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dwl: fix extraSessionCommands
Date: Sat, 11 Oct 2025 17:56:23 +0000
Message-ID: <451077.patch.98299631ea92@nixpkgs.nixlore.dev>
In-Reply-To: <451077@nixpkgs.nixlore.dev>
References: <451077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451077/commits/98299631ea92fcca1752fa5961fec3446f308736
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dwl.nix | 42 ++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index 5e3ac932b212..9cd4309e2a84 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -35,6 +35,9 @@ in
     };
 
     extraSessionCommands = lib.mkOption {
+      example = ''
+        foot --server &
+      '';
       default = "";
       type = lib.types.lines;
       description = ''
@@ -59,13 +62,40 @@ in
     environment.etc."xdg/dwl-session" = {
       text = ''
         #!${pkgs.runtimeShell}
-        # Import environment variables
-        ${cfg.extraSessionCommands}
-        # Setup systemd user environment
-        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY
+        set -euo pipefail
+
+        # Set session info
+        export XDG_SESSION_TYPE=wayland
+        export XDG_CURRENT_DESKTOP=dwl
+
+        # Path to compositor and socket
+        DWL_BIN="${lib.getExe cfg.package}"
+        WAYLAND_SOCKET_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
+        WAYLAND_SOCKET_PATH="$WAYLAND_SOCKET_DIR/wayland-0"
+
+        # Start dwl in background
+        "$DWL_BIN" &
+        DWL_PID=$!
+
+        # Wait for dwl to create the Wayland socket
+        echo "Waiting for dwl to initialize..."
+        for _ in $(seq 1 50); do
+            if [ -S "$WAYLAND_SOCKET_PATH" ]; then
+                echo "dwl socket detected: $WAYLAND_SOCKET_PATH"
+                break
+            fi
+            sleep 0.1
+        done
+
+        # Export and import environment
+        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP
         systemctl --user start dwl-session.target
-        # Start dwl
-        exec ${lib.getExe cfg.package}
+
+        # Launch extraSessionCommands
+        ${cfg.extraSessionCommands}
+
+        # Wait for dwl to exit (cleans up properly)
+        wait "$DWL_PID"
       '';
       mode = "0755"; # Make it executable
     };
