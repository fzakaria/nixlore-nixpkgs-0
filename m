From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/webhook: use socket activation
Date: Thu, 12 Nov 2026 19:57:07 +0000
Message-ID: <587339.patch.f45177196e86@nixpkgs.nixlore.dev>
In-Reply-To: <587339@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339/commits/f45177196e86d5ddafff819444f4a1cacdaffbaa
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos test changes:
- extend the nixos test to test webhook running on a unix socket
- remove unnecessary print statements
- remove unnecessary functions declaration
---
 nixos/modules/services/networking/webhook.nix |  50 +++++--
 nixos/tests/webhook.nix                       | 124 +++++++++++-------
 2 files changed, 118 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index 958142de2fc1..82aedf1fbffa 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -78,12 +78,18 @@ in
           The IP webhook should serve hooks on.
 
           The default means it can be reached on any interface if `openFirewall = true`.
+
+          Overwritten by the `listenStream` option.
         '';
       };
       port = mkOption {
         type = types.port;
         default = 9000;
-        description = "The port webhook should be reachable from.";
+        description = ''
+          The port webhook should be reachable from.
+
+          Overwritten by the `listenStream` option.
+        '';
       };
       openFirewall = mkOption {
         type = types.bool;
@@ -91,6 +97,22 @@ in
         description = ''
           Open the configured port in the firewall for external ingress traffic.
           Preferably the Webhook server is instead put behind a reverse proxy.
+
+          Incompatible with the `listenStream` option.
+        '';
+      };
+      listenStream = mkOption {
+        type = types.str;
+        default = "${cfg.ip}:${toString cfg.port}";
+        defaultText = "\${config.services.webhook.ip}:\${config.services.webhook.port}";
+        example = "/run/webhook/socket";
+        description = ''
+          Specifies an address for the socket listen on.
+          Directly used as `systemd.sockets.webhook.socketConfig.listenStream`.
+          See the systemd.socket(5) manpage for detailed information about the syntax.
+
+          Overrides the `ip` and `port` options.
+          Incompatible with the `openFirewall` option.
         '';
       };
       enableTemplates = mkOption {
@@ -191,6 +213,10 @@ in
           assertion = overlappingHooks == { };
           message = "`services.webhook.hooks` and `services.webhook.hooksTemplated` have overlapping attribute(s): ${concatStringsSep ", " (builtins.attrNames overlappingHooks)}";
         }
