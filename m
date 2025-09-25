From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] zellij: test service remotely
Date: Thu, 25 Sep 2025 18:33:59 +0000
Message-ID: <446117.patch.43cdc4540c93@nixpkgs.nixlore.dev>
In-Reply-To: <446117@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117/commits/43cdc4540c93fc5ad3a0b0aa487b7caae1186def
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with local hardcoded self-signed certificate
---
 nixos/modules/services/misc/zellij.nix |  7 ++++
 nixos/tests/zellij/default.nix         | 46 ++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/nixos/modules/services/misc/zellij.nix b/nixos/modules/services/misc/zellij.nix
index a999197c3aa1..5197e5c1ccbe 100644
--- a/nixos/modules/services/misc/zellij.nix
+++ b/nixos/modules/services/misc/zellij.nix
@@ -82,6 +82,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.web.ip != "127.0.0.1" -> (cfg.web.certificate != null && cfg.web.key != null);
+        message = "Cannot bind to non-loopback IP: 0.0.0.0 without an SSL certificate, please set `services.zellij.web.certificate` and `services.zellij.web.key`. See https://github.com/zellij-org/zellij/issues/4347#issuecomment-3160010870";
+      }
+    ];
+
     programs.bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
       eval "$(${lib.getExe cfg.package} setup --generate-auto-start bash)"
     '';
diff --git a/nixos/tests/zellij/default.nix b/nixos/tests/zellij/default.nix
index 899c837e7e49..005bffa3f302 100644
--- a/nixos/tests/zellij/default.nix
+++ b/nixos/tests/zellij/default.nix
@@ -5,6 +5,8 @@
 
 let
   port = 8085;
+  remote_hostname = "acme.test";
+  remote_ip = "192.168.1.100";
 in
 {
   name = "zellij";
@@ -25,6 +27,44 @@ in
       };
 
       environment.etc."zellij/config.kdl".text = ""; # without this, the server seems to not start in the test, but it seems to work in real world
+
+      security.pki.certificateFiles = [
+        ../common/acme/server/ca.cert.pem
+      ];
+      networking.extraHosts = ''
+        ${remote_ip} ${remote_hostname}
+      '';
+    };
+
+    remote = {
+      imports = [
+        ../common/user-account.nix
+      ];
+
+      services.zellij = {
+        enable = true;
+        user = "alice";
+        web = {
+          enable = true;
+          port = port;
+          openFirewall = true;
+          ip = "0.0.0.0";
+          certificate = ../common/acme/server/acme.test.cert.pem;
+          key = ../common/acme/server/acme.test.key.pem;
+        };
+      };
+
+      environment.etc."zellij/config.kdl".text = ""; # without this, the server seems to not start in the test, but it seems to work in real world
+
+      networking = {
+        useDHCP = false;
+        interfaces.eth1.ipv4.addresses = [
+          {
+            address = remote_ip;
+            prefixLength = 24;
+          }
+        ];
+      };
     };
   };
 
@@ -36,9 +76,11 @@ in
       start_all()
 
       local.succeed(f"loginctl enable-linger {user_name}")
+      remote.succeed(f"loginctl enable-linger {user_name}")
 
       with subtest("Wait all VMs to be ready"):
           local.wait_for_unit("default.target")
+          remote.wait_for_unit("default.target")
 
       with subtest("Package is installed"):
           local.succeed(f"su - {user_name} --command 'command -v zellij'")
@@ -46,5 +88,9 @@ in
       with subtest("Server works localy"):
           local.wait_for_unit("zellij-web.service", user_name)
           local.succeed("curl --silent --show-error http://localhost:${toString port}/")
+
+      with subtest("Server works remotely"):
+          remote.wait_for_unit("zellij-web.service", user_name)
+          local.succeed("curl --silent --show-error https://${remote_hostname}:${toString port}/")
     '';
 }
