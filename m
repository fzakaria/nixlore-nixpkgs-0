From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: allow root wrapper to be disabled
Date: Fri, 10 Jul 2026 19:48:05 +0000
Message-ID: <540487.patch.7339f58dc43c@nixpkgs.nixlore.dev>
In-Reply-To: <540487@nixpkgs.nixlore.dev>
References: <540487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540487/commits/7339f58dc43c54bc46544d495605b4d5c6612514
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/526193

Users that do not want the wrapper should be able to opt out of it
---
 nixos/modules/programs/wayland/hyprland.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index cd041ad85f91..291fa744eca0 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -76,6 +76,16 @@ in
         Enabled by default for Hyprland versions older than 0.41.2.
       '';
     };
+
+    rootWrapper.enable = lib.mkEnableOption null // {
+      description = ''
+        Whether to wrap the `Hyprland` binary and make it owned by the `root` user, and grant CAP_SYS_NICE.
+
+        Disable this option if you need environment variables like `TZDIR` to be preserved as the musl
+        wrapper automatically strips some of these variables.
+      '';
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -91,6 +101,7 @@ in
         # Hyprland needs permissions to give itself SCHED_RR on startup:
         # https://github.com/hyprwm/Hyprland/blob/main/src/init/initHelpers.cpp
         security.wrappers.Hyprland = {
+          inherit (cfg.rootWrapper) enable;
           owner = "root";
           group = "root";
           capabilities = "cap_sys_nice+ep";