+        {
+          assertion = cfg.openFirewall -> cfg.listenStream == "${cfg.ip}:${toString cfg.port}";
+          message = "`services.webhook.openFirewall` is set to `true` but `services.webhook.listenStream` is not its default value.";
+        }
       ];
 
     users.users = mkIf (cfg.user == defaultUser) {
@@ -207,22 +233,30 @@ in
 
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
-    systemd.services.webhook = {
-      description = "Webhook service";
-      after = [ "network.target" ];
+    systemd.sockets.webhook = {
+      description = "Webhook server socket";
+      socketConfig = {
+        ListenStream = [ cfg.listenStream ];
+        # recommended for ip specific binding (the default)
+        FreeBind = true;
+        # in case unix sockets are used
+        SocketUser = cfg.user;
+        SocketGroup = cfg.group;
+      };
       wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services.webhook = {
+      description = "Webhook server";
       environment = config.networking.proxy.envVars // cfg.environment;
       serviceConfig = {
         Restart = "on-failure";
         User = cfg.user;
         Group = cfg.group;
+        RuntimeDirectory = "webhook";
         ExecStart =
           let
             args = [
-              "-ip"
-              cfg.ip
-              "-port"
-              (toString cfg.port)
               "-urlprefix"
               cfg.urlPrefix
             ]
diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
index 7f11288af808..1c8b69f7cce9 100644
--- a/nixos/tests/webhook.nix
+++ b/nixos/tests/webhook.nix
@@ -1,43 +1,70 @@
-{ pkgs, ... }:
 let
   forwardedPort = 19000;
   internalPort = 9000;
+  forwardedPort2 = 19001;
+  internalPort2 = 9001;
 in
 {
   name = "webhook";
 
-  nodes = {
-    webhookMachine =
-      { pkgs, ... }:
+  # test binding to inet socket
+  nodes.webhookMachine1 = {
+    virtualisation.forwardPorts = [
       {
-        virtualisation.forwardPorts = [
+        host.port = forwardedPort;
+        guest.port = internalPort;
+      }
+    ];
+
+    services.webhook = {
+      enable = true;
+      port = internalPort;
+      openFirewall = true;
+      hooks = {
+        echo = {
+          execute-command = "echo";
+          response-message = "Webhook is reachable!";
+        };
+      };
+      hooksTemplated = {
+        echoTemplate = ''
           {
-            host.port = forwardedPort;
-            guest.port = internalPort;
+            "id": "echo-template",
+            "execute-command": "echo",
+            "response-message": "{{ getenv "WEBHOOK_MESSAGE" }}"
           }
-        ];
-        services.webhook = {
-          enable = true;
-          port = internalPort;
-          openFirewall = true;
-          hooks = {
-            echo = {
-              execute-command = "echo";
-              response-message = "Webhook is reachable!";
-            };
-          };
-          hooksTemplated = {
-            echoTemplate = ''
-              {
-                "id": "echo-template",
-                "execute-command": "echo",
-                "response-message": "{{ getenv "WEBHOOK_MESSAGE" }}"
-              }
-            '';
-          };
-          environment.WEBHOOK_MESSAGE = "Templates are working!";
-        };
+        '';
+      };
+      environment.WEBHOOK_MESSAGE = "Templates are working!";
+    };
+  };
+
+  # test unix sockets behind caddy
+  nodes.webhookMachine2 = {
+    virtualisation.forwardPorts = [
+      {
+        host.port = forwardedPort2;
+        guest.port = internalPort2;
+      }
+    ];
+
+    services.webhook = {
+      enable = true;
+      listenStream = "/run/webhook/socket";
+      hooks.echo = {
+        execute-command = "echo";
+        response-message = "Webhook is reachable!";
       };
+    };
+
+    services.caddy = {
+      enable = true;
+      virtualHosts.":${toString internalPort2}".extraConfig = ''
+        reverse_proxy unix/run/webhook/socket
+      '';
+    };
+
+    networking.firewall.allowedTCPPorts = [ internalPort2 ];
   };
 
   extraPythonPackages = p: [
@@ -45,27 +72,28 @@ in
     p.types-requests
   ];
 
-  testScript =
-    { nodes, ... }:
-    ''
-      import requests
-      webhookMachine.wait_for_unit("webhook")
-      webhookMachine.wait_for_open_port(${toString internalPort})
+  testScript = ''
+    import requests
+    webhookMachine1.start()
+    webhookMachine2.start()
+
+    webhookMachine1.wait_for_open_port(${toString internalPort})
 
-      with subtest("Check that webhooks can be called externally"):
-        response = requests.get("http://localhost:${toString forwardedPort}/hooks/echo")
-        print(f"Response code: {response.status_code}")
-        print("Response: %r" % response.content)
+    with subtest("Check that webhooks can be called externally"):
+      response = requests.get("http://localhost:${toString forwardedPort}/hooks/echo")
+      assert response.status_code == 200
+      assert response.content == b"Webhook is reachable!"
 
-        assert response.status_code == 200
-        assert response.content == b"Webhook is reachable!"
+    with subtest("Check that templated webhooks can be called externally"):
+      response = requests.get("http://localhost:${toString forwardedPort}/hooks/echo-template")
+      assert response.status_code == 200
+      assert response.content == b"Templates are working!"
 
-      with subtest("Check that templated webhooks can be called externally"):
-        response = requests.get("http://localhost:${toString forwardedPort}/hooks/echo-template")
-        print(f"Response code: {response.status_code}")
-        print("Response: %r" % response.content)
+    webhookMachine2.wait_for_open_port(${toString internalPort2})
 
-        assert response.status_code == 200
-        assert response.content == b"Templates are working!"
-    '';
+    with subtest("Check that webhooks can be called externally through a reverse proxy via unix sockets"):
+      response = requests.get("http://localhost:${toString forwardedPort2}/hooks/echo")
+      assert response.status_code == 200
+      assert response.content == b"Webhook is reachable!"
+  '';
 }
