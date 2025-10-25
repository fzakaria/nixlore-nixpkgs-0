From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/journald: migrate to rfc42-style settings
Date: Sat, 25 Oct 2025 10:01:08 +0000
Message-ID: <455499.patch.8decf93cfe21@nixpkgs.nixlore.dev>
In-Reply-To: <455499@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499/commits/8decf93cfe2122bfebe63db81297613dd6d5b180
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../administration/systemd-state.section.md   |   2 +-
 .../modules/system/boot/systemd/journald.nix  | 167 +++++++-----------
 nixos/tests/rsyslogd.nix                      |   2 +-
 nixos/tests/systemd-journal.nix               |   2 +-
 4 files changed, 66 insertions(+), 107 deletions(-)

diff --git a/nixos/doc/manual/administration/systemd-state.section.md b/nixos/doc/manual/administration/systemd-state.section.md
index 84f074871a65..244861e5a6f9 100644
--- a/nixos/doc/manual/administration/systemd-state.section.md
+++ b/nixos/doc/manual/administration/systemd-state.section.md
@@ -47,6 +47,6 @@ form to `/var/log/journal/{machine-id}`; if (locally) persisting the entire log
 is desired, it is recommended to make all of `/var/log/journal` persistent.
 
 If not, one can set `Storage=volatile` in {manpage}`journald.conf(5)`
-([`services.journald.storage = "volatile";`](#opt-services.journald.storage)),
+([`services.journald.settings.Journal.Storage = "volatile";`](#opt-services.journald.storage)),
 which disables journal persistence and causes it to be written to
 `/run/log/journal`.
diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 7f8ec13b5b7d..9ff6db479db9 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  pkgs,
   utils,
   ...
 }:
@@ -14,87 +13,71 @@ in
       [ "services" "journald" "enableHttpGateway" ]
       [ "services" "journald" "gateway" "enable" ]
     )
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "rateLimitInterval" ]
+      [ "services" "journald" "settings" "Journal" "RateLimitInterval" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "storage" ]
+      [ "services" "journald" "settings" "Journal" "Storage" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "console" ]
+      [ "services" "journald" "settings" "Journal" "TTYPath" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "rateLimitBurst" ]
+      [ "services" "journald" "settings" "Journal" "RateLimitBurst" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "forwardToSyslog" ]
+      [ "services" "journald" "settings" "Journal" "ForwardToSyslog" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "audit" ]
+      [ "services" "journald" "settings" "Journal" "Audit" ]
+    )
   ];
 
   options = {
-    services.journald.console = lib.mkOption {
-      default = "";
-      type = lib.types.str;
-      description = "If non-empty, write log messages to the specified TTY device.";
-    };
-
-    services.journald.rateLimitInterval = lib.mkOption {
-      default = "30s";
-      type = lib.types.str;
-      description = ''
-        Configures the rate limiting interval that is applied to all
-        messages generated on the system. This rate limiting is applied
-        per-service, so that two services which log do not interfere with
-        each other's limit. The value may be specified in the following
-        units: s, min, h, ms, us. To turn off any kind of rate limiting,
-        set either value to 0.
-
-        See {option}`services.journald.rateLimitBurst` for important
-        considerations when setting this value.
-      '';
-    };
-
-    services.journald.storage = lib.mkOption {
-      default = "persistent";
-      type = lib.types.enum [
-        "persistent"
-        "volatile"
-        "auto"
-        "none"
-      ];
+    services.journald.settings.Journal = lib.mkOption {
+      default = { };
+      type = lib.types.submodule (
+        { config, ... }:
+        {
+          freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
+          options.Audit = lib.mkOption {
+            default = "keep";
+            type = lib.types.oneOf [
+              lib.types.bool
+              (lib.types.enum [ "keep" ])
+            ];
+            description = ''
+              If enabled systemd-journald will turn on auditing on start-up.
+              If disabled it will turn it off. If set to `keep` it will neither enable nor disable it, leaving the previous state unchanged.
+
+              NixOS defaults to `keep`, as enabling audit without auditd running leads to spamming /dev/kmesg with random messages
+              and if you enable auditd then auditd is responsible for turning auditing on.
+
+              If you want to have audit logs in journald and do not mind audit logs also ending up in /dev/kmesg you can set this option to true.
+
+              If you want to for some ununderstandable reason disable auditing if auditd enabled it, then you can set this option to false.
+              It is of NixOS' opinion that setting this to false is definitely the wrong thing to do - but it's an option.
+            '';
+          };
+          options.ForwardToConsole = lib.mkOption {
+            default = config.TTYPath or "" != "";
+            defaultText = lib.literalExpression ''services.journald.settings.Journal.TTYPath or "" != ""'';
+            type = lib.types.bool;
+            description = ''
+              Whether to forward log messages to console.
+            '';
+          };
+        }
+      );
       description = ''
-        Controls where to store journal data. See
-        {manpage}`journald.conf(5)` for further information.
-      '';
-    };
-
-    services.journald.rateLimitBurst = lib.mkOption {
-      default = 10000;
-      type = lib.types.int;
-      description = ''
-        Configures the rate limiting burst limit (number of messages per
-        interval) that is applied to all messages generated on the system.
-        This rate limiting is applied per-service, so that two services
-        which log do not interfere with each other's limit.
-
-        Note that the effective rate limit is multiplied by a factor derived
-        from the available free disk space for the journal as described on
-        {manpage}`journald.conf(5)`.
-
-        Note that the total amount of logs stored is limited by journald settings
-        such as `SystemMaxUse`, which defaults to 10% the file system size
-        (capped at max 4GB), and `SystemKeepFree`, which defaults to 15% of the
-        file system size.
-
-        It is thus recommended to compute what period of time that you will be
-        able to store logs for when an application logs at full burst rate.
-        With default settings for log lines that are 100 Bytes long, this can
-        amount to just a few hours.
-      '';
-    };
-
-    services.journald.audit = lib.mkOption {
-      default = "keep";
-      type = lib.types.oneOf [
-        lib.types.bool
-        (lib.types.enum [ "keep" ])
-      ];
-      description = ''
-        If enabled systemd-journald will turn on auditing on start-up.
-        If disabled it will turn it off. If unset it will neither enable nor disable it, leaving the previous state unchanged.
-
-        NixOS defaults to leaving this unset as enabling audit without auditd running leads to spamming /dev/kmesg with random messages
-        and if you enable auditd then auditd is responsible for turning auditing on.
-
-        If you want to have audit logs in journald and do not mind audit logs also ending up in /dev/kmesg you can set this option to true.
-
-        If you want to for some ununderstandable reason disable auditing if auditd enabled it then you can set this option to false.
-        It is of NixOS' opinion that setting this to false is definitely the wrong thing to do - but it's an option.
+        Options for the the systemd journal service. See {manpage}`journald.conf(5)` man page
+        for available options.
       '';
     };
 
@@ -107,15 +90,6 @@ in
         for available options.
       '';
     };
-
-    services.journald.forwardToSyslog = lib.mkOption {
-        default = false;
-      defaultText = lib.literalExpression "services.rsyslogd.enable || services.syslog-ng.enable";
-      type = lib.types.bool;
-      description = ''
-        Whether to forward log messages to syslog.
-      '';
-    };
   };
 
   config = {
@@ -138,23 +112,8 @@ in
       "sockets.target"
     ];
 
