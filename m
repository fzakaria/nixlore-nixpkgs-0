From: "Thomas97460" <t.collet974@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/quota-tracker: init module
Date: Thu, 14 May 2026 16:29:19 +0000
Message-ID: <520142.patch.fa5f756f18d0@nixpkgs.nixlore.dev>
In-Reply-To: <520142@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142/commits/fa5f756f18d036222652954e55de53723e30cf5e
X-GitHub-Login: Thomas97460
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module and VM test for the quota-tracker service.
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/quota-tracker.nix | 73 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/quota-tracker.nix                 | 36 +++++++++
 4 files changed, 111 insertions(+)
 create mode 100644 nixos/modules/services/misc/quota-tracker.nix
 create mode 100644 nixos/tests/quota-tracker.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b9bf52b0068a..143cf0799ea4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -941,6 +941,7 @@
   ./services/misc/portunus.nix
   ./services/misc/pufferpanel.nix
   ./services/misc/pykms.nix
+  ./services/misc/quota-tracker.nix
   ./services/misc/radicle.nix
   ./services/misc/realmd.nix
   ./services/misc/rebuilderd.nix
diff --git a/nixos/modules/services/misc/quota-tracker.nix b/nixos/modules/services/misc/quota-tracker.nix
new file mode 100644
index 000000000000..491c70634ae2
--- /dev/null
+++ b/nixos/modules/services/misc/quota-tracker.nix
@@ -0,0 +1,73 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.quota-tracker;
+in
+{
+  options.services.quota-tracker = {
+    enable = lib.mkEnableOption "quota-tracker daemon";
+
+    package = lib.mkPackageOption pkgs "quota-tracker" { };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Host to bind the quota-tracker daemon to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8787;
+      description = "Port to bind the quota-tracker daemon to.";
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--log-level"
+        "DEBUG"
+      ];
+      description = "Extra arguments to pass to the quota-tracker daemon.";
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        QUOTA_TRACKER_LOG_LEVEL = "DEBUG";
+      };
+      description = "Environment variables for the quota-tracker service.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.user.services.quota-tracker = {
+      description = "Quota Tracker Daemon";
+      wantedBy = [ "default.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs (
+          [
+            (lib.getExe cfg.package)
+            "daemon"
+            "--host"
+            cfg.host
+            "--port"
+            (toString cfg.port)
+          ]
+          ++ cfg.extraArgs
+        );
+        Restart = "on-failure";
+      };
+
+      inherit (cfg) environment;
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f480a1dd532..faf48e536463 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1410,6 +1410,7 @@ in
   qui = runTest ./qui.nix;
   quicktun = runTest ./quicktun.nix;
   quickwit = runTest ./quickwit.nix;
+  quota-tracker = runTest ./quota-tracker.nix;
   rabbitmq = runTest ./rabbitmq.nix;
   radarr = runTest ./radarr.nix;
   radicale = runTest ./radicale.nix;
diff --git a/nixos/tests/quota-tracker.nix b/nixos/tests/quota-tracker.nix
new file mode 100644
index 000000000000..5b9b400b54cd
--- /dev/null
+++ b/nixos/tests/quota-tracker.nix
@@ -0,0 +1,36 @@
+{ pkgs, ... }:
+
+{
+  name = "quota-tracker";
+  meta = {
+    maintainers = [ pkgs.lib.maintainers.Thomas97460 ];
+  };
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
+    services.quota-tracker = {
+      enable = true;
+      host = "127.0.0.1";
+      port = 9898;
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    # The service is a user service, so we need to start the user manager
+    machine.execute("loginctl enable-linger alice")
+    machine.systemctl("start user@1000")
+
+    # Wait for the user service to start
+    machine.wait_for_unit("quota-tracker.service", "alice")
+
+    # Check if the binary is available and works
+    machine.succeed("sudo -u alice ${pkgs.quota-tracker}/bin/quota-tracker --help")
+
+    # Check if the daemon is listening on its configured port 9898
+    machine.wait_for_open_port(9898)
+    machine.succeed("curl -f http://127.0.0.1:9898/api/version")
+  '';
+}
