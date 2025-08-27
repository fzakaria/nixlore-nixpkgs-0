From: "Eli Ribble" <eli@theribbles.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glitchtip: Make working directory configurable, and writable
Date: Wed, 27 Aug 2025 18:14:05 +0000
Message-ID: <437607.patch.928fe6e4d2ec@nixpkgs.nixlore.dev>
In-Reply-To: <437607@nixpkgs.nixlore.dev>
References: <437607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437607/commits/928fe6e4d2ecd3a1e56e4d7cd0d3863692799518
X-GitHub-Login: EliRibble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change the glitchtip service has a working directory that
is within the nix store and is therefore read-only. This breaks the
ability to upload files to glitchtip, including symbol files, when using
the default local file store.

This removes the home directory from the glitchtip user because without
doing so the cp command will nest a "glitchtip" directory inside the
home directory. The home directory isn't necessary anyway - it was
always empty and not used as a working directory.
---
 nixos/modules/services/web-apps/glitchtip.nix | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
index 0ade0025062e..0534ffb3022b 100644
--- a/nixos/modules/services/web-apps/glitchtip.nix
+++ b/nixos/modules/services/web-apps/glitchtip.nix
@@ -58,6 +58,12 @@ in
         default = 8000;
       };
 
+      workingDirectory = lib.mkOption {
+        type = lib.types.str;
+        description = "The working directory for the GlitchTip services. It will receive user upload data when using the default local filesystem storage.";
+        default = "/var/lib/glitchtip";
+      };
+
       settings = lib.mkOption {
         description = ''
           Configuration of GlitchTip. See <https://glitchtip.com/documentation/install#configuration> for more information.
@@ -170,9 +176,11 @@ in
           wantedBy = [ "multi-user.target" ];
 
           wants = [ "network-online.target" ];
-          requires =
-            lib.optional cfg.database.createLocally "postgresql.target"
-            ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
+          requires = [
+            "glitchtip-setup.service"
+          ]
+          ++ lib.optional cfg.database.createLocally "postgresql.target"
+          ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
           after = [
             "network-online.target"
           ]
@@ -188,7 +196,7 @@ in
           RuntimeDirectory = "glitchtip";
           StateDirectory = "glitchtip";
           EnvironmentFile = cfg.environmentFiles;
-          WorkingDirectory = "${pkg}/lib/glitchtip";
+          WorkingDirectory = cfg.workingDirectory;
 
           # hardening
           AmbientCapabilities = "";
@@ -242,6 +250,16 @@ in
           };
         };
 
+        glitchtip-setup = {
+          description = "Setup GlitchTip working directory";
+          serviceConfig = {
+            Type = "simple";
+            ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} -pur ${pkg}/lib/glitchtip ${cfg.workingDirectory}";
+            ExecStart = "/run/current-system/sw/bin/chown -R glitchtip: ${cfg.workingDirectory}";
+            Restart = "on-abort";
+          };
+        };
+
         glitchtip-worker = commonService // {
           description = "GlitchTip Job Runner";
 
@@ -271,7 +289,6 @@ in
 
     users.users = lib.mkIf (cfg.user == "glitchtip") {
       glitchtip = {
-        home = "/var/lib/glitchtip";
         group = cfg.group;
         extraGroups = lib.optionals cfg.redis.createLocally [ "redis-glitchtip" ];
         isSystemUser = true;
