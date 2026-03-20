From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add motd files and directories options
Date: Fri, 20 Mar 2026 06:24:01 +0000
Message-ID: <501536.patch.53542d39336d@nixpkgs.nixlore.dev>
In-Reply-To: <501536@nixpkgs.nixlore.dev>
References: <501536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501536/commits/53542d39336de5ade5f45fdb44d824fe13071d66
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames `showMotd` to `motd.enable` and adds `motd.files` and
`motd.directories` for `pam_motd` to allow setting a list of
files/directories to search per-service instead of always being
hardcoded to `users.motd`/`users.motdFile`
---
 nixos/modules/programs/rust-motd.nix          |  2 +-
 nixos/modules/programs/shadow.nix             |  2 +-
 nixos/modules/security/pam.nix                | 53 ++++++++++++++++---
 .../modules/services/networking/ssh/sshd.nix  |  2 +-
 4 files changed, 50 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
index 40ff445a2f5e..0d1b029ca339 100644
--- a/nixos/modules/programs/rust-motd.nix
+++ b/nixos/modules/programs/rust-motd.nix
@@ -151,7 +151,7 @@ in
       timerConfig.OnCalendar = cfg.refreshInterval;
     };
 
-    security.pam.services.sshd.showMotd = lib.mkIf cfg.enableMotdInSSHD true;
+    security.pam.services.sshd.motd.enable = lib.mkIf cfg.enableMotdInSSHD true;
     users.motdFile = lib.mkIf cfg.enableMotdInSSHD "/var/lib/rust-motd/motd";
 
     programs.rust-motd.settings.global.show_legacy_warning = false;
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index d6d48af0f877..996866861148 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -253,7 +253,7 @@ in
         login = {
           startSession = true;
           allowNullPassword = true;
-          showMotd = true;
+          motd.enable = true;
           updateWtmp = true;
         };
         chpasswd.rootOK = true;
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 9f5ad83e0746..5bc0a2296f98 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -135,6 +135,7 @@ let
 
       imports = [
         (lib.mkRenamedOptionModule [ "enableKwallet" ] [ "kwallet" "enable" ])
+        (lib.mkRenamedOptionModule [ "showMotd" ] [ "motd" "enable" ])
       ];
 
       options = {
@@ -521,10 +522,49 @@ let
           '';
         };
 
-        showMotd = lib.mkOption {
-          default = false;
-          type = lib.types.bool;
-          description = "Whether to show the message of the day.";
+        motd = {
+          enable = lib.mkOption {
+            default = false;
+            type = lib.types.bool;
+            description = "Whether to show the message of the day.";
+          };
+
+          files = lib.mkOption {
+            default = [ (lib.defaultTo "/etc/motd" motd) ];
+            defaultText = lib.literalMD ''
+              `users.motd` or `users.motdFile` if defined, otherwise `"/etc/motd"`
+            '';
+            type = lib.types.listOf lib.types.path;
+            example = [
+              "/run/motd"
+              "/etc/motd"
+            ];
+            description = ''
+              List of files to try when showing the message of the day. Each
+              file will be tried in order (from first to last), and only the
+              first file that was read successfully will be shown.
+            '';
+          };
+
+          directories = lib.mkOption {
+            default = [ "/etc/motd.d" ];
+            type = lib.types.listOf lib.types.path;
+            example = [
+              "/run/motd.d"
+              "/etc/motd.d"
+            ];
+            description = ''
+              List of directories that contain message of the day snippets that
+              will be shown after the main message of the day.
+
+              Files are read in lexicographic order by name. Moreover, the
+              files are filtered by reading them with the credentials of the
+              target user authenticating on the system.
+
+              Files in directories that appear earlier in the list override
+              files with the same name in directories later in the list.
+            '';
+          };
         };
 
         makeHomeDir = lib.mkOption {
@@ -1461,11 +1501,12 @@ let
               }
               {
                 name = "motd";
-                enable = cfg.showMotd && (config.users.motd != "" || config.users.motdFile != null);
+                enable = cfg.motd.enable;
                 control = "optional";
                 modulePath = "${package}/lib/security/pam_motd.so";
                 settings = {
-                  inherit motd;
+                  motd = lib.concatStringsSep ":" cfg.motd.files;
+                  motd_dir = lib.concatStringsSep ":" cfg.motd.directories;
                 };
               }
               {
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index b87e5ccad65f..19733afa623f 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -816,7 +816,7 @@ in
 
       security.pam.services.sshd = lib.mkIf (cfg.settings.UsePAM == true) {
         startSession = true;
-        showMotd = true;
+        motd.enable = true;
         unixAuth = if cfg.settings.PasswordAuthentication == true then true else false;
       };
 
