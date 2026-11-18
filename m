From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sema: init at 2.0.0
Date: Wed, 18 Nov 2026 22:26:24 +0000
Message-ID: <590123.patch.ce7b85085ece@nixpkgs.nixlore.dev>
In-Reply-To: <590123@nixpkgs.nixlore.dev>
References: <590123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590123/commits/ce7b85085ece8a2f05ecb493b44e6002e2a5091a
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity CLI (Gemini 4 Hydrogen)
---
 nixos/modules/module-list.nix   |   1 +
 nixos/modules/programs/sema.nix | 123 ++++++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix       |   1 +
 nixos/tests/sema.nix            |  19 +++++
 4 files changed, 144 insertions(+)
 create mode 100644 nixos/modules/programs/sema.nix
 create mode 100644 nixos/tests/sema.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59ac903bd1d2..92deb2ef3a94 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -331,6 +331,7 @@
   ./programs/screen.nix
   ./programs/seahorse.nix
   ./programs/sedutil.nix
+  ./programs/sema.nix
   ./programs/shadow.nix
   ./programs/sharing.nix
   ./programs/singularity.nix
diff --git a/nixos/modules/programs/sema.nix b/nixos/modules/programs/sema.nix
new file mode 100644
index 000000000000..adb64945ac25
--- /dev/null
+++ b/nixos/modules/programs/sema.nix
@@ -0,0 +1,123 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.sema;
+  nbCfg = config.services.sema-notebook;
+in
+{
+  options = {
+    programs.sema = {
+      enable = lib.mkEnableOption "sema, a Lisp dialect with first-class LLM primitives";
+
+      package = lib.mkPackageOption pkgs "sema" { };
+    };
+
+    services.sema-notebook = {
+      enable = lib.mkEnableOption "Sema notebook server";
+
+      package = lib.mkPackageOption pkgs "sema" { };
+
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = ''
+          Host address to bind the notebook server to.
+          Defaults to loopback (127.0.0.1) for security, as the notebook server has no built-in auth layer.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8888;
+        description = "Port to listen on.";
+      };
+
+      notebookFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = "Path to the .sema-nb file to serve (created if absent).";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "sema-notebook";
+        description = "User account under which the notebook service runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "sema-notebook";
+        description = "Group account under which the notebook service runs.";
+      };
+
+      stateDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/sema-notebook";
+        description = "Directory for notebook runtime state.";
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to open the notebook server port in the firewall.";
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      environment.systemPackages = [ cfg.package ];
+    })
+
+    (lib.mkIf nbCfg.enable {
+      users.users.${nbCfg.user} = {
+        isSystemUser = true;
+        group = nbCfg.group;
+        home = nbCfg.stateDir;
+        createHome = true;
+        description = "Sema notebook daemon user";
+      };
+
+      users.groups.${nbCfg.group} = { };
+
+      networking.firewall = lib.mkIf nbCfg.openFirewall {
+        allowedTCPPorts = [ nbCfg.port ];
+      };
+
+      systemd.services.sema-notebook = {
+        description = "Sema Notebook Server";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          Type = "simple";
+          User = nbCfg.user;
+          Group = nbCfg.group;
+          StateDirectory = "sema-notebook";
+          WorkingDirectory = nbCfg.stateDir;
+          ExecStart = lib.escapeShellArgs (
+            [
+              (lib.getExe nbCfg.package)
+              "notebook"
+              "serve"
+              "--host"
+              nbCfg.host
+              "--port"
+              (toString nbCfg.port)
+            ]
+            ++ lib.optional (nbCfg.notebookFile != null) (toString nbCfg.notebookFile)
+          );
+          Restart = "on-failure";
+          RestartSec = "5s";
+        };
+      };
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [ crimeminister ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f40c4dca0bd7..cde97f7b7875 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1685,6 +1685,7 @@ in
   seatd = runTest ./seatd.nix;
   seerr = runTest ./seerr.nix;
   selfoss = runTest ./selfoss.nix;
+  sema = runTest ./sema.nix;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
   servo = runTest ./servo.nix;
diff --git a/nixos/tests/sema.nix b/nixos/tests/sema.nix
new file mode 100644
index 000000000000..134a5cbac7d9
--- /dev/null
+++ b/nixos/tests/sema.nix
@@ -0,0 +1,19 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "sema";
+  meta.maintainers = with lib.maintainers; [ crimeminister ];
+
+  nodes.machine = {
+    programs.sema.enable = true;
+    services.sema-notebook.enable = true;
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("sema --version | grep -q '${pkgs.sema.version}'")
+    machine.wait_for_unit("sema-notebook.service")
+    machine.wait_for_open_port(8888)
+  '';
+}