-    environment.etc = {
-      "systemd/journald.conf".text = ''
-        [Journal]
-        Storage=${cfg.storage}
-        RateLimitInterval=${cfg.rateLimitInterval}
-        RateLimitBurst=${toString cfg.rateLimitBurst}
-        ${lib.optionalString (cfg.console != "") ''
-          ForwardToConsole=yes
-          TTYPath=${cfg.console}
-        ''}
-        ${lib.optionalString (cfg.forwardToSyslog) ''
-          ForwardToSyslog=yes
-        ''}
-        Audit=${utils.systemdUtils.lib.toOption cfg.audit}
-        ${cfg.extraConfig}
-      '';
-    };
+    environment.etc."systemd/journald.conf".text =
+      (utils.systemdUtils.lib.settingsToSections cfg.settings) + "\n${cfg.extraConfig}";
 
     users.groups.systemd-journal.gid = config.ids.gids.systemd-journal;
 
diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
index 99703f18d6a7..f5dfa93f7f1a 100644
--- a/nixos/tests/rsyslogd.nix
+++ b/nixos/tests/rsyslogd.nix
@@ -16,7 +16,7 @@ with pkgs.lib;
       { config, pkgs, ... }:
       {
         services.rsyslogd.enable = true;
-        services.journald.forwardToSyslog = false;
+        services.journald.settings.Journal.ForwardToSyslog = false;
       };
 
     # ensure rsyslogd isn't receiving messages from journald if explicitly disabled
diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index e2867de95f64..e3077f59c499 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -14,7 +14,7 @@
     security.audit.enable = true;
   };
   nodes.journaldAudit = {
-    services.journald.audit = true;
+    services.journald.settings.Journal.Audit = true;
     security.audit.enable = true;
   };
   nodes.containerCheck = {
