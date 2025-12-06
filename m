From: "Cat" <cat@denperidge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: nvidia application profile
Date: Sat, 06 Dec 2025 23:40:30 +0000
Message-ID: <468569.patch.879ddb5e5cc7@nixpkgs.nixlore.dev>
In-Reply-To: <468569@nixpkgs.nixlore.dev>
References: <468569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468569/commits/879ddb5e5cc724290c0c0998e3a4c57262d81362
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 27 +++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 58b36fe42ab8..5e3bde65b6f8 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -53,6 +53,33 @@ in
           # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
           extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
         };
+
+        # Recommended for Nvidia GPU's
+        # https://github.com/YaLTeR/niri/wiki/Nvidia#high-vram-usage-fix
+        environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text =
+          ''
+            {
+              "rules": [
+                  {
+                      "pattern": {
+                          "feature": "procname",
+                          "matches": "niri"
+                      },
+                      "profile": "Limit Free Buffer Pool On Wayland Compositors"
+                  }
+              ],
+              "profiles": [
+                  {
+                      "name": "Limit Free Buffer Pool On Wayland Compositors",
+                      "settings": [
+                          {
+                              "key": "GLVidHeapReuseRatio",
+                              "value": 0
+                          }
+                      ]
+                  }
+              ]
+            }'';
       }
 
       (import ./wayland-session.nix {
