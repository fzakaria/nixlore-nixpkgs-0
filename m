From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/webhook: add hardening option
Date: Thu, 12 Nov 2026 19:57:09 +0000
Message-ID: <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
In-Reply-To: <587339@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339/commits/acace54ee944565789a1be6b212481a3bcaeba94
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/webhook.nix | 71 +++++++++++++++++++
 nixos/tests/webhook.nix                       |  2 +
 2 files changed, 73 insertions(+)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index 1dd9b45987ed..1db43dc230cf 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -71,6 +71,47 @@ in
           If set, you must create this group yourself!
         '';
       };
+      hardening.enable = mkEnableOption ''
+        systemd hardening for the webhook systemd unit. Enabling this will
+        probably break some workflows.
+        The author of this option, quantenzitrone, recommends to have the
+        webhook touch a file in /run/webhook and then listen for changes on
+        that file with a systemd.path(5) unit that triggers a systemd.service(5)
+        of Type=oneshot. Like this:
+
+        ```nix
+          {
+            services.webhook = {
+              enable = true;
+              hardening.enable = true;
+
+              hooks.myhook = {
+                execute-command = pkgs.writeShellScript "trigger-myhook" "touch /run/webhook/myhook.trigger";
+                response = "successfully triggered myhook";
+              };
+            };
+
+            systemd.paths.myhook = {
+              description = "start myhook when /run/webhook/myhook.trigger changes";
+              pathConfig.PathModified = "/run/webhook/myhook.trigger";
+              wantedBy = [ "multi-user.target" ];
+            };
+
+            systemd.services.myhook = {
+              serviceConfig = {
+                Type = "oneshot";
+                # ...
+              };
+
+              script = '${""}'
+                # ...
+              '${""}';
+            };
+          }
+        ```
+
+        You can then harden each oneshot unit for each webhook separately for its specific needs.
+      '';
       ip = mkOption {
         type = types.str;
         default = "127.0.0.1";
@@ -269,6 +310,36 @@ in
           ''
             ${cfg.package}/bin/webhook ${escapeShellArgs args}
           '';
+      }
+      // optionalAttrs cfg.hardening.enable {
+        ProtectSystem = "strict";
+        CapabilityBoundingSet = "";
+        RestrictAddressFamilies = "none";
+        RestrictNamespaces = true;
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources @privileged"
+        ];
+        ProtectHostname = true;
+        PrivateDevices = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        PrivateUsers = true;
+        PrivateNetwork = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        ProtectKernelTunables = true;
+        ProtectHome = true;
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        SystemCallArchitectures = "native";
       };
     };
   };
diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
index 3baac63d9b0a..7d6d7e2de26c 100644
--- a/nixos/tests/webhook.nix
+++ b/nixos/tests/webhook.nix
@@ -21,6 +21,7 @@ in
       ip = "0.0.0.0";
       port = internalPort;
       openFirewall = true;
+      hardening.enable = true;
       hooks = {
         echo = {
           execute-command = "echo";
@@ -52,6 +53,7 @@ in
     services.webhook = {
       enable = true;
       listenStream = "/run/webhook/socket";
+      hardening.enable = true;
       hooks.echo = {
         execute-command = "echo";
         response-message = "Webhook is reachable!";
