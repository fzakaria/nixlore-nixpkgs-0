From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/packet: init module
Date: Tue, 18 Nov 2025 03:47:23 +0000
Message-ID: <462769.patch.863c3826f256@nixpkgs.nixlore.dev>
In-Reply-To: <462769@nixpkgs.nixlore.dev>
References: <462769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462769/commits/863c3826f2566f4026ac50590649dfc60fcbe04f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/packet.nix | 63 +++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 nixos/modules/programs/packet.nix

diff --git a/nixos/modules/programs/packet.nix b/nixos/modules/programs/packet.nix
new file mode 100644
index 000000000000..57616820d819
--- /dev/null
+++ b/nixos/modules/programs/packet.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.packet;
+in
+{
+  options = {
+    programs.packet = {
+      enable = lib.mkEnableOption "packet, a Quick Share client for Linux";
+
+      package = lib.mkPackageOption pkgs "packet" { };
+
+      port = lib.mkOption {
+        type = lib.types.oneOf [
+          lib.types.port
+          (lib.types.enum [ "dynamic" ])
+        ];
+        default = 9300;
+        description = ''
+          The port used by packet. Setting to `"dynamic"` will disable
+          static network port, and will not work with {option}`programs.packet.openFirewall`.
+        '';
+      };
+
+      openFirewall = lib.mkEnableOption "open firewall port for packet" // {
+        default = true;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.openFirewall -> (cfg.port != "dynamic");
+        message = "Cannot open firewall for packet with dynamic port.";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    programs.dconf.profiles.user.databases = [
+      {
+        settings."io/github/nozwock/Packet" = {
+          enable-static-port = cfg.port != "dynamic";
+        }
+        // (lib.optionalAttrs (cfg.port != "dynamic") {
+          static-port-number = lib.gvariant.mkInt32 cfg.port;
+        });
+      }
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ aleksana ];
+}
