From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lib/services: add some generalization options (#535695)"
Date: Wed, 22 Jul 2026 21:33:27 +0000
Message-ID: <544695.patch.aa76030eb29d@nixpkgs.nixlore.dev>
In-Reply-To: <544695@nixpkgs.nixlore.dev>
References: <544695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544695/commits/aa76030eb29d3035d38fda03e7013c299c58c9ab
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fa6488337a9f548b99e9cf430b465e9f0fa8699a, reversing
changes made to 83b85e6a2cd72f850fd747095bf4d32d77c0a9dd.
---
 lib/services/service.nix                      | 48 -------------------
 .../system/service/systemd/service.nix        | 47 +-----------------
 2 files changed, 1 insertion(+), 94 deletions(-)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index 449c35426039..1bcf0845f0d7 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -6,7 +6,6 @@
 # The module
 {
   lib,
-  config,
   ...
 }:
 let
@@ -50,53 +49,6 @@ in
           a shell script or `importas` from `pkgs.execline`.
         '';
       };
-
-      reloadSignal = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = "HUP";
-        description = ''
-          Configures the reload signal to send to the service manager.
-        '';
-      };
-
-      reloadCommand = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = lib.literalExpression ''"''${pkgs.coreutils}/bin/kill -HUP $MAINPID"'';
-
-        description = ''
-          Command used for reloading in the underlying service manager to reload.
-        '';
-      };
     };
-
-    notificationProtocol = mkOption {
-      type = types.listOf (
-        types.enum [
-          "systemd"
-          "s6"
-        ]
-      );
-
-      default = [ ];
-      apply = v: lib.unique v;
-      description = ''
-        Notification protocol that this service supports with the underlying service manager.
-      '';
-    };
-  };
-
-  config = {
-    assertions = [
-      {
-        assertion = config.process.reloadSignal != null && config.process.reloadCommand != null;
-        message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
-      }
-    ];
-
-    process.reloadCommand = (lib.mkIf config.process.reloadSignal != null) (
-      lib.mkForce "${pkgs.coreutils}/bin/kill -${config.process.reloadSignal} $MAINPID"
-    );
   };
 }
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 63e80aa19e0c..5fdf70c53b08 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -113,48 +113,6 @@ in
       defaultText = lib.literalExpression "config.systemd.lib.escapeSystemdExecArgs config.process.argv";
     };
 
-    systemd.mainExecReload = mkOption {
-      description = ''
-        Main command line for systemd's ExecReload with systemd's specifier and
-        environment variable substitution enabled.
-
-        This option sets the primary ExecRestart entry. Additional ExecReload entries
-        can be added via `systemd.service.serviceConfig.ExecReload` with `lib.mkBefore`
-        or `lib.mkAfter`.
-
-        This option allows you to use systemd specifiers like `%n` (unit name),
-        `%i` (instance), `%t` (runtime directory), and environment variables using
-        `''${VAR}` syntax in your command line.
-
-        By default, it is either set to null or this is set to the escaped version of {option}`process.reloadCommand`
-        when specified to prevent systemd substitution. Set this option explicitly to enable
-        systemd's substitution features.
-
-        To extend {option}`process.reloadCommand` with systemd specifiers, you can append
-        to the escaped arguments:
-
-        ```nix
-        systemd.mainExecReload =
-          config.systemd.lib.escapeSystemdExecArgs config.process.reload + " --systemd-unit %n";
-        ```
-
-        This pattern allows you to pass the unit name (or other systemd specifiers)
-        as additional arguments while keeping the base command from {option}`process.argv`
-        properly escaped.
-
-        See {manpage}`systemd.service(5)` (section "COMMAND LINES") for details on
-        variable substitution and {manpage}`systemd.unit(5)` (section "SPECIFIERS")
-        for available specifiers like `%n`, `%i`, `%t`.
-      '';
-      type = types.nullOr types.str;
-      default =
-        if config.process.reloadCommand then
-          config.systemd.lib.escapeSystemdExecArgs config.process.reloadCommand
-        else
-          "";
-      defaultText = lib.literalExpression "config.systemd.lib.escapeSystemdExecArgs config.process.reloadCommand";
-    };
-
     systemd.services = mkOption {
       description = ''
         This module configures systemd services, with the notable difference that their unit names will be prefixed with the abstract service name.
@@ -212,10 +170,7 @@ in
       # TODO description;
       wantedBy = lib.mkDefault [ "multi-user.target" ];
       serviceConfig = {
-        ExecReload = config.systemd.mainExecReload;
-        Type = lib.mkDefault (
-          if (config.serviceManager.notificationProtocol == "systemd") then "notify" else "simple"
-        );
+        Type = lib.mkDefault "simple";
         Restart = lib.mkDefault "always";
         RestartSec = lib.mkDefault "5";
         ExecStart = [
