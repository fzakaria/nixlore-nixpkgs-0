From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/services.qemuGuest: add settings option
Date: Fri, 13 Nov 2026 15:22:04 +0000
Message-ID: <587724.patch.cf0378f795a3@nixpkgs.nixlore.dev>
In-Reply-To: <587724@nixpkgs.nixlore.dev>
References: <587724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587724/commits/cf0378f795a33671eb76f376d0ff70dc12089c80
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/qemu-guest-agent.nix       | 60 ++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index 42a8a785f718..d24152d23791 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -7,6 +7,24 @@
 
 let
   cfg = config.services.qemuGuest;
+
+  mkQemuGuestAgentConf = lib.generators.toINI {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString =
+        value:
+        if lib.isBool value then
+          if value then "1" else "0"
+        else if lib.isList value then
+          lib.concatStringsSep "," value
+        else if lib.isString value then
+          value
+        else
+          # this case should catched by the module system already
+          throw "Unsupported type ${lib.typeOf value} in qemu guest agent config.";
+    } "=";
+  };
+
+  confFile = pkgs.writeText "qemu-ga.conf" (mkQemuGuestAgentConf cfg.settings);
 in
 {
   meta.maintainers = [ lib.maintainers.quantenzitrone ];
@@ -14,9 +32,49 @@ in
   options.services.qemuGuest = {
     enable = lib.mkEnableOption "the qemu guest agent";
     package = lib.mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
+    settings = lib.mkOption {
+      description = ''
+        Settings for the qemu guest agent.
+        Refer to the qemu-ga(8) manpage for the list of available settings.
+      '';
+      type =
+        with lib.types;
+        attrsOf (
+          attrsOf (oneOf [
+            bool
+            str
+            (listOf str)
+            # these are all the types of currently available settings
+          ])
+        );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          general = {
+            # tight whitelist only allowing graceful shutdowns and usage information
+            # from https://lowendtalk.com/discussion/220023/neutralizing-the-security-risk-of-qemu-guest-agent-without-removing-it
+            allow-rpcs = [
+              "guest-sync-delimited"
+              "guest-sync"
+              "guest-ping"
+              "guest-info"
+              "guest-shutdown"
+              "guest-get-disks"
+              "guest-get-host-name"
+              "guest-get-osinfo"
+              "guest-get-diskstats"
+              "guest-get-cpustats"
+              "guest-get-load"
+            ];
+          };
+        }
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
+    services.qemuGuest.settings.general.statedir = lib.mkDefault "/run/qemu-ga";
+
     services.udev.extraRules = ''
       SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0", TAG+="systemd", ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"
     '';
@@ -24,7 +82,7 @@ in
     systemd.services.qemu-guest-agent = {
       description = "Run the QEMU Guest Agent";
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/qemu-ga --statedir /run/qemu-ga";
+        ExecStart = "${cfg.package}/bin/qemu-ga --config ${confFile}";
         Restart = "always";
         RestartSec = 0;
         # Runtime directory and mode
