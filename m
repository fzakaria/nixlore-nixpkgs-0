From: "tarzst" <git.3myp3@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dmemcg-booster: init at 0.1.3
Date: Mon, 24 Aug 2026 07:14:02 +0000
Message-ID: <555970.patch.79796c30a177@nixpkgs.nixlore.dev>
In-Reply-To: <555970@nixpkgs.nixlore.dev>
References: <555970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555970/commits/79796c30a17763c9482c2ff9600d32226a18a9bb
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/games/dmemcg-booster.nix | 37 +++++++++++++++++++
 3 files changed, 40 insertions(+)
 create mode 100644 nixos/modules/services/games/dmemcg-booster.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 24921c79fa4c..5dbe07c3b06d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -106,6 +106,8 @@
 
 - [kvrocks_exporter](https://github.com/RocksLabs/kvrocks_exporter), a Prometheus exporter for Kvrocks metrics. Available as [services.prometheus.exporters.kvrocks](#opt-services.prometheus.exporters.kvrocks.enable).
 
+- [dmemcg-booster](https://gitlab.steamos.cloud/holo/dmemcg-booster), a Service for enabling and controlling dmem cgroup limits for boosting foreground games. Available as [services.dmemcg-booster](#opt-services.dmemcg-booster.enable).
+
 - [Umbriel](https://docs.noctalia.dev/umbriel/), a Wayland compositor built on wlroots and SceneFX. Available as [programs.umbriel](#opt-programs.umbriel.enable).
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a7a07eff0c22..256cf27e985a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -664,6 +664,7 @@
   ./services/games/archisteamfarm.nix
   ./services/games/armagetronad.nix
   ./services/games/crossfire-server.nix
+  ./services/games/dmemcg-booster.nix
   ./services/games/factorio.nix
   ./services/games/freeciv.nix
   ./services/games/mchprs.nix
diff --git a/nixos/modules/services/games/dmemcg-booster.nix b/nixos/modules/services/games/dmemcg-booster.nix
new file mode 100644
index 000000000000..76ed870afd54
--- /dev/null
+++ b/nixos/modules/services/games/dmemcg-booster.nix
@@ -0,0 +1,37 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.dmemcg-booster;
+in
+{
+  options.services.dmemcg-booster = {
+    enable = lib.mkEnableOption "Service for enabling and controlling dmem cgroup limits for boosting foreground games";
+    package = lib.mkPackageOption pkgs "dmemcg-booster" { };
+    type = lib.mkOption {
+      default = "system";
+      description = "Whether to use the dmemcg-booster system service or user service";
+      type = lib.types.enum [
+        "system"
+        "user"
+      ];
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd = {
+      packages = [ cfg.package ];
+      services = lib.mkIf (cfg.type == "system") {
+        dmemcg-booster-system.wantedBy = [ "multi-user.target" ];
+      };
+      user.services = lib.mkIf (cfg.type == "user") {
+        dmemcg-booster-user.wantedBy = [ "graphical-session-pre.target" ];
+      };
+    };
+  };
+
+  meta = { inherit (pkgs.dmemcg-booster.meta) maintainers; };
+}
