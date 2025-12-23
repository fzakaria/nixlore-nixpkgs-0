From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tlp: add support for profiles daemon
Date: Tue, 23 Dec 2025 17:27:33 +0000
Message-ID: <473626.patch.062b56f5ae0b@nixpkgs.nixlore.dev>
In-Reply-To: <473626@nixpkgs.nixlore.dev>
References: <473626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473626/commits/062b56f5ae0b3054eeb7e03bb00a7bb5aa8a85a0
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tlp.nix | 39 +++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 63126123f532..d8db8fd3ac7d 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -26,6 +26,12 @@ in
         description = "Whether to enable the TLP power management daemon.";
       };
 
+      profilesDaemon = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to enable the TLP profiles daemon.";
+      };
+
       settings = lib.mkOption {
         type =
           with lib.types;
@@ -57,8 +63,16 @@ in
 
       package = lib.mkOption {
         type = lib.types.package;
-        default = pkgs.tlp.override { inherit enableRDW; };
-        defaultText = "pkgs.tlp.override { enableRDW = config.networking.networkmanager.enable; }";
+        default = pkgs.tlp.override {
+          inherit enableRDW;
+          enablePD = cfg.profilesDaemon;
+        };
+        defaultText = ''
+          pkgs.tlp.override {
+            enableRDW = config.networking.networkmanager.enable;
+            enablePD = config.services.tlp.profilesDaemon;
+          }
+        '';
         description = "The tlp package to use.";
       };
     };
@@ -80,6 +94,19 @@ in
           Set `services.tlp.settings.SATA_LINKPWR_ON_AC` and `services.tlp.settings.SATA_LINKPWR_ON_BAT` instead.
         '';
       }
+      {
+        assertion = cfg.profilesDaemon -> !config.services.power-profiles-daemon.enable;
+        message = ''
+          `services.tlp.profilesDaemon` conflicts with `config.services.power-profiles-daemon.enable`.
+        '';
+      }
+      {
+        assertion =
+          cfg.profilesDaemon -> !(config.services.tuned.enable && config.services.tuned.ppdSupport);
+        message = ''
+          `services.tlp.profilesDaemon` conflicts with `config.services.tuned.ppdSupport`.
+        '';
+      }
     ];
 
     environment.etc = {
@@ -106,6 +133,10 @@ in
         CPU_SCALING_MAX_FREQ_ON_BAT = maybeDefault cfg.cpufreq.max;
       };
 
+    security.polkit.enable = lib.mkIf cfg.profilesDaemon true;
+
+    services.dbus.packages = lib.optional cfg.profilesDaemon cfg.package;
+
     services.udev.packages = [ cfg.package ];
 
     systemd = {
@@ -142,6 +173,10 @@ in
         # won't fail due to the save dir not existing.
         serviceConfig.StateDirectory = "tlp";
       };
+
+      services.tlp-pd = lib.mkIf cfg.profilesDaemon {
+        wantedBy = [ "graphical.target" ];
+      };
     };
   };
 }
