From: "NixOS Contributor" <contributor@nixos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services: add parsec-host for remote control compatibility via Sunshine
Date: Sun, 14 Jun 2026 17:48:14 +0000
Message-ID: <531732.patch.6a3d0aa1b625@nixpkgs.nixlore.dev>
In-Reply-To: <531732@nixpkgs.nixlore.dev>
References: <531732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531732/commits/6a3d0aa1b625c2bd332a2f1256a13663ee47fd66
X-GitHub-Login: DiogoAlbq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/parsec-host.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 nixos/modules/services/parsec-host.nix

diff --git a/nixos/modules/services/parsec-host.nix b/nixos/modules/services/parsec-host.nix
new file mode 100644
index 000000000000..7ff185a4227e
--- /dev/null
+++ b/nixos/modules/services/parsec-host.nix
@@ -0,0 +1,45 @@
+{ config, pkgs, lib, ... }:
+
+{
+  options.services.parsec-host = {
+    enable = lib.mkEnableOption "Parsec Host compatibility layer (via Sunshine)";
+
+    backend = lib.mkOption {
+      type = lib.types.enum [ "sunshine" "none" ];
+      default = "sunshine";
+      description = "Backend used to provide hosting capabilities for Parsec on Linux.";
+    };
+  };
+
+  config = lib.mkIf config.services.parsec-host.enable {
+    environment.systemPackages = with pkgs; [
+      parsec
+      (if config.services.parsec-host.backend == "sunshine" then sunshine else null)
+    ];
+
+    services.udev.extraRules = [
+      "KERNEL==\"uinput\", MODE=\"0660\", GROUP=\"input\""
+    ];
+
+    users.users.parsec-host = {
+      isNormalUser = true;
+      extraGroups = [ "input" "video" "audio" ];
+    };
+
+    networking.firewall.allowedTCPPorts = [ 47984 47989 ];
+    networking.firewall.allowedUDPPorts = [ 47998 47999 48000 ];
+
+    systemd.services.parsec-host-sunshine = lib.mkIf (config.services.parsec-host.backend == "sunshine") {
+      description = "Parsec Host Compatibility Service (Sunshine)";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.sunshine}/bin/sunshine";
+        Restart = "on-failure";
+        User = "parsec-host";
+        Group = "parsec-host";
+        Environment = "DISPLAY=:0";
+      };
+    };
+  };
+}
