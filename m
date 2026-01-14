From: "AkechiShiro" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh-tpm-agent: init
Date: Wed, 14 Jan 2026 02:03:19 +0000
Message-ID: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
In-Reply-To: <479909@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909/commits/09b7e96bfe18d287cd34cb8658dc8ef191682b65
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mirza Arnaut <mirza.arnaut45@gmail.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/security/ssh-tpm-agent.nix       | 164 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/ssh-tpm-agent.nix                 |  38 ++++
 4 files changed, 204 insertions(+)
 create mode 100644 nixos/modules/services/security/ssh-tpm-agent.nix
 create mode 100644 nixos/tests/ssh-tpm-agent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7a7d54a9c6dd..4117503023ae 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1567,6 +1567,7 @@
   ./services/security/spire/agent.nix
   ./services/security/spire/server.nix
   ./services/security/ssh-agent-switcher.nix
+  ./services/security/ssh-tpm-agent.nix
   ./services/security/sshguard.nix
   ./services/security/sslmate-agent.nix
   ./services/security/step-ca.nix
diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
new file mode 100644
index 000000000000..b1ea7cd9c985
--- /dev/null
+++ b/nixos/modules/services/security/ssh-tpm-agent.nix
@@ -0,0 +1,164 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ arunoruto ];
+
+  options.services.ssh-tpm-agent = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Start the SSH TPM agent on login.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "ssh-tpm-agent" { };
+
+    hostSocket = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/tmp/ssh-tpm-agent.sock";
+      description = ''
+        Location of the ssh-tpm-agent socket.
+      '';
+    };
+
+    userProxyPath = lib.mkOption {
+      type = lib.types.str;
+      default = if config.services.gnome.gnome-keyring.enable then "keyring/ssh" else "";
+      description = "Path relative to the runtime root (`$XDG_RUNTIME_DIR`) to be proxied to";
+    };
+  };
+
+  config =
+    let
+      cfg = config.services.ssh-tpm-agent;
+      proxy-set = lib.stringLength cfg.userProxyPath > 0;
+    in
+    lib.mkIf cfg.enable {
+      security.tpm2 = {
+        enable = true;
+        pkcs11.enable = true;
+      };
+
+      environment = {
+        systemPackages = [ cfg.package ];
+        # Set variable for POSIX complient shells
+        extraInit = lib.optionalString proxy-set ''
+          export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-tpm-agent.sock"
+        '';
+      };
+
+      systemd = {
+        packages = [ cfg.package ];
+
+        # System services
+        services = {
+          ssh-tpm-genkeys = {
+            description = "SSH TPM Key Generation";
+            unitConfig = {
+              Description = "ssh-tpm-agent service";
+              ConditionPathExists = [
+                "|!/etc/ssh/ssh_tpm_host_ecdsa_key.tpm"
+                "|!/etc/ssh/ssh_tpm_host_ecdsa_key.pub"
+                "|!/etc/ssh/ssh_tpm_host_rsa_key.tpm"
+                "|!/etc/ssh/ssh_tpm_host_rsa_key.pub"
+              ];
+            };
+            serviceConfig = {
+              Type = "oneshot";
+              ExecStart = "${cfg.package}/bin/ssh-tpm-keygen -A";
+              RemainAfterExit = "yes";
+            };
+          };
+
+          ssh-tpm-agent = {
+            unitConfig = {
+              ConditionEnvironment = "!SSH_AGENT_PID";
+              Description = "ssh-tpm-agent service";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+              Wants = "ssh-tpm-genkeys.service";
+              After = [
+                "ssh-tpm-genkeys.service"
+                "network.target"
+                "sshd.target"
+              ];
+              Requires = "ssh-tpm-agent.socket";
+            };
+
+            serviceConfig = {
+              ExecStart = "${cfg.package}/bin/ssh-tpm-agent -d -l ${cfg.hostSocket} --key-dir /etc/ssh";
+              PassEnvironment = "SSH_AGENT_PID";
+              KillMode = "process";
+              Restart = "always";
+            };
+
+            wantedBy = [ "multi-user.target" ];
+          };
+        };
+        sockets = {
+          ssh-tpm-agent = {
+            unitConfig = {
+              Description = "SSH TPM agent socket";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+            };
+
+            socketConfig = {
+              ListenStream = cfg.hostSocket;
+              SocketMode = "0600";
+              Service = "ssh-tpm-agent.service";
+            };
+
+            wantedBy = [ "sockets.target" ];
+          };
+        };
+
+        # User services
+        user = {
+          services.ssh-tpm-agent = {
+            unitConfig = {
+              ConditionEnvironment = "!SSH_AGENT_PID";
+              Description = "ssh-tpm-agent service";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+              Requires = "ssh-tpm-agent.socket";
+            };
+
+            serviceConfig = {
+              Environment = "SSH_AUTH_SOCK=%t/ssh-tpm-agent.sock";
+              ExecStart =
+                "${cfg.package}/bin/ssh-tpm-agent -d" + lib.optionalString proxy-set " -A %t/${cfg.userProxyPath}";
+              PassEnvironment = "SSH_AGENT_PID";
+              SuccessExitStatus = "2";
+              Type = "simple";
+            };
+
+            wantedBy = [ "default.target" ];
+          };
+
+          sockets.ssh-tpm-agent = {
+            unitConfig = {
+              Description = "SSH TPM agent socket";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+            };
+
+            socketConfig = {
+              ListenStream = "%t/ssh-tpm-agent.sock";
+              SocketMode = "0600";
+              Service = "ssh-tpm-agent.service";
+            };
+
+            wantedBy = [ "sockets.target" ];
+          };
+        };
+      };
+
+      services.openssh.extraConfig = ''
+        HostKeyAgent ${cfg.hostSocket}
+        HostKey /etc/ssh/ssh_tpm_host_ecdsa_key.pub
+        HostKey /etc/ssh/ssh_tpm_host_rsa_key.pub
+      '';
+    };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f9a730ac833c..3952d4856598 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1600,6 +1600,7 @@ in
   squid = runTest ./squid.nix;
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
   ssh-audit = runTest ./ssh-audit.nix;
