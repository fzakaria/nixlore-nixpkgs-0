From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cloudflare-ddns: Security harden the service
Date: Mon, 04 May 2026 21:28:25 +0000
Message-ID: <516642.patch.b94974042798@nixpkgs.nixlore.dev>
In-Reply-To: <516642@nixpkgs.nixlore.dev>
References: <516642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516642/commits/b94974042798f3848576edf6ac4b4f9f1aec74b0
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   6 +
 .../services/networking/cloudflare-ddns.nix   | 145 +++++++++---------
 2 files changed, 78 insertions(+), 73 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index e2eff27bc5ec..65128c34c63e 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -316,6 +316,10 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `services.homepage-dashboard.environmentFile` has been renamed to `services.homepage-dashboard.environmentFiles`, and now expects a list of strings.
 
+- The `services.cloudflare-ddns` has been security hardened which has brought the following breaking changes:
+  - The module does not create the user and group specified in the options anymore.
+  - The systemd service runs with a dynamic user and group by default.
+
 - `services.pingvin-share` has been removed as the `pingvin-share.backend` package was broken and the project was archived upstream.
 
 - `geph` package's built-in GUI `geph5-client-gui` has been [removed](https://github.com/geph-official/geph5/commit/f2221fb8386312daf2cef05483ebb353ff48bdb4) by the upstream. All users who wish to continue using the GUI should install the `gephgui-wry`, which is consistent with the official release version.
@@ -424,6 +428,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `services.slurm` now supports slurmrestd usage through the `services.slurm.rest` NixOS options.
 
+- `services.cloudflare-ddns` has been security hardened with additional sandboxing restrictions.
+
 - The `networking.firewall.logRefusedConnections` option now defaults to
   `false`.  Logging of refused or dropped incoming connections can generate a
   very high volume of kernel log messages on internet-facing systems, causing
diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
index 183ead4a0f0c..68f29c38f724 100644
--- a/nixos/modules/services/networking/cloudflare-ddns.nix
+++ b/nixos/modules/services/networking/cloudflare-ddns.nix
@@ -21,9 +21,8 @@ in
       description = ''
         Path to a file containing the Cloudflare API authentication token.
         The file content should be in the format `CLOUDFLARE_API_TOKEN=YOUR_SECRET_TOKEN`.
-        The service user needs read access to this file.
-        Ensure permissions are secure (e.g., `0400` or `0440`) and ownership is appropriate
-        Using `CLOUDFLARE_API_TOKEN` is preferred over the deprecated `CF_API_TOKEN`.
+        The file does not need to be readable by the service user.
+        Ensure permissions are secure (e.g., `0400` or `0440`) and ownership is appropriate (e.g., owned by root).
       '';
       example = "/run/secrets/cloudflare-ddns-token";
     };
@@ -197,15 +196,21 @@ in
     };
 
     user = lib.mkOption {
-      type = lib.types.str;
-      default = "cloudflare-ddns";
-      description = "User account under which the service runs.";
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        User account under which the service runs.
+        If null (the default), the service will use a dynamic user.
+      '';
     };
 
     group = lib.mkOption {
-      type = lib.types.str;
-      default = "cloudflare-ddns";
-      description = "Group under which the service runs.";
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        Group under which the service runs.
+        If null (the default), the service will use a dynamic group.
+      '';
     };
   };
 
@@ -230,97 +235,91 @@ in
       }
     ];
 
