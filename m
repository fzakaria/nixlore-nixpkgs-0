From: "Jesse Galloway" <jgalloway@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (chrony) add user and group options to config
Date: Sun, 16 Nov 2025 13:44:57 +0000
Message-ID: <462235.patch.edf99ed40d73@nixpkgs.nixlore.dev>
In-Reply-To: <462235@nixpkgs.nixlore.dev>
References: <462235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462235/commits/edf99ed40d73ca13e04e0992a3b00dd06ba989a2
X-GitHub-Login: jsngalloway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/ntp/chrony.nix        | 38 +++++++++++++------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 2002f2eca8c6..033709dd611e 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -39,7 +39,7 @@ let
   chronyFlags = [
     "-n"
     "-u"
-    "chrony"
+    "${cfg.user}"
     "-f"
     "${configFile}"
   ]
@@ -161,6 +161,18 @@ in
         description = "Directory where chrony state is stored.";
       };
 
+      group = mkOption {
+        type = types.str;
+        default = "chrony";
+        description = "Group to run chronyd under.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "chrony";
+        description = "User to run chronyd under.";
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -187,13 +199,17 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ chronyPkg ];
 
-    users.groups.chrony.gid = config.ids.gids.chrony;
+    users.groups = lib.optionalAttrs (cfg.group == "chrony") {
+      chrony.gid = config.ids.gids.chrony;
+    };
 
-    users.users.chrony = {
-      uid = config.ids.uids.chrony;
-      group = "chrony";
-      description = "chrony daemon user";
-      home = stateDir;
+    users.users = lib.optionalAttrs (cfg.user == "chrony") {
+      chrony = {
+        uid = config.ids.uids.chrony;
+        group = cfg.group;
+        description = "chrony daemon user";
+        home = stateDir;
+      };
     };
 
     services.timesyncd.enable = mkForce false;
@@ -208,12 +224,12 @@ in
     };
 
     systemd.tmpfiles.rules = [
-      "d ${stateDir} 0750 chrony chrony - -"
-      "f ${driftFile} 0640 chrony chrony - -"
-      "f ${keyFile} 0640 chrony chrony - -"
+      "d ${stateDir} 0750 ${cfg.user} ${cfg.group} - -"
+      "f ${driftFile} 0640 ${cfg.user} ${cfg.group} - -"
+      "f ${keyFile} 0640 ${cfg.user} ${cfg.group} - -"
     ]
     ++ lib.optionals cfg.enableRTCTrimming [
-      "f ${rtcFile} 0640 chrony chrony - -"
+      "f ${rtcFile} 0640 ${cfg.user} ${cfg.group} - -"
     ];
 
     systemd.services.chronyd = {
