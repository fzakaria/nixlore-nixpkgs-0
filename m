From: "ErrorNoInternet" <errornointernet@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: add cap_sys_nice capability
Date: Mon, 06 Apr 2026 23:35:37 +0000
Message-ID: <507419.patch.da13d40d003f@nixpkgs.nixlore.dev>
In-Reply-To: <507419@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419/commits/da13d40d003f94c39721a5b015bd7e5071313db5
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup, Hyprland tries to set its own scheduling policy to SCHED_RR
for a boost in responsiveness when the system is under load. This requires
the cap_sys_nice capability to function.
---
 nixos/modules/programs/wayland/hyprland.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 744f7af70fe5..8e6e7ea3f2f4 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -83,6 +83,15 @@ in
       {
         environment.systemPackages = [ cfg.package ];
 
+        # Hyprland needs permissions to give itself SCHED_RR on startup:
+        # https://github.com/hyprwm/Hyprland/blob/main/src/init/initHelpers.cpp
+        security.wrappers.Hyprland = {
+          owner = "root";
+          group = "root";
+          capabilities = "cap_sys_nice+ep";
+          source = lib.getExe cfg.package;
+        };
+
         xdg.portal = {
           enable = true;
           extraPortals = [ cfg.portalPackage ];
