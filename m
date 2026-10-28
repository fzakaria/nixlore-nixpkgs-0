From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/hyprland: use rtkit instead of cap_sys_nice wrapper
Date: Wed, 28 Oct 2026 11:12:59 +0000
Message-ID: <580006.patch.f61056b64832@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006/commits/f61056b648325532ff79003dc161cf1f708909a0
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.57.0, Hyprland asks rtkit for SCHED_RR when it cannot set it
directly. Enable rtkit by default and drop the cap_sys_nice security
wrapper.

With the wrapper, the compositor process, including any plugins it
loads, ran with CAP_SYS_NICE for every user who could start it. rtkit
grants realtime scheduling through polkit to local sessions only.
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/programs/wayland/hyprland.nix       | 10 ++--------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e0b4db29dd92..a68244fa0d87 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -528,6 +528,8 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- [`programs.hyprland`](#opt-programs.hyprland.enable) no longer installs a `cap_sys_nice` security wrapper for `Hyprland`. Since 0.57.0, Hyprland requests realtime scheduling from rtkit instead, so the module now enables [`security.rtkit`](#opt-security.rtkit.enable) by default.
+
 - [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
 
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 398cc74189f1..ada935e3ca08 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -89,14 +89,8 @@ in
           pathsToLink = [ "/share/hypr" ];
         };
 
-        # Hyprland needs permissions to give itself SCHED_RR on startup:
-        # https://github.com/hyprwm/Hyprland/blob/main/src/init/initHelpers.cpp
-        security.wrappers.Hyprland = {
-          owner = "root";
-          group = "root";
-          capabilities = "cap_sys_nice+ep";
-          source = lib.getExe cfg.package;
-        };
+        # Hyprland asks rtkit for SCHED_RR on startup
+        security.rtkit.enable = lib.mkDefault true;
 
         xdg.portal = {
           enable = true;
