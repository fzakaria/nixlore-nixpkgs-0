From: "James Baker" <j.baker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fancontrol: lockdown systemd module
Date: Sun, 31 Aug 2025 01:04:11 +0000
Message-ID: <438772.patch.8f3726642f4e@nixpkgs.nixlore.dev>
In-Reply-To: <438772@nixpkgs.nixlore.dev>
References: <438772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438772/commits/8f3726642f4ed35cbcb90a412a854788045def2f
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it interacts with the hwmon subsystem in sysfs, fancontrol
seemingly must be executed as root. However, right now it has all the
other permissions of root, which means that any upstream security
issues, bugs, etc have a very large blast radius; this doesn't follow
the principle of least privilege.

This PR adds systemd hardening; reducing most kernel access, removing
all capabilities, removing privileged fs access, stripping out most
write access, removing network access, etc.

Basically, taking this service from roughly being able to do anything,
to being able to do only what it requires.
---
 .../modules/services/hardware/fancontrol.nix  | 52 ++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index 882eea001b39..c04172d9c3ff 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -32,7 +32,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-
     systemd.services.fancontrol = {
       documentation = [ "man:fancontrol(8)" ];
       description = "software fan control";
@@ -42,6 +41,57 @@ in
       serviceConfig = {
         Restart = "on-failure";
         ExecStart = "${lib.getExe' pkgs.lm_sensors "fancontrol"} ${configFile}";
+
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+
+        PrivateDevices = true;
+        PrivateNetwork = true;
+        PrivateTmp = true;
+
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectProc = "noaccess";
+        ProtectSystem = "strict";
+
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+
+        DeviceAllow = "";
+        DevicePolicy = "closed";
+        ReadWritePaths = [
+          "/sys/class/hwmon"
+        ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RemoveIPC = true;
+        SystemCallArchitectures = "native";
+        IPAddressDeny = "any";
+        UMask = "0077";
+        RestrictAddressFamilies = "none";
+        SystemCallFilter = [
+          "@system-service"
+          (lib.concatStringsSep " " [
+            "~"
+            "@clock"
+            "@cpu-emulation"
+            "@debug"
+            "@keyring"
+            "@module"
+            "@mount"
+            "@obsolete"
+            "@privileged"
+            "@raw-io"
+            "@reboot"
+            "@resources"
+            "@swap"
+          ])
+        ];
       };
     };
 
