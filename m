From: "Ron Yutkin" <ron@yutk.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] joycond: Add option to disable ClassicBondedOnly
Date: Sun, 22 Feb 2026 20:01:11 +0000
Message-ID: <493113.patch.ea10a78a39e3@nixpkgs.nixlore.dev>
In-Reply-To: <493113@nixpkgs.nixlore.dev>
References: <493113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493113/commits/ea10a78a39e3102f1347af51f9085cbdd2fef40a
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to pair Nintendo Switch controllers

See also: https://github.com/bluez/bluez/commit/25a471a83e02e1effb15d5a488b3f0085eaeb675
and https://www.reddit.com/r/linux_gaming/comments/1nyq19f/nintendo_switch_pro_controller_cant_connect_via/
---
 nixos/modules/services/hardware/joycond.nix | 28 ++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/joycond.nix b/nixos/modules/services/hardware/joycond.nix
index d38003604741..bfd95f62b228 100644
--- a/nixos/modules/services/hardware/joycond.nix
+++ b/nixos/modules/services/hardware/joycond.nix
@@ -9,9 +9,32 @@ let
 in
 {
   options.services.joycond = {
-    enable = lib.mkEnableOption "support for Nintendo Pro Controllers and Joycons";
+    enable = lib.mkEnableOption "support for Nintendo Pro Controllers and Joy-Con";
 
     package = lib.mkPackageOption pkgs "joycond" { };
+
+    fixBluetooth = lib.mkOption {
+      default = false;
+      defaultText = "false";
+      example = "true";
+      description = ''
+        Whether to fix pairing of Nintendo Switch controllers by setting
+        ClassicBondedOnly to false.
+
+        Leaving this option enabled could expose your machine to security
+        issues such as CVE-2023-45866. As such, the best practice is to
+        enable this option, pair your controllers and then disable this option.
+
+        Doing that may be impractical as if you ever pair your controller to a
+        different device you'll probably have to re-pair the controller to your
+        computer which will require you to toggle this option. A compromise
+        might be to only enable Bluetooth when you want to use it and you're
+        sure you're safe environment. If you have a desktop computer or simply
+        a computer that stays in a safe environment (e.g. your home) then you
+        can probably leave this option enabled.
+      '';
+      type = lib.types.bool;
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -23,5 +46,8 @@ in
 
     # Workaround for https://github.com/NixOS/nixpkgs/issues/81138
     systemd.services.joycond.wantedBy = [ "multi-user.target" ];
+
+    # Workaround for allowing Nintendo controllers to connect via Bluetooth
+    hardware.bluetooth.input.General.ClassicBondedOnly = lib.mkDefault (!cfg.fixBluetooth);
   };
 }