-    users.users.${cfg.user} = {
-      description = "Cloudflare DDNS service user";
-      isSystemUser = true;
-      group = cfg.group;
-      home = "/var/lib/${cfg.user}";
-    };
-
-    users.groups.${cfg.group} = { };
-
-    systemd.tmpfiles.settings."cloudflare-ddns" = {
-      "/var/lib/${cfg.user}".d = {
-        mode = "0750";
-        user = cfg.user;
-        group = cfg.group;
-      };
-    };
-
     systemd.services.cloudflare-ddns = {
       description = "Cloudflare Dynamic DNS Client Service (favonia)";
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
 
+      environment = lib.filterAttrs (_: value: value != "") {
+        DOMAINS = formatList cfg.domains;
+        IP4_DOMAINS = lib.optionalString (cfg.ip4Domains != null) (formatList cfg.ip4Domains);
+        IP6_DOMAINS = lib.optionalString (cfg.ip6Domains != null) (formatList cfg.ip6Domains);
+
+        IP4_PROVIDER = cfg.provider.ipv4;
+        IP6_PROVIDER = cfg.provider.ipv6;
+
+        WAF_LISTS = formatList cfg.wafLists;
+        WAF_LIST_DESCRIPTION = cfg.wafListDescription;
+
+        UPDATE_CRON = cfg.updateCron;
+        UPDATE_ON_START = boolToString cfg.updateOnStart;
+        DELETE_ON_STOP = boolToString cfg.deleteOnStop;
+        CACHE_EXPIRATION = cfg.cacheExpiration;
+
+        TTL = toString cfg.ttl;
+        PROXIED = cfg.proxied;
+        RECORD_COMMENT = cfg.recordComment;
+
+        DETECTION_TIMEOUT = cfg.detectionTimeout;
+        UPDATE_TIMEOUT = cfg.updateTimeout;
+
+        HEALTHCHECKS = cfg.healthchecks;
+        UPTIMEKUMA = cfg.healthchecks;
+        SHOUTRRR = lib.optionalString (cfg.shoutrrr != null) (lib.concatStringsSep "\n" cfg.shoutrrr);
+      };
+
       serviceConfig = {
+        DynamicUser = true;
         User = cfg.user;
         Group = cfg.group;
 
-        WorkingDirectory = "/var/lib/${cfg.user}";
-
         EnvironmentFile = cfg.credentialsFile;
 
-        Environment =
-          let
-            toEnv = name: value: "${name}=\"${toString value}\"";
-            toEnvList = name: value: "${name}=\"${formatList value}\"";
-            toEnvBool = name: value: "${name}=\"${boolToString value}\"";
-            toEnvMaybe =
-              pred: name: value:
-              lib.optionalString pred (toEnv name value);
-            toEnvMaybeList =
-              pred: name: value:
-              lib.optionalString pred (toEnvList name value);
-          in
-          lib.filter (envVar: envVar != "") [
-            (toEnvList "DOMAINS" cfg.domains)
-            (toEnvMaybeList (cfg.ip4Domains != null) "IP4_DOMAINS" cfg.ip4Domains)
-            (toEnvMaybeList (cfg.ip6Domains != null) "IP6_DOMAINS" cfg.ip6Domains)
-
-            (toEnv "IP4_PROVIDER" cfg.provider.ipv4)
-            (toEnv "IP6_PROVIDER" cfg.provider.ipv6)
-
-            (toEnvMaybeList (cfg.wafLists != [ ]) "WAF_LISTS" cfg.wafLists)
-            (toEnvMaybe (cfg.wafListDescription != "") "WAF_LIST_DESCRIPTION" cfg.wafListDescription)
-
-            (toEnv "UPDATE_CRON" cfg.updateCron)
-            (toEnvBool "UPDATE_ON_START" cfg.updateOnStart)
-            (toEnvBool "DELETE_ON_STOP" cfg.deleteOnStop)
-            (toEnv "CACHE_EXPIRATION" cfg.cacheExpiration)
-
-            (toEnv "TTL" cfg.ttl)
-            (toEnv "PROXIED" cfg.proxied)
-            (toEnvMaybe (cfg.recordComment != "") "RECORD_COMMENT" cfg.recordComment)
-
-            (toEnv "DETECTION_TIMEOUT" cfg.detectionTimeout)
-            (toEnv "UPDATE_TIMEOUT" cfg.updateTimeout)
-
-            (toEnvMaybe (cfg.healthchecks != null) "HEALTHCHECKS" cfg.healthchecks)
-            (toEnvMaybe (cfg.uptimeKuma != null) "UPTIMEKUMA" cfg.uptimeKuma)
-            (toEnvMaybeList (cfg.shoutrrr != null) "SHOUTRRR" (lib.concatStringsSep "\n" cfg.shoutrrr))
-          ];
 
         ExecStart = lib.getExe cfg.package;
 
         Restart = "on-failure";
         RestartSec = "30s";
 
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        PrivateTmp = true;
+        ReadOnlyPaths = [ "/" ];
+
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
         PrivateDevices = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
         ProtectControlGroups = true;
-        NoNewPrivileges = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
         ];
+        CapabilityBoundingSet = [ "" ];
+        AmbientCapabilities = [ "" ];
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "077";
       };
     };
   };
+
   meta.maintainers = with lib.maintainers; [
     shokerplz
   ];
