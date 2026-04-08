From: =?utf-8?q?Stanislav_Ochotnick=C3=BD?= <stanislav@ochotnicky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: Add autoUpdate options
Date: Wed, 08 Apr 2026 11:40:26 +0000
Message-ID: <507869.patch.04abe94ee2f3@nixpkgs.nixlore.dev>
In-Reply-To: <507869@nixpkgs.nixlore.dev>
References: <507869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507869/commits/04abe94ee2f3f0a18d14c5431c0e99c4425cbfa8
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow setting up flatpak service/timer to automatically update flatpak
apps once a day (or other chosen frequency). Useful in minimal desktop
environments which would not notify user about missing updates out of
the box.

This is modeled on systemd.autoUpgrade options/descriptions etc
---
 doc/release-notes/rl-2605.section.md        |  2 +
 nixos/modules/services/desktops/flatpak.nix | 86 +++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 2e5d9f73d444..e2a31aa3b854 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -264,6 +264,8 @@
 
 - `fetchPnpmDeps` and `pnpmConfigHook` were added as top-level attributes, replacing the now deprecated `pnpm.fetchDeps` and `pnpm.configHook` attributes.
 
+- `services.flatpak` now supports automatically updating applications using `autoUpdate` options
+
 - `buildNpmPackage` now supports `npmDepsFetcherVersion` (and `fetchNpmDeps` now supports `fetcherVersion`). Set to `2` to enable packument caching, which fixes builds for projects using npm workspaces.
 
 - Added `dell-bios-fan-control` package and service.
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 5756738c9fda..82667767d8f1 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -22,6 +22,72 @@ in
       enable = lib.mkEnableOption "flatpak";
 
       package = lib.mkPackageOption pkgs "flatpak" { };
+
+      autoUpdate = {
+        enable = lib.mkEnableOption "autoUpdate" // {
+          description = ''
+            Whether to periodically update Flatpak apps to the latest
+            version. If enabled, a systemd timer will run
+            `flatpak update --asumeyes --noninteractive` once a day.
+
+            This is usually handled by desktop environments, but it can
+            be useful to enable on a minimal desktop environment.
+          '';
+        };
+
+        dates = lib.mkOption {
+          type = lib.types.str;
+          default = "03:40";
+          example = "daily";
+          description = ''
+            How often or when update occurs. For most desktop and server systems
+            a sufficient update frequency is once a day.
+
+            The format is described in
+            {manpage}`systemd.time(7)`.
+          '';
+        };
+
+        randomizedDelaySec = lib.mkOption {
+          default = "0";
+          type = lib.types.str;
+          example = "45min";
+          description = ''
+            Add a randomized delay before each automatic update.
+            The delay will be chosen between zero and this value.
+            This value must be a time span in the format specified by
+            {manpage}`systemd.time(7)`
+          '';
+        };
+
+        fixedRandomDelay = lib.mkOption {
+          default = false;
+          type = lib.types.bool;
+          example = true;
+          description = ''
+            Make the randomized delay consistent between runs.
+            This reduces the jitter between automatic updates.
+            See {option}`randomizedDelaySec` for configuring the randomized delay.
+          '';
+        };
+
+        persistent = lib.mkOption {
+          default = true;
+          type = lib.types.bool;
+          example = false;
+          description = ''
+            Takes a boolean argument. If true, the time when the service
+            unit was last triggered is stored on disk. When the timer is
+            activated, the service unit is triggered immediately if it
+            would have been triggered at least once during the time when
+            the timer was inactive. Such triggering is nonetheless
+            subject to the delay imposed by RandomizedDelaySec=. This is
+            useful to catch up on missed runs of the service when the
+            system was powered down.
+          '';
+        };
+      };
+
     };
   };
 
@@ -49,6 +115,26 @@ in
     systemd.packages = [ cfg.package ];
     systemd.tmpfiles.packages = [ cfg.package ];
 
+    systemd.services.flatpak-update = {
+      startAt = lib.optional cfg.autoUpdate.enable cfg.autoUpdate.dates;
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      description = "Flatpak apps auto update";
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${lib.getExe' cfg.package "flatpak"} update --assumeyes --noninteractive";
+      };
+    };
+
+    systemd.timers.flatpak-update = lib.mkIf cfg.autoUpdate.enable {
+      description = "Timer for Flatpak auto update";
+      timerConfig = {
+        OnCalendar = cfg.autoUpdate.dates;
+        RandomizedDelaySec = cfg.autoUpdate.randomizedDelaySec;
+        Persistent = cfg.autoUpdate.persistent;
+      };
+    };
+
     environment.profiles = [
       "$HOME/.local/share/flatpak/exports"
       "/var/lib/flatpak/exports"
