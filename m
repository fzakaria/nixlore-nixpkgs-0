From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/networkmanager: write ensureProfiles before NetworkManager starts
Date: Mon, 07 Dec 2026 13:05:33 +0000
Message-ID: <598758.patch.a4b31ecae560@nixpkgs.nixlore.dev>
In-Reply-To: <598758@nixpkgs.nixlore.dev>
References: <598758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598758/commits/a4b31ecae56050b38f5f0d9cd269b7c3c7524d77
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md    |  2 ++
 nixos/modules/services/networking/networkmanager.nix | 11 ++++++++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..e3bcf4977316 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,6 +22,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `NetworkManager-ensure-profiles.service`, which writes [](#opt-networking.networkmanager.ensureProfiles.profiles), now runs before `NetworkManager.service` instead of after it, so `network-online.target` waits for declarative profiles as it does for profiles in `/etc`. Customizations of this unit that need NetworkManager to be running, such as `nmcli` calls in its `postStart` or `after = [ "NetworkManager.service" ]` (which now forms an ordering cycle), should move to a separate unit ordered after `NetworkManager.service`.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 0808a79cf445..b83c4f1ce550 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -654,8 +654,11 @@ in
     systemd.services.NetworkManager-ensure-profiles = mkIf (cfg.ensureProfiles.profiles != { }) {
       description = "Ensure that NetworkManager declarative profiles are created";
       wantedBy = [ "multi-user.target" ];
-      before = [ "network-online.target" ];
-      after = [ "NetworkManager.service" ];
+      # NetworkManager-wait-online only waits for profiles that NetworkManager knows at startup.
+      before = [
+        "network-online.target"
+        "NetworkManager.service"
+      ];
       path = pluginRuntimeDeps;
       script =
         let
@@ -668,7 +671,9 @@ in
           ${pkgs.envsubst}/bin/envsubst -i ${ini.generate (lib.escapeShellArg profile.n) profile.v} > ${path (lib.escapeShellArg profile.n)}
         '') (lib.mapAttrsToList (n: v: { inherit n v; }) cfg.ensureProfiles.profiles)
         + ''
-          ${cfg.package}/bin/nmcli connection reload
+          if systemctl is-active --quiet NetworkManager; then
+            ${cfg.package}/bin/nmcli connection reload
+          fi
         '';
       serviceConfig = {
         EnvironmentFile = cfg.ensureProfiles.environmentFiles;
