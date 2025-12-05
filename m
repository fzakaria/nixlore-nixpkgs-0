From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add security.run0 module
Date: Fri, 05 Dec 2025 16:40:00 +0000
Message-ID: <468166.patch.9a417f873cd3@nixpkgs.nixlore.dev>
In-Reply-To: <468166@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166/commits/9a417f873cd30860da5e69fca0ae1c7df22968bd
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix   |  1 +
 nixos/modules/security/run0.nix | 52 +++++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/security/run0.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 14bb0789762e..2388dfb6685f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -402,6 +402,7 @@
   ./security/please.nix
   ./security/polkit.nix
   ./security/rtkit.nix
+  ./security/run0.nix
   ./security/soteria.nix
   ./security/sudo-rs.nix
   ./security/sudo.nix
diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
new file mode 100644
index 000000000000..430c03706063
--- /dev/null
+++ b/nixos/modules/security/run0.nix
@@ -0,0 +1,52 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.security.run0;
+
+  sudoAlias = pkgs.writeScriptBin "sudo" ''
+    if [[ "$1" == -* ]]; then
+      echo "This script is a sudo-alias to systemd's run0 and does not support any sudo parameters."
+      exit 1
+    fi
+    exec run0 "$@"
+  '';
+in
+{
+  options.security.run0 = {
+    wheelNeedsPassword = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether users of the `wheel` group must
+        provide a password to run commands as super user via {command}`run0`.
+      '';
+    };
+
+    enableSudoAlias = lib.mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";
+  };
+
+  config = {
+    assertions = [
+      {
+        assertion =
+          cfg.enableSudoAlias -> (!config.security.sudo.enable && !config.security.sudo-rs.enable);
+        message = "`security.run0.enableSudoAlias` cannot be enabled if `security.sudo` or `security.sudo-rs` are enabled.";
+      }
+    ];
+
+    security.polkit.extraConfig = lib.mkIf (!cfg.wheelNeedsPassword) ''
+      polkit.addRule(function(action, subject) {
+        if (action.id == "org.freedesktop.systemd1.manage-units" && subject.isInGroup("wheel")) {
+          return polkit.Result.YES;
+        }
+      });
+    '';
+
+    environment.systemPackages = lib.optional cfg.enableSudoAlias sudoAlias;
+  };
+}
