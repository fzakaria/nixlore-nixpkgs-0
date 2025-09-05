From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/ax25/mheard: init
Date: Fri, 05 Sep 2025 15:45:34 +0000
Message-ID: <440454.patch.ae49b9cbfc58@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454/commits/ae49b9cbfc58e245aec310bec351f4d1aa3b3180
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/ax25/axports.nix      |  6 ++
 .../services/networking/ax25/mheard.nix       | 75 +++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 nixos/modules/services/networking/ax25/mheard.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0e27de7945bf..5b2ef37c2a1e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1104,6 +1104,7 @@
   ./services/networking/avahi-daemon.nix
   ./services/networking/ax25/axlisten.nix
   ./services/networking/ax25/axports.nix
+  ./services/networking/ax25/mheard.nix
   ./services/networking/babeld.nix
   ./services/networking/bee.nix
   ./services/networking/biboumi.nix
diff --git a/nixos/modules/services/networking/ax25/axports.nix b/nixos/modules/services/networking/ax25/axports.nix
index b0cf7aeb6ddc..5c6853b5e4eb 100644
--- a/nixos/modules/services/networking/ax25/axports.nix
+++ b/nixos/modules/services/networking/ax25/axports.nix
@@ -143,6 +143,12 @@ in
         serviceConfig = {
           Type = "exec";
           ExecStart = "${portCfg.package}/bin/kissattach ${portCfg.tty} ${portName}";
+          # kissattach has a race condition that can sometimes lead to dependent services
+          # being unable to start when the ax* device has not yet been created. ax* device
+          # numbering doesn't seem to be declarative so for now well sleep.
+          ExecStartPost = pkgs.writeShellScript "wait-for-ax25-axports" ''
+            sleep 2
+          '';
         };
         postStart = optionalString (portCfg.kissParams != null) ''
           ${portCfg.package}/bin/kissparms -p ${portName} ${portCfg.kissParams}
diff --git a/nixos/modules/services/networking/ax25/mheard.nix b/nixos/modules/services/networking/ax25/mheard.nix
new file mode 100644
index 000000000000..18806aed5d6e
--- /dev/null
+++ b/nixos/modules/services/networking/ax25/mheard.nix
@@ -0,0 +1,75 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    types
+    ;
+
+  inherit (lib.modules)
+    mkIf
+    ;
+
+  inherit (lib.options)
+    mkEnableOption
+    mkOption
+    literalExpression
+    ;
+
+  cfg = config.services.ax25.mheard;
+in
+{
+  options = {
+
+    services.ax25.mheard = {
+
+      enable = mkEnableOption "AX.25 mheard daemon";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.ax25-tools;
+        defaultText = literalExpression "pkgs.ax25-tools";
+        description = "The ax25-tools package to use.";
+      };
+
+      config = mkOption {
+        type = types.str;
+        default = "-l";
+        description = ''
+          Options that will be passed to the mheard daemon.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.ax25.axports != { };
+        message = ''
+          mheard cannot be used without axports.
+          Please define at least one axport with
+          <option>config.services.ax25.axports</option>.
+        '';
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.mheard = {
+      description = "displays information about most recently heard AX.25 callsigns";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "ax25-axports.target" ];
+      requires = [ "ax25-axports.target" ];
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = "${cfg.package}/bin/mheardd ${cfg.config}";
+        StateDirectory = "ax25/mheard";
+      };
+    };
+  };
+}
