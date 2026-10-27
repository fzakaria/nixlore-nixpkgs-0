From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation/podman: use stable path for catatonit
Date: Tue, 27 Oct 2026 13:13:29 +0000
Message-ID: <579651.patch.e43844479dd9@nixpkgs.nixlore.dev>
In-Reply-To: <579651@nixpkgs.nixlore.dev>
References: <579651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579651/commits/e43844479dd956e5437e7204f06858215631e00f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/350186
---
 .../manual/release-notes/rl-2611.section.md   |  4 ++++
 nixos/modules/virtualisation/containers.nix   | 19 ++++++++++++++++++-
 .../modules/virtualisation/podman/default.nix | 15 ++++++++++++---
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4f64702bfee1..12a0b00f934a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -318,6 +318,10 @@
   - Upgrading with `nixos-rebuild boot` and rebooting is recommended, to complete the BoltDB migration and drop stale iptables rules.
   - See upstream release notes: https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600
 
+- `virtualisation.podman.enable` now sets a default stable path for the init binary used by podman.
+  This prevents containers using `--init` to break between updates.
+  Containers started with `--init` must be recreated to pick up the new path.
+
 - `qt.platformTheme` no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
 
 - `pkgs.php` now points to PHP 8.5
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 41d609b6380b..b4821444f8ad 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -171,7 +171,24 @@ in
         ++ lib.optional (lib.hasAttrByPath [ "storage" "runroot" ] cfg.storage.settings) ''
           virtualisation.containers.storage.settings.storage.runroot now applies to both rootful and rootless podman and will likely not work as intended.
           Use virtualisation.containers.storage.{rootful,rootless}.settings.storage.runroot instead.
-        '';
+        ''
+        ++
+          lib.optional
+            (
+              lib.hasAttrByPath [
+                "engine"
+                "init_path"
+              ] cfg.containersConf.settings
+              && lib.hasAttrByPath [
+                "containers"
+                "init_path"
+              ] cfg.containersConf.settings
+            )
+            ''
+              Both `engine.init_path` and `containers.init_path` are set in virtualisation.containers.containersConf.settings.
+              `engine.init_path` is undocumented and has a lower priority than `containers.init_path`.
+              Please use `containers.init_path` instead.
+            '';
 
       virtualisation.containers = {
         containersConf.settings = {
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 203b619067e4..5d8324dd5f34 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -254,7 +254,18 @@ in
         ''
       ];
 
-      environment.systemPackages = [ cfg.package ] ++ lib.optional cfg.dockerCompat dockerCompat;
+      environment = {
+        systemPackages = [ cfg.package ] ++ lib.optional cfg.dockerCompat dockerCompat;
+        # To provide helper binaries (e.g. catatonit) with stable paths.
+        pathsToLink = [ "/libexec/podman" ];
+      };
+
+      virtualisation.containers = {
+        enable = true;
+        containersConf.settings = {
+          containers.init_path = lib.mkDefault "/run/current-system/sw/libexec/podman/catatonit";
+        };
+      };
 
       # https://github.com/containers/podman/blob/097cc6eb6dd8e598c0e8676d21267b4edb11e144/docs/tutorials/basic_networking.md#default-network
       environment.etc."containers/networks/podman.json" = lib.mkIf (cfg.defaultNetwork.settings != { }) {
@@ -277,8 +288,6 @@ in
             ++ lib.singleton (if isNftables then "podman*" else "podman+")
           );
 
-      virtualisation.containers.enable = true;
-
       systemd.packages = [ cfg.package ];
 
       systemd.services.podman-prune = {
