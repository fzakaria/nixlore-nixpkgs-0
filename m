From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/comfyui: init
Date: Sat, 02 May 2026 04:53:12 +0000
Message-ID: <515744.patch.81fce9d2aafb@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/81fce9d2aafbe72d0ec984f5485c0944c2eaaaac
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |   1 +
 nixos/modules/services/misc/comfyui.nix | 133 ++++++++++++++++++++++++
 2 files changed, 134 insertions(+)
 create mode 100644 nixos/modules/services/misc/comfyui.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 78a596154c48..b824100ab339 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -854,6 +854,7 @@
   ./services/misc/cgminer.nix
   ./services/misc/clipcat.nix
   ./services/misc/clipmenu.nix
+  ./services/misc/comfyui.nix
   ./services/misc/confd.nix
   ./services/misc/conman.nix
   ./services/misc/cpuminer-cryptonight.nix
diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
new file mode 100644
index 000000000000..e80ad201ec96
--- /dev/null
+++ b/nixos/modules/services/misc/comfyui.nix
@@ -0,0 +1,133 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.comfyui;
+in
+{
+  options = {
+    services.comfyui = {
+      enable = lib.mkEnableOption "ComfyUI";
+      package = lib.mkPackageOption pkgs "comfyui" { };
+
+      listen = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [
+          "127.0.0.1"
+          "::1"
+        ];
+        example = [
+          "0.0.0.0"
+          "::"
+        ];
+        description = ''
+          The host addresses on which ComfyUI should listen.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8188;
+        example = 1234;
+        description = ''
+          The port on that ComfyUI will listen.
+        '';
+      };
+
+      extraArgs = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [
+          "--enable-assets"
+          "--preview-method=auto"
+        ];
+        description = ''
+          Extra arguments to pass to the server. See `comfyui --help` for available args.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.comfyui.extraArgs = [
+      "--base-directory=/var/lib/comfyui"
+      "--database-url=sqlite:////var/lib/comfyui/user/comfyui.db"
+      "--listen=${lib.concatStringsSep "," cfg.listen}"
+      "--port=${toString cfg.port}"
+    ];
+
+    systemd.services.comfyui = {
+      description = "Powerful and modular diffusion model GUI, api and backend";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      preStart = ''
+        for d in custom_nodes input output models; do
+          if [[ ! -d /var/lib/comfyui/$d ]]; then
+            cp --no-preserve=all -r ${cfg.package}/share/comfyui/$d /var/lib/comfyui/
+          fi
+        done
+      '';
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraArgs}";
+        Group = "comfyui";
+        Restart = "always";
+        RestartSec = "5sec"; # don't crash loop immediately
+        StateDirectory = "comfyui";
+        Type = "simple";
+        User = "comfyui";
+
+        # required for Torch and GPU acceleration
+        BindReadOnlyPaths = [ "/proc/cpuinfo" ];
+        PrivateDevices = false;
+        ProcSubset = "all";
+
+        CapabilityBoundingSet = [ "" ];
+        DeviceAllow = null;
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = "tmpfs";
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RuntimeDirectoryMode = "700";
+        StateDirectoryMode = "700";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+        ];
+      };
+    };
+
+    users = {
+      groups.comfyui = { };
+      users.comfyui = {
+        group = "comfyui";
+        home = "/var/lib/comfyui";
+        isSystemUser = true;
+      };
+    };
+  };
+
+  meta.maintainers = pkgs.comfyui.meta.maintainers;
+}
