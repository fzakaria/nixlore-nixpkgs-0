From: "Jake Hillion" <jake@hillion.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntfy: remove redundant user creation
Date: Sat, 21 Feb 2026 15:13:54 +0000
Message-ID: <492803.patch.ff089f6c28ba@nixpkgs.nixlore.dev>
In-Reply-To: <492803@nixpkgs.nixlore.dev>
References: <492803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492803/commits/ff089f6c28ba309eed15b154b7c85673abc1d5d5
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ee1c6053fb6f set ntfy-sh to be a DynamicUser service, but there is
leftover static user creation that is now unused. Clean this up.
---
 nixos/modules/services/misc/ntfy-sh.nix | 37 +++++++++----------------
 1 file changed, 13 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 8e10576f54e4..48c050ec2d53 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -11,23 +11,24 @@ let
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "ntfy-sh"
+      "user"
+    ] "ntfy-sh is now a DynamicUser service, so a static user is no longer needed.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "ntfy-sh"
+      "group"
+    ] "ntfy-sh is now a DynamicUser service, so a static group is no longer needed.")
+  ];
+
   options.services.ntfy-sh = {
     enable = lib.mkEnableOption "[ntfy-sh](https://ntfy.sh), a push notification service";
 
     package = lib.mkPackageOption pkgs "ntfy-sh" { };
 
-    user = lib.mkOption {
-      default = "ntfy-sh";
-      type = lib.types.str;
-      description = "User the ntfy-sh server runs under.";
-    };
-
-    group = lib.mkOption {
-      default = "ntfy-sh";
-      type = lib.types.str;
-      description = "Primary group of ntfy-sh user.";
-    };
-
     settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
@@ -101,7 +102,6 @@ in
 
         serviceConfig = {
           ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
-          User = cfg.user;
           StateDirectory = "ntfy-sh";
 
           DynamicUser = true;
@@ -124,16 +124,5 @@ in
           EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         };
       };
-
-      users.groups = lib.optionalAttrs (cfg.group == "ntfy-sh") {
-        ntfy-sh = { };
-      };
-
-      users.users = lib.optionalAttrs (cfg.user == "ntfy-sh") {
-        ntfy-sh = {
-          isSystemUser = true;
-          group = cfg.group;
-        };
-      };
     };
 }
