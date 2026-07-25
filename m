From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/routinator: Add support for reloading
Date: Sat, 25 Jul 2026 12:00:39 +0000
Message-ID: <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
In-Reply-To: <545583@nixpkgs.nixlore.dev>
References: <545583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545583/commits/98d62bf6fbd0401b7f18c38ae4076be0f9641327
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Routinator reloads the configuration when sending SIGUSR1 to it.

This commit adds support for this by storing the configuration in
/etc/routinator/routinator.conf instead while adding a systemd
reload trigger for it.
---
 nixos/modules/services/networking/routinator.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
index 22b3c4aafd86..85d12745c733 100644
--- a/nixos/modules/services/networking/routinator.nix
+++ b/nixos/modules/services/networking/routinator.nix
@@ -19,6 +19,9 @@ let
   inherit (utils) escapeSystemdExecArgs;
   cfg = config.services.routinator;
   settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "routinator.conf" (
+    filterAttrsRecursive (n: v: v != null) cfg.settings
+  );
 in
 {
   options.services.routinator = {
@@ -137,19 +140,20 @@ in
   };
 
   config = mkIf cfg.enable {
+    environment.etc."routinator/routinator.conf".source = configFile;
+
     systemd.services.routinator = {
       description = "Routinator 3000 is free, open-source RPKI Relying Party software made by NLnet Labs.";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      reloadTriggers = [ configFile ];
       path = with pkgs; [ rsync ];
       serviceConfig = {
         Type = "exec";
         ExecStart = escapeSystemdExecArgs (
           [
             (getExe cfg.package)
-            "--config=${
-              settingsFormat.generate "routinator.conf" (filterAttrsRecursive (n: v: v != null) cfg.settings)
-            }"
+            "--config=/etc/routinator/routinator.conf"
           ]
           ++ cfg.extraArgs
           ++ [
@@ -157,6 +161,7 @@ in
           ]
           ++ cfg.extraServerArgs
         );
+        ExecReload = "${pkgs.coreutils}/bin/kill -s USR1 $MAINPID";
         Restart = "on-failure";
         CapabilityBoundingSet = [ "" ];
         DynamicUser = true;
