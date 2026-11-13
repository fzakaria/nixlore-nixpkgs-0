From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/services.qemuGuest: remove `with lib;` and unnecessary mkMerge
Date: Fri, 13 Nov 2026 15:22:03 +0000
Message-ID: <587724.patch.58a012d44f13@nixpkgs.nixlore.dev>
In-Reply-To: <587724@nixpkgs.nixlore.dev>
References: <587724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587724/commits/58a012d44f13fca62606a58e2409060ee2555c9f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/qemu-guest-agent.nix       | 37 ++++++++-----------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index 02085a7f5934..42a8a785f718 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.qemuGuest;
 in
@@ -15,27 +13,24 @@ in
 
   options.services.qemuGuest = {
     enable = lib.mkEnableOption "the qemu guest agent";
-    package = mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
+    package = lib.mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
   };
 
-  config = mkIf cfg.enable (mkMerge [
-    {
-
-      services.udev.extraRules = ''
-        SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0", TAG+="systemd", ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"
-      '';
+  config = lib.mkIf cfg.enable {
+    services.udev.extraRules = ''
+      SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0", TAG+="systemd", ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"
+    '';
 
-      systemd.services.qemu-guest-agent = {
-        description = "Run the QEMU Guest Agent";
-        serviceConfig = {
-          ExecStart = "${cfg.package}/bin/qemu-ga --statedir /run/qemu-ga";
-          Restart = "always";
-          RestartSec = 0;
-          # Runtime directory and mode
-          RuntimeDirectory = "qemu-ga";
-          RuntimeDirectoryMode = "0755";
-        };
+    systemd.services.qemu-guest-agent = {
+      description = "Run the QEMU Guest Agent";
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/qemu-ga --statedir /run/qemu-ga";
+        Restart = "always";
+        RestartSec = 0;
+        # Runtime directory and mode
+        RuntimeDirectory = "qemu-ga";
+        RuntimeDirectoryMode = "0755";
       };
-    }
-  ]);
+    };
+  };
 }
