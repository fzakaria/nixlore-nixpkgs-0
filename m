From: "Rachit Kumar Verma" <rachitverma1122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/noctalia-greeter: add setting
Date: Wed, 16 Sep 2026 19:13:54 +0000
Message-ID: <563995.patch.eb1f0cfbf9d6@nixpkgs.nixlore.dev>
In-Reply-To: <563995@nixpkgs.nixlore.dev>
References: <563995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563995/commits/eb1f0cfbf9d665d677391606856f57769c394f52
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add {option}`passwordless-sync-users` option, from upstream. This
option allows users to sync the noctalia-greeter with the noctalia-shell
program.

See <https://docs.noctalia.dev/greeter/sync/?section=nixos#nixos> for
more details.
---
 .../display-managers/noctalia-greeter.nix     | 95 +++++++++++++------
 1 file changed, 65 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
index dd188ee866f4..d7e80c151552 100644
--- a/nixos/modules/services/display-managers/noctalia-greeter.nix
+++ b/nixos/modules/services/display-managers/noctalia-greeter.nix
@@ -13,9 +13,11 @@ let
     escapeShellArgs
     getExe'
     maintainers
+    mkAfter
     mkDefault
     mkEnableOption
     mkIf
+    mkMerge
     mkOption
     mkPackageOption
     optionalAttrs
@@ -74,6 +76,18 @@ in
         '';
       };
     };
+
+    passwordless-sync-users = mkOption {
+      type = listOf str;
+      default = [ ];
+      description = ''
+        Local users allowed to apply the constrained appearance-only sync through
+        Polkit without authentication. The constrained sync operation never accepts
+        session command configuration. Leave empty to require administrator
+        authentication for every sync; that workflow remains fully supported.
+      '';
+      example = [ "alice" ];
+    };
   };
 
   config =
@@ -85,43 +99,64 @@ in
         in
         if g != "" then g else "greeter";
     in
-    mkIf cfg.enable {
-      assertions = [
-        {
-          assertion = (config.users.users.${user} or { }) != { };
-          message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
-        }
-      ];
+    mkMerge [
+      (mkIf cfg.enable {
+        assertions = [
+          {
+            assertion = (config.users.users.${user} or { }) != { };
+            message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
+          }
+          {
+            assertion = lib.all (name: builtins.hasAttr name config.users.users) cfg.passwordless-sync-users;
+            message = "noctalia-greeter: every passwordless sync user must be a configured system user.";
+          }
+        ];
 
-      services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
-        theme = mkDefault cfg.cursorTheme.name;
-        path = mkDefault "${cfg.cursorTheme.package}/share/icons";
-      };
+        services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
+          theme = mkDefault cfg.cursorTheme.name;
+          path = mkDefault "${cfg.cursorTheme.package}/share/icons";
+        };
 
-      environment.systemPackages = [ cfg.package ];
+        environment.systemPackages = [ cfg.package ];
 
-      systemd.tmpfiles.settings."10-noctalia-greeter" = {
-        "/var/lib/noctalia-greeter".d = {
-          inherit user group;
-          mode = "0750";
+        systemd.tmpfiles.settings."10-noctalia-greeter" = {
+          "/var/lib/noctalia-greeter".d = {
+            inherit user group;
+            mode = "0750";
+          };
+        }
+        // optionalAttrs (cfg.settings != { }) {
+          "/var/lib/noctalia-greeter/greeter.toml"."L+" = {
+            argument = "${format.generate "greeter.toml" cfg.settings}";
+            inherit user group;
+            mode = "0644";
+          };
         };
-      }
-      // optionalAttrs (cfg.settings != { }) {
-        "/var/lib/noctalia-greeter/greeter.toml"."L+" = {
-          argument = "${format.generate "greeter.toml" cfg.settings}";
-          inherit user group;
-          mode = "0644";
+
+        services.greetd = {
+          enable = mkDefault true;
+          settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
         };
-      };
 
-      services.greetd = {
-        enable = mkDefault true;
-        settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
-      };
+        security.polkit.enable = mkDefault true;
+        services.accounts-daemon.enable = mkDefault true;
+      })
 
-      security.polkit.enable = mkDefault true;
-      services.accounts-daemon.enable = mkDefault true;
-    };
+      (mkIf (cfg.enable && cfg.passwordless-sync-users != [ ]) {
+        security.polkit.extraConfig = mkAfter ''
+          polkit.addRule(function(action, subject) {
+            var allowedUsers = ${builtins.toJSON cfg.passwordless-sync-users};
+            if (action.id == "org.noctalia.greeter.sync-appearance" &&
+                action.lookup("program") == "${cfg.package}/bin/noctalia-greeter-apply-appearance" &&
+                action.lookup("user") == "root" &&
+                subject.local && subject.active &&
+                allowedUsers.indexOf(subject.user) >= 0) {
+              return polkit.Result.YES;
+            }
+          });
+        '';
+      })
+    ];
 
   meta.maintainers = with maintainers; [
     dtomvan
