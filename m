From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/stalwart: add guards
Date: Tue, 20 Jan 2026 00:43:32 +0000
Message-ID: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815/commits/12c3b561df35251ba9c043d0ab34b4f4202babbf
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* if `cfg.user` or `cfg.group` are set, can safely assume operator will
  take care of creating the user/group
* add fallback guard for `SyslogIdentifier`

Related to:
 https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2751960797
 https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2751961935
---
 nixos/modules/services/mail/stalwart.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index c3f0753276e3..4719f9ccb730 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -10,6 +10,7 @@ let
   configFile = configFormat.generate "stalwart.toml" cfg.settings;
   useLegacyStorage = lib.versionOlder config.system.stateVersion "24.11";
   useLegacyDefault = lib.versionOlder config.system.stateVersion "26.05";
+  default = if useLegacyDefault then "stalwart-mail" else "stalwart";
 
   parsePorts =
     listeners:
@@ -62,7 +63,7 @@ in
 
     user = lib.mkOption {
       type = lib.types.str;
-      default = if useLegacyDefault then "stalwart-mail" else "stalwart";
+      inherit default;
       description = ''
         User ownership of service
       '';
@@ -70,7 +71,7 @@ in
 
     group = lib.mkOption {
       type = lib.types.str;
-      default = if useLegacyDefault then "stalwart-mail" else "stalwart";
+      inherit default;
       description = ''
         Group ownership of service
       '';
@@ -154,7 +155,7 @@ in
           );
         in
         {
-          path = if useLegacyDefault then "/var/cache/stalwart-mail" else "/var/cache/stalwart";
+          path = "/var/cache/${default}";
           resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
         };
     };
@@ -164,10 +165,10 @@ in
     # service is restarted on a potentially large number of files.
     # That would cause unnecessary and unwanted delays.
     users = {
-      groups = {
+      groups = lib.mkIf (cfg.group == default) {
         ${cfg.group} = { };
       };
-      users = {
+      users = lib.mkIf (cfg.user == default) {
         ${cfg.user} = {
           isSystemUser = true;
           inherit (cfg) group;
@@ -196,7 +197,7 @@ in
           KillSignal = "SIGINT";
           Restart = "on-failure";
           RestartSec = 5;
-          SyslogIdentifier = "stalwart";
+          SyslogIdentifier = default;
 
           ExecStartPre =
             if useLegacyStorage then
@@ -216,8 +217,8 @@ in
           ReadWritePaths = [
             cfg.dataDir
           ];
-          CacheDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
-          StateDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
+          CacheDirectory = default;
+          StateDirectory = default;
 
           # Upstream uses "stalwart" as the username since 0.12.0
           User = cfg.user;