+  ssh-tpm-agent = runTest ./ssh-tpm-agent;
   sshwifty = runTest ./web-apps/sshwifty/default.nix;
   sslh = handleTest ./sslh.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
diff --git a/nixos/tests/ssh-tpm-agent.nix b/nixos/tests/ssh-tpm-agent.nix
new file mode 100644
index 000000000000..a527893dd090
--- /dev/null
+++ b/nixos/tests/ssh-tpm-agent.nix
@@ -0,0 +1,38 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  {
+    name = "ssh-tpm-agent-virtual-machine";
+
+    meta = {
+      maintainers = [
+        lib.maintainers.akechishiro
+        lib.maintainers.arunoruto
+      ];
+    };
+
+    nodes.machine =
+      { ... }:
+      {
+        virtualisation = {
+          # Provide a TPM to test vTPM
+          tpm.enable = true;
+        };
+        services.ssh-tpm-agent.enable = true;
+      };
+
+    testScript = ''
+      # Wait for the ssh tpm agent service has started
+      machine.wait_for_unit("ssh-tpm-agent.service")
+
+      # Test socket existence
+      machine.succeed("ls /var/tmp/ssh-tpm-agent.sock")
+
+      # Test if the keys are created by the ssh-tpm-genkeys service
+      machine.succeed("ls /etc/ssh/ssh_tpm_host_ecdsa_key.tpm")
+      machine.succeed("ls /etc/ssh/ssh_tpm_host_ecdsa_key.pub")
+
+      machine.succeed("ls /etc/ssh/ssh_tpm_host_rsa_key.tpm")
+      machine.succeed("ls /etc/ssh/ssh_tpm_host_rsa_key.pub")
+    '';
+  }
+)
