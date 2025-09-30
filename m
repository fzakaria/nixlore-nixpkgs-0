From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] WIP: add hydra VM
Date: Tue, 30 Sep 2025 16:25:13 +0000
Message-ID: <447520.patch.2d001642702a@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/2d001642702a560509504bf60901d8c170d559c8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 hydra/flake.lock | 25 ++++++++++++++++++++++++
 hydra/flake.nix  | 49 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 hydra/flake.lock
 create mode 100644 hydra/flake.nix

diff --git a/hydra/flake.lock b/hydra/flake.lock
new file mode 100644
index 000000000000..b1c86ff77884
--- /dev/null
+++ b/hydra/flake.lock
@@ -0,0 +1,25 @@
+{
+  "nodes": {
+    "nixpkgs": {
+      "locked": {
+        "lastModified": 1764587062,
+        "narHash": "sha256-hdFa0TAVQAQLDF31cEW3enWmBP+b592OvHs6WVe3D8k=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "c1cb7d097cb250f6e1904aacd5f2ba5ffd8a49ce",
+        "type": "github"
+      },
+      "original": {
+        "id": "nixpkgs",
+        "type": "indirect"
+      }
+    },
+    "root": {
+      "inputs": {
+        "nixpkgs": "nixpkgs"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/hydra/flake.nix b/hydra/flake.nix
new file mode 100644
index 000000000000..1327ee59199c
--- /dev/null
+++ b/hydra/flake.nix
@@ -0,0 +1,49 @@
+{
+  outputs =
+    { nixpkgs, ... }:
+    {
+      nixosConfigurations.container = nixpkgs.lib.nixosSystem {
+        system = "x86_64-linux";
+        modules = [
+          {
+            boot.isNspawnContainer = true;
+
+            services.hydra = {
+              enable = true;
+              hydraURL = "http://localhost:3000";
+              notificationSender = "hydra@localhost";
+              useSubstitutes = true;
+            };
+
+            networking.firewall.allowedTCPPorts = [ 3000 ];
+            networking.useHostResolvConf = nixpkgs.lib.mkForce false;
+            networking.nameservers = [ "8.8.8.8" ];
+
+            programs.ssh.extraConfig = nixpkgs.lib.mkAfter ''
+              Host cygwin-vm
+                User Quickemu
+                HostName 10.233.1.1
+                Port = 22220
+            '';
+
+            services.openssh = {
+              knownHosts = {
+                cygwin-vm = {
+                  hostNames = [ "[10.233.1.1]:22220" ];
+                  publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHJGc5UkkNeYGjBLpgvdZZ8GeW8QtZsvC9IuTMNzLJ/N";
+                };
+              };
+            };
+
+            nix.distributedBuilds = true;
+            nix.buildMachines = [
+              {
+                hostName = "cygwin-vm";
+                system = "x86_64-cygwin";
+              }
+            ];
+          }
+        ];
+      };
+    };
+}
