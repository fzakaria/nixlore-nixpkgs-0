From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nixos/typedb: format rendered-config module
Date: Sat, 19 Sep 2026 23:13:21 +0000
Message-ID: <565068.patch.8f6bb0e9a614@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/8f6bb0e9a614c9a73485164d8178894c0a76320f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/typedb.nix | 80 ++++++++++-----------
 1 file changed, 40 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/databases/typedb.nix b/nixos/modules/services/databases/typedb.nix
index c5899f1528c1..74dff92059ba 100644
--- a/nixos/modules/services/databases/typedb.nix
+++ b/nixos/modules/services/databases/typedb.nix
@@ -129,50 +129,50 @@ in
       '';
     in
     lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+      environment.systemPackages = [ cfg.package ];
 
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [
-        1729
-        8000
-      ];
-    };
-
-    systemd.services.typedb = {
-      description = "TypeDB server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        ExecStart = lib.concatStringsSep " " (
-          [
-            "${cfg.package}/bin/typedb-server"
-            "--config=${configFile}"
-          ]
-          ++ cfg.extraFlags
-        );
-        DynamicUser = true;
-        StateDirectory = "typedb";
-        LogsDirectory = "typedb";
-        Restart = "on-failure";
-        CapabilityBoundingSet = "";
-        NoNewPrivileges = true;
-        PrivateTmp = true;
-        ProtectHome = true;
-        ProtectClock = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        ProtectHostname = true;
-        RestrictAddressFamilies = [
-          "AF_UNIX"
-          "AF_INET"
-          "AF_INET6"
+      networking.firewall = lib.mkIf cfg.openFirewall {
+        allowedTCPPorts = [
+          1729
+          8000
         ];
       };
+
+      systemd.services.typedb = {
+        description = "TypeDB server";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+
+        serviceConfig = {
+          ExecStart = lib.concatStringsSep " " (
+            [
+              "${cfg.package}/bin/typedb-server"
+              "--config=${configFile}"
+            ]
+            ++ cfg.extraFlags
+          );
+          DynamicUser = true;
+          StateDirectory = "typedb";
+          LogsDirectory = "typedb";
+          Restart = "on-failure";
+          CapabilityBoundingSet = "";
+          NoNewPrivileges = true;
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectClock = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectControlGroups = true;
+          ProtectHostname = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+        };
+      };
     };
-  };
 
   meta.maintainers = with lib.maintainers; [ caniko ];
 }
