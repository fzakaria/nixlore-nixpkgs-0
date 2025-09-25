From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: fix dataDir option not being used
Date: Thu, 25 Sep 2025 19:09:13 +0000
Message-ID: <446122.patch.65c28b91e690@nixpkgs.nixlore.dev>
In-Reply-To: <446122@nixpkgs.nixlore.dev>
References: <446122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446122/commits/65c28b91e6904908d1d87de73fcb487a79af0a63
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dataDir option was defined but not actually used by the service.
The ExecStart command was hardcoded to use /var/lib/prowlarr instead
of the configured dataDir value. Also ensure bind mounts happen before
the service starts.

Fixes #445983
---
 nixos/modules/services/misc/servarr/prowlarr.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index 9682df2b161f..65daf3962d1f 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -13,32 +13,25 @@ in
   options = {
     services.prowlarr = {
       enable = lib.mkEnableOption "Prowlarr, an indexer manager/proxy for Torrent trackers and Usenet indexers";
-
       dataDir = lib.mkOption {
         type = lib.types.str;
         default = "/var/lib/prowlarr";
         description = ''
           The directory where Prowlarr stores its data files.
-
           Note: A bind mount will be used to mount the directory at the expected location
           if a different value than `/var/lib/prowlarr` is used.
         '';
       };
-
       package = lib.mkPackageOption pkgs "prowlarr" { };
-
       openFirewall = lib.mkOption {
         type = lib.types.bool;
         default = false;
         description = "Open ports in the firewall for the Prowlarr web interface.";
       };
-
       settings = servarr.mkServarrSettingsOptions "prowlarr" 9696;
-
       environmentFiles = servarr.mkServarrEnvironmentFiles "prowlarr";
     };
   };
-
   config = lib.mkIf cfg.enable {
     systemd = {
       services.prowlarr = {
@@ -48,31 +41,28 @@ in
         environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
           HOME = "/var/empty";
         };
-
         serviceConfig = {
           Type = "simple";
           DynamicUser = true;
           StateDirectory = "prowlarr";
           EnvironmentFile = cfg.environmentFiles;
-          ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
+          ExecStart = "${lib.getExe cfg.package} -nobrowser -data=${cfg.dataDir}";
           Restart = "on-failure";
         };
       };
-
       tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
         user = "root";
         group = "root";
         mode = "0700";
       };
-
       mounts = lib.optional isCustomDataDir {
         what = cfg.dataDir;
         where = "/var/lib/private/prowlarr";
         options = "bind";
         wantedBy = [ "local-fs.target" ];
+        before = [ "prowlarr.service" ];
       };
     };
-
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.settings.server.port ];
     };
