From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/upki: add nixos module
Date: Sat, 08 Aug 2026 04:40:35 +0000
Message-ID: <550386.patch.a56e6f6f2681@nixpkgs.nixlore.dev>
In-Reply-To: <550386@nixpkgs.nixlore.dev>
References: <550386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550386/commits/a56e6f6f268129d9def85aa4fb91e79a807464d6
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix   |  1 +
 nixos/modules/programs/upki.nix | 97 +++++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/programs/upki.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7a7d54a9c6dd..918e6386ffe1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -346,6 +346,7 @@
   ./programs/tsm-client.nix
   ./programs/turbovnc.nix
   ./programs/udevil.nix
+  ./programs/upki.nix
   ./programs/usbtop.nix
   ./programs/vim.nix
   ./programs/virt-manager.nix
diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
new file mode 100644
index 000000000000..abbb26332ef0
--- /dev/null
+++ b/nixos/modules/programs/upki.nix
@@ -0,0 +1,97 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.upki;
+  format = pkgs.formats.toml { };
+  configFile = format.generate "upki.toml" cfg.settings;
+in
+{
+  options.services.upki = {
+    enable = lib.mkEnableOption "upki certificate infrastructure cache updates";
+
+    package = lib.mkPackageOption pkgs "upki" { };
+
+    interval = lib.mkOption {
+      type = lib.types.str;
+      default = "2h";
+      example = "1h";
+      description = "How often to update the upki cache.";
+    };
+
+    settings = lib.mkOption {
+      inherit (format) type;
+      default = { };
+      description = "Settings written to the upki config file.";
+      example = lib.literalExpression ''
+        {
+          cache-dir = "/var/cache/upki";
+          revocation.fetch-url = "https://upki.rustls.dev/";
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.upki.settings = {
+      cache-dir = lib.mkDefault "/var/cache/upki";
+      revocation.fetch-url = lib.mkDefault "https://upki.rustls.dev/";
+    };
+
+    users.users.upki = {
+      isSystemUser = true;
+      group = "upki";
+    };
+    users.groups.upki = { };
+
+    systemd.services.upki-fetch = {
+      description = "Update the upki cache";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${lib.getExe cfg.package} --config-file ${configFile} fetch";
+        User = "upki";
+        Group = "upki";
+        CacheDirectory = "upki";
+        CacheDirectoryMode = "0755";
+        UMask = "0022";
+
+        # Hardening
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
+      };
+    };
+
+    systemd.timers.upki-fetch = {
+      description = "Update the upki cache every ${cfg.interval}";
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnActiveSec = "0";
+        OnUnitActiveSec = cfg.interval;
+      };
+    };
+  };
+}
