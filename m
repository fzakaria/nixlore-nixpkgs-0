From: "Benjamin" <gabonnie1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] robloxapid: init at 0.0.16
Date: Sun, 16 Nov 2025 07:09:13 +0000
Message-ID: <462157.patch.0dc08c36151e@nixpkgs.nixlore.dev>
In-Reply-To: <462157@nixpkgs.nixlore.dev>
References: <462157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462157/commits/0dc08c36151e5390f113da0881222210567e5a38
X-GitHub-Login: t7ru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/misc/robloxapid.nix | 63 ++++++++++++++++++++++
 nixos/tests/robloxapid.nix                 | 46 ++++++++++++++++
 pkgs/by-name/ro/robloxapid/package.nix     | 32 +++++++++++
 4 files changed, 142 insertions(+)
 create mode 100644 nixos/modules/services/misc/robloxapid.nix
 create mode 100644 nixos/tests/robloxapid.nix
 create mode 100644 pkgs/by-name/ro/robloxapid/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de5978a41e78..9e142af7d852 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -925,6 +925,7 @@
   ./services/misc/ringboard.nix
   ./services/misc/rkvm.nix
   ./services/misc/rmfakecloud.nix
+  ./services/misc/robloxapid.nix
   ./services/misc/rshim.nix
   ./services/misc/rsync.nix
   ./services/misc/safeeyes.nix
diff --git a/nixos/modules/services/misc/robloxapid.nix b/nixos/modules/services/misc/robloxapid.nix
new file mode 100644
index 000000000000..e62f50b0f338
--- /dev/null
+++ b/nixos/modules/services/misc/robloxapid.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.robloxapid;
+in
+{
+  options.services.robloxapid = {
+    enable = lib.mkEnableOption "RobloxAPID daemon";
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.robloxapid;
+      description = "RobloxAPID package to run.";
+    };
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      default = "/etc/robloxapid/config.json";
+      description = lib.mdDoc ''
+        Path to the `config.json` file for RobloxAPID.
+
+        Since this configuration contains secrets (passwords, API keys), it is
+        HIGHLY RECOMMENDED to manage this file using a secrets tool like
+        <literal>sops-nix</literal> or <literal>agenix</literal>. The file must be
+        readable by the user the service runs as.
+
+        Example using <literal>sops-nix</literal>:
+        ```nix
+        {
+          sops.secrets."robloxapid_config" = {
+            sopsFile = ./secrets.yaml;
+            owner = config.systemd.services.robloxapid.serviceConfig.User;
+          };
+
+          services.robloxapid = {
+            enable = true;
+            configFile = config.sops.secrets.robloxapid_config.path;
+          };
+        }
+        ```
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.robloxapid = {
+      description = "RobloxAPID sync daemon";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = "${cfg.package}/bin/robloxapid";
+        StateDirectory = "robloxapid";
+        WorkingDirectory = "%S";
+        Environment = "ROAPID_CONFIG=${cfg.configFile}";
+        Restart = "on-failure";
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
\ No newline at end of file
diff --git a/nixos/tests/robloxapid.nix b/nixos/tests/robloxapid.nix
new file mode 100644
index 000000000000..4dd3a068eab9
--- /dev/null
+++ b/nixos/tests/robloxapid.nix
@@ -0,0 +1,46 @@
+{ pkgs, ... }:
+
+pkgs.lib.nixosTest {
+  name = "robloxapid";
+
+  nodes = {
+    machine = { pkgs, ... }: {
+      imports = [ ../modules/services/misc/robloxapid.nix ];
+
+      services.robloxapid.enable = true;
+
+      services.robloxapid.configFile = pkgs.writeText "robloxapid-config.json" ''
+{
+  "server": {
+    "categoryCheckInterval": "1m",
+    "dataRefreshInterval": "30m"
+  },
+  "wiki": {
+    "apiUrl": "https://example.org/api.php",
+    "username": "bot",
+    "password": "secret",
+    "namespace": "Module"
+  },
+  "dynamicEndpoints": {
+    "categoryPrefix": "robloxapid-queue",
+    "apiMap": {
+      "badges": "https://badges.roblox.com/v1/badges/%s"
+    },
+    "refreshIntervals": {
+      "badges": "30m",
+      "about": "1h"
+    }
+  },
+  "openCloud": { "apiKey": "dummy" },
+  "roblox": { "cookie": "dummy" }
+}
+'';
+    };
+  };
+
+  testScript = ''
+start_all();
+machine.wait_for_unit("robloxapid.service");
+machine.succeed("systemctl status robloxapid.service");
+'';
+}
\ No newline at end of file
diff --git a/pkgs/by-name/ro/robloxapid/package.nix b/pkgs/by-name/ro/robloxapid/package.nix
new file mode 100644
index 000000000000..61e707426dc0
--- /dev/null
+++ b/pkgs/by-name/ro/robloxapid/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "robloxapid";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "paradoxum-wikis";
+    repo = "RobloxAPID";
+    rev = "9e6d9e9bbd618cca7edb4ca55a9a71a6c7a8ceb2";
+    sha256 = "00b9fpib48w1kpqnmrr0vr6ssdwr74nwb77c8gxy8sj18gbhf6g7";
+  };
+
+  vendorHash = "sha256-FTppGvJ8pY0jB9RK7KVX9SvT1W3cbvA/Efv3Fo0AK2w=";
+  doCheck = false;
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "A daemon that bridges the Roblox API to Fandom wikis. (MediaWiki)";
+    homepage = "https://github.com/paradoxum-wikis/RobloxAPID";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ t7ru ];
+    platforms = lib.platforms.linux;
+  };
+}
\ No newline at end of file
