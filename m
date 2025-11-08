From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlsrpt: enable TLSRPT in Postfix
Date: Sat, 08 Nov 2025 15:16:12 +0000
Message-ID: <459781.patch.ba5974d572f6@nixpkgs.nixlore.dev>
In-Reply-To: <459781@nixpkgs.nixlore.dev>
References: <459781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459781/commits/ba5974d572f6b7946cd9ad71b8633155af482f12
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are required settings to allow tlsrpt-collectd to receive telmetry
from Postfix.
---
 nixos/modules/services/mail/tlsrpt.nix | 137 +++++++++++++------------
 1 file changed, 74 insertions(+), 63 deletions(-)

diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
index 843e1477d7e0..52ed3793309d 100644
--- a/nixos/modules/services/mail/tlsrpt.nix
+++ b/nixos/modules/services/mail/tlsrpt.nix
@@ -9,6 +9,7 @@ let
   inherit (lib)
     mkEnableOption
     mkIf
+    mkMerge
     mkOption
     mkPackageOption
     types
@@ -59,8 +60,6 @@ let
   reportdConfigFile = format.generate "tlsrpt-reportd.cfg" {
     tlsrpt_reportd = dropNullValues cfg.reportd.settings;
   };
-
-  withPostfix = config.services.postfix.enable && cfg.configurePostfix;
 in
 
 {
@@ -286,71 +285,83 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    environment.etc = {
-      "tlsrpt/collectd.cfg".source = collectdConfigFile;
-      "tlsrpt/fetcher.cfg".source = fetcherConfigFile;
-      "tlsrpt/reportd.cfg".source = reportdConfigFile;
-    };
+  config = mkMerge [
+    (mkIf (cfg.enable && config.services.postfix.enable && cfg.configurePostfix) {
+      users.users.postfix.extraGroups = [
+        "tlsrpt"
+      ];
 
-    users.users.tlsrpt = {
-      isSystemUser = true;
-      group = "tlsrpt";
-    };
-    users.groups.tlsrpt = { };
+      services.postfix.settings.main = {
+        smtp_tlsrpt_enable = true;
+        smtp_tlsrpt_socket_name = cfg.collectd.settings.socketname;
+      };
 
-    users.users.postfix.extraGroups = lib.mkIf withPostfix [
-      "tlsrpt"
-    ];
+      systemd.services.tlsrpt-reportd.serviceConfig = {
+        ReadWritePaths = [ "/var/lib/postfix/queue/maildrop" ];
+        SupplementaryGroups = [ "postdrop" ];
+      };
+    })
 
-    systemd.services.tlsrpt-collectd = {
-      description = "TLSRPT datagram collector";
-      documentation = [ "man:tlsrpt-collectd(1)" ];
-
-      wantedBy = [ "multi-user.target" ];
-
-      restartTriggers = [ collectdConfigFile ];
-
-      serviceConfig = commonServiceSettings // {
-        ExecStart = toString (
-          [
-            (lib.getExe' cfg.package "tlsrpt-collectd")
-          ]
-          ++ cfg.collectd.extraFlags
-        );
-        IPAddressDeny = "any";
-        PrivateNetwork = true;
-        RestrictAddressFamilies = [ "AF_UNIX" ];
-        RuntimeDirectory = "tlsrpt";
-        RuntimeDirectoryMode = "0750";
-        UMask = "0157";
+    (mkIf cfg.enable {
+      environment.etc = {
+        "tlsrpt/collectd.cfg".source = collectdConfigFile;
+        "tlsrpt/fetcher.cfg".source = fetcherConfigFile;
+        "tlsrpt/reportd.cfg".source = reportdConfigFile;
       };
-    };
 
-    systemd.services.tlsrpt-reportd = {
-      description = "TLSRPT report generator";
-      documentation = [ "man:tlsrpt-reportd(1)" ];
-
-      wantedBy = [ "multi-user.target" ];
-
-      restartTriggers = [ reportdConfigFile ];
-
-      serviceConfig = commonServiceSettings // {
-        ExecStart = toString (
-          [
-            (lib.getExe' cfg.package "tlsrpt-reportd")
-          ]
-          ++ cfg.reportd.extraFlags
-        );
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_NETLINK"
-        ];
-        ReadWritePaths = lib.optionals withPostfix [ "/var/lib/postfix/queue/maildrop" ];
-        SupplementaryGroups = lib.optionals withPostfix [ "postdrop" ];
-        UMask = "0077";
+      users.users.tlsrpt = {
+        isSystemUser = true;
+        group = "tlsrpt";
       };
-    };
-  };
+      users.groups.tlsrpt = { };
+
+      systemd.services.tlsrpt-collectd = {
+        description = "TLSRPT datagram collector";
+        documentation = [ "man:tlsrpt-collectd(1)" ];
+
+        wantedBy = [ "multi-user.target" ];
+
+        restartTriggers = [ collectdConfigFile ];
+
+        serviceConfig = commonServiceSettings // {
+          ExecStart = toString (
+            [
+              (lib.getExe' cfg.package "tlsrpt-collectd")
+            ]
+            ++ cfg.collectd.extraFlags
+          );
+          IPAddressDeny = "any";
+          PrivateNetwork = true;
+          RestrictAddressFamilies = [ "AF_UNIX" ];
+          RuntimeDirectory = "tlsrpt";
+          RuntimeDirectoryMode = "0750";
+          UMask = "0157";
+        };
+      };
+
+      systemd.services.tlsrpt-reportd = {
+        description = "TLSRPT report generator";
+        documentation = [ "man:tlsrpt-reportd(1)" ];
+
+        wantedBy = [ "multi-user.target" ];
+
+        restartTriggers = [ reportdConfigFile ];
+
+        serviceConfig = commonServiceSettings // {
+          ExecStart = toString (
+            [
+              (lib.getExe' cfg.package "tlsrpt-reportd")
+            ]
+            ++ cfg.reportd.extraFlags
+          );
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+          UMask = "0077";
+        };
+      };
+    })
+  ];
 }
