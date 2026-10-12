From: "Lukas" <37246258+1H0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/audiobookshelf: support absolute dataDir
Date: Mon, 12 Oct 2026 21:23:03 +0000
Message-ID: <573381.patch.0a5c5f46b21f@nixpkgs.nixlore.dev>
In-Reply-To: <573381@nixpkgs.nixlore.dev>
References: <573381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573381/commits/0a5c5f46b21fc707422f5215e8a1c9d73243f1c3
X-GitHub-Login: 1H0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dataDir option now accepts absolute paths. Relative paths
continue to work and are interpreted as /var/lib/<name> for
backward compatibility.
---
 .../services/web-apps/audiobookshelf.nix       | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
index d72bdd95ad60..5a940db0cccb 100644
--- a/nixos/modules/services/web-apps/audiobookshelf.nix
+++ b/nixos/modules/services/web-apps/audiobookshelf.nix
@@ -9,6 +9,7 @@ with lib;
 
 let
   cfg = config.services.audiobookshelf;
+  dataDirAbs = if hasPrefix "/" cfg.dataDir then cfg.dataDir else "/var/lib/${cfg.dataDir}";
 in
 {
   options = {
@@ -18,8 +19,12 @@ in
       package = mkPackageOption pkgs "audiobookshelf" { };
 
       dataDir = mkOption {
-        description = "Path to Audiobookshelf config and metadata inside of /var/lib.";
-        default = "audiobookshelf";
+        description = ''
+          Path to Audiobookshelf config and metadata.
+
+          Relative paths are placed under /var/lib.
+        '';
+        default = "/var/lib/audiobookshelf";
         type = types.str;
       };
 
@@ -67,18 +72,21 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = cfg.dataDir;
-        WorkingDirectory = "/var/lib/${cfg.dataDir}";
+        WorkingDirectory = dataDirAbs;
         ExecStart = "${cfg.package}/bin/audiobookshelf --host ${cfg.host} --port ${toString cfg.port}";
         Restart = "on-failure";
       };
     };
 
+    systemd.tmpfiles.rules = [
+      "d ${dataDirAbs} 0750 ${cfg.user} ${cfg.group} - -"
+    ];
+
     users.users = mkIf (cfg.user == "audiobookshelf") {
       audiobookshelf = {
         isSystemUser = true;
         group = cfg.group;
-        home = "/var/lib/${cfg.dataDir}";
+        home = dataDirAbs;
       };
     };
 
