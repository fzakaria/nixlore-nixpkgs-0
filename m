From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/toothspin: init
Date: Mon, 30 Nov 2026 19:03:37 +0000
Message-ID: <595730.patch.0603da5de602@nixpkgs.nixlore.dev>
In-Reply-To: <595730@nixpkgs.nixlore.dev>
References: <595730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595730/commits/0603da5de6029141194ae6569a6ad00bf0149798
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7072342028dc35c33e96fe51446e4da7d651998)
---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/audio/toothspin.nix | 134 +++++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 nixos/modules/services/audio/toothspin.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..d5a46a87f30d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -483,6 +483,7 @@
   ./services/audio/soloist.nix
   ./services/audio/spotifyd.nix
   ./services/audio/squeezelite.nix
+  ./services/audio/toothspin.nix
   ./services/audio/tts.nix
   ./services/audio/ympd.nix
   ./services/autotierfs.nix
diff --git a/nixos/modules/services/audio/toothspin.nix b/nixos/modules/services/audio/toothspin.nix
new file mode 100644
index 000000000000..317bd4da7956
--- /dev/null
+++ b/nixos/modules/services/audio/toothspin.nix
@@ -0,0 +1,134 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.toothspin;
+in
+{
+  options.services.toothspin = {
+    enable = lib.mkEnableOption "ToothSpin Bluetooth audio input";
+
+    package = lib.mkPackageOption pkgs "toothspin" { };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to an environment file, as defined in {manpage}`systemd.exec(5)`,
+        Use this for secrets such as `MA_TOKEN`.
+        See <https://github.com/eknoes/toothspin/blob/main/README.md#configuration> for a full list of environment variables.
+      '';
+    };
+
+    bluetoothName = lib.mkOption {
+      type = lib.types.str;
+      default = "ToothSpin";
+      description = "Bluetooth device name to advertise.";
+    };
+
+    webPort = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "TCP port for the ToothSpin web interface.";
+    };
+
+    musicAssistantUrl = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        URL of the Music Assistant server. When this is null, mDNS is used to discover Music Assistant.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "toothspin";
+      description = "User account under which ToothSpin runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "toothspin";
+      description = "Primary group for the ToothSpin service user.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.bluetooth = {
+      enable = true;
+      # The hostname plugin would otherwise override General.Class.
+      disabledPlugins = [ "hostname" ];
+      # https://github.com/eknoes/toothspin/blob/main/deploy/bluetooth/main.conf
+      settings = {
+        General = {
+          Class = "0x000414";
+          DiscoverableTimeout = 0;
+          PairableTimeout = 0;
+          FastConnectable = true;
+        };
+        Policy = {
+          AutoEnable = true;
+          ReconnectAttempts = 0;
+        };
+      };
+    };
+
+    services.pipewire = {
+      enable = true;
+      audio.enable = true;
+      systemWide = true;
+      wireplumber.configPackages = [
+        (pkgs.runCommand "50-toothspin.conf" { } ''
+          dir=$out/share/wireplumber/wireplumber.conf.d/
+          mkdir -p $dir
+          cp ${cfg.package.src}/deploy/pipewire/50-toothspin.conf $dir
+        '')
+      ];
+    };
+
+    systemd.services.toothspin = {
+      description = "ToothSpin Bluetooth audio input";
+      after = [
+        "network.target"
+        "pipewire.target"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ pkgs.pipewire ];
+
+      environment = {
+        BT_NAME = cfg.bluetoothName;
+        DATA_DIR = "/var/lib/toothspin";
+        PIPEWIRE_RUNTIME_DIR = "/run/pipewire";
+        PYTHONUNBUFFERED = "1";
+        WEB_PORT = toString cfg.webPort;
+      }
+      // lib.optionalAttrs (cfg.musicAssistantUrl != null) {
+        MA_URL = cfg.musicAssistantUrl;
+      };
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        StateDirectory = "toothspin";
+        User = cfg.user;
+        Group = cfg.group;
+      }
+      // lib.optionalAttrs (cfg.environmentFile != null) {
+        EnvironmentFile = [ cfg.environmentFile ];
+      };
+    };
+
+    users = {
+      groups.${cfg.group} = { };
+      users.${cfg.user} = {
+        description = "ToothSpin service user";
+        inherit (cfg) group;
+        isSystemUser = true;
+        extraGroups = [ "pipewire" ];
+      };
+    };
+  };
+}
