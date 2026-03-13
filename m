From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vikunja: add user/group, allow secret management
Date: Fri, 13 Mar 2026 07:18:04 +0000
Message-ID: <499488.patch.249bb9fd0e4d@nixpkgs.nixlore.dev>
In-Reply-To: <499488@nixpkgs.nixlore.dev>
References: <499488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499488/commits/249bb9fd0e4d05b6b76fba91bf3acf69950506a7
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/vikunja.nix | 33 ++++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index f4935990d2fe..d4ae02f8f960 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -4,9 +4,7 @@
   config,
   ...
 }:
-
 with lib;
-
 let
   cfg = config.services.vikunja;
   format = pkgs.formats.yaml { };
@@ -55,7 +53,16 @@ in
       default = 3456;
       description = "The TCP port exposed by the API.";
     };
-
+    user = mkOption {
+      type = types.str;
+      default = "vikunja";
+      description = "The user vikunja should run as.";
+    };
+    group = mkOption {
+      type = types.str;
+      default = "vikunja";
+      description = "The group vikunja should run as.";
+    };
     settings = mkOption {
       type = format.type;
       default = { };
@@ -131,7 +138,8 @@ in
 
       serviceConfig = {
         Type = "simple";
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
         StateDirectory = "vikunja";
         ExecStart = "${cfg.package}/bin/vikunja";
         Restart = "always";
@@ -144,5 +152,22 @@ in
     environment.systemPackages = [
       cfg.package # for admin `vikunja` CLI
     ];
+
+    users = {
+      users = mkIf (cfg.user == "vikunja") {
+        vikunja = {
+          name = "vikunja";
+          group = cfg.group;
+          isSystemUser = true;
+        };
+      };
+      groups = mkIf (cfg.group == "vikunja") { vikunja = { }; };
+    };
+
+    systemd.tmpfiles.settings.vikunja."/var/lib/vikunja".d = {
+      user = cfg.user;
+      group = cfg.group;
+      mode = "0750";
+    };
   };
 }
