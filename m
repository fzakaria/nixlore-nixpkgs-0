From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/noctalia-greeter: init
Date: Fri, 10 Jul 2026 22:10:17 +0000
Message-ID: <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530/commits/01cc62cd183a35da0205b2011d02e697e918cbd2
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../display-managers/noctalia-greeter.nix     | 130 ++++++++++++++++++
 2 files changed, 131 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/noctalia-greeter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ffc2a70a7fe..d1e2fe9100f2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -637,6 +637,7 @@
   ./services/display-managers/greetd.nix
   ./services/display-managers/lemurs.nix
   ./services/display-managers/ly.nix
+  ./services/display-managers/noctalia-greeter.nix
   ./services/display-managers/plasma-login-manager.nix
   ./services/display-managers/regreet.nix
   ./services/display-managers/sddm.nix
diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
new file mode 100644
index 000000000000..dd188ee866f4
--- /dev/null
+++ b/nixos/modules/services/display-managers/noctalia-greeter.nix
@@ -0,0 +1,130 @@
+# adapted from upstream
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.displayManager.noctalia-greeter;
+  format = pkgs.formats.toml { };
+
+  inherit (lib)
+    escapeShellArgs
+    getExe'
+    maintainers
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optionalAttrs
+    ;
+
+  inherit (lib.types)
+    listOf
+    str
+    ;
+in
+{
+  options.services.displayManager.noctalia-greeter = {
+    enable = mkEnableOption "Noctalia Greeter, a minimal login greeter for greetd";
+
+    package = mkPackageOption pkgs "noctalia-greeter" { };
+
+    extraArgs = mkOption {
+      description = "Arguments to add to the noctalia-greeter-session invocation.";
+      type = listOf str;
+      default = [ ];
+    };
+
+    settings = mkOption {
+      description = ''
+        Settings for noctalia-greeter written to greeter.toml.
+
+        Note that it also can contain some state, like the most recently used
+        session, which will be clobbered on every activation and boot. This is
+        due to an upstream limitation; the state is due to be moved to another
+        file.
+      '';
+      inherit (format) type;
+      default = { };
+      example = {
+        cursor = {
+          theme = "Adwaita";
+          size = 24;
+        };
+        keyboard = {
+          layout = "us";
+        };
+      };
+    };
+
+    cursorTheme = {
+      package = mkPackageOption pkgs "cursor theme" {
+        nullable = true;
+        default = null;
+      };
+
+      name = mkOption {
+        type = str;
+        default = "Adwaita";
+        description = ''
+          Name of the cursor theme to use for noctalia-greeter.
+        '';
+      };
+    };
+  };
+
+  config =
+    let
+      user = config.services.greetd.settings.default_session.user;
+      group =
+        let
+          g = config.users.users.${user}.group or "";
+        in
+        if g != "" then g else "greeter";
+    in
+    mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = (config.users.users.${user} or { }) != { };
+          message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
+        }
+      ];
+
+      services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
+        theme = mkDefault cfg.cursorTheme.name;
+        path = mkDefault "${cfg.cursorTheme.package}/share/icons";
+      };
+
+      environment.systemPackages = [ cfg.package ];
+
+      systemd.tmpfiles.settings."10-noctalia-greeter" = {
+        "/var/lib/noctalia-greeter".d = {
+          inherit user group;
+          mode = "0750";
+        };
+      }
+      // optionalAttrs (cfg.settings != { }) {
+        "/var/lib/noctalia-greeter/greeter.toml"."L+" = {
+          argument = "${format.generate "greeter.toml" cfg.settings}";
+          inherit user group;
+          mode = "0644";
+        };
+      };
+
+      services.greetd = {
+        enable = mkDefault true;
+        settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
+      };
+
+      security.polkit.enable = mkDefault true;
+      services.accounts-daemon.enable = mkDefault true;
+    };
+
+  meta.maintainers = with maintainers; [
+    dtomvan
+    samiser
+  ];
+}
