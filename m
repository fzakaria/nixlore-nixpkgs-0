From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/noctalia-greeter: add passwordlessSyncUsers option
Date: Wed, 16 Sep 2026 16:31:27 +0000
Message-ID: <563958.patch.79b249f68671@nixpkgs.nixlore.dev>
In-Reply-To: <563958@nixpkgs.nixlore.dev>
References: <563958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563958/commits/79b249f686716776d8fcbbd7802dd62e6b65caa8
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/noctalia-greeter.nix     | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
index dd188ee866f4..0dc90697b376 100644
--- a/nixos/modules/services/display-managers/noctalia-greeter.nix
+++ b/nixos/modules/services/display-managers/noctalia-greeter.nix
@@ -10,9 +10,11 @@ let
   format = pkgs.formats.toml { };
 
   inherit (lib)
+    all
     escapeShellArgs
     getExe'
     maintainers
+    mkAfter
     mkDefault
     mkEnableOption
     mkIf
@@ -38,6 +40,18 @@ in
       default = [ ];
     };
 
+    passwordlessSyncUsers = mkOption {
+      type = listOf str;
+      default = [ ];
+      description = ''
+        Local users allowed to apply the constrained appearance-only sync through
+        Polkit without authentication. The constrained sync operation never accepts
+        session command configuration. Leave empty to require administrator
+        authentication for every sync.
+      '';
+      example = [ "alice" ];
+    };
+
     settings = mkOption {
       description = ''
         Settings for noctalia-greeter written to greeter.toml.
@@ -91,6 +105,10 @@ in
           assertion = (config.users.users.${user} or { }) != { };
           message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
         }
+        {
+          assertion = all (name: builtins.hasAttr name config.users.users) cfg.passwordlessSyncUsers;
+          message = "noctalia-greeter: every passwordless sync user must be a configured user.";
+        }
       ];
 
       services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
@@ -119,8 +137,24 @@ in
         settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
       };
 
-      security.polkit.enable = mkDefault true;
       services.accounts-daemon.enable = mkDefault true;
+
+      security.polkit = {
+        enable = mkDefault true;
+        enablePkexecWrapper = mkDefault true;
+        extraConfig = mkIf (cfg.passwordlessSyncUsers != [ ]) (mkAfter ''
+          polkit.addRule(function(action, subject) {
+            var allowedUsers = ${builtins.toJSON cfg.passwordlessSyncUsers};
+            if (action.id == "org.noctalia.greeter.sync-appearance" &&
+                action.lookup("program") == "${getExe' cfg.package "noctalia-greeter-apply-appearance"}" &&
+                action.lookup("user") == "root" &&
+                subject.local && subject.active &&
+                allowedUsers.indexOf(subject.user) >= 0) {
+              return polkit.Result.YES;
+            }
+          });
+        '');
+      };
     };
 
   meta.maintainers = with maintainers; [
