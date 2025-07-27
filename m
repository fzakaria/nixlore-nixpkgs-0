From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meshcentral: support defining secret values
Date: Sun, 27 Jul 2025 15:13:18 +0000
Message-ID: <428865.patch.295bbc2988c0@nixpkgs.nixlore.dev>
In-Reply-To: <428865@nixpkgs.nixlore.dev>
References: <428865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428865/commits/295bbc2988c0dbc396515f6efde1dd97e158885f
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/meshcentral.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/admin/meshcentral.nix b/nixos/modules/services/admin/meshcentral.nix
index 6d8be447645d..d4a30596e1b8 100644
--- a/nixos/modules/services/admin/meshcentral.nix
+++ b/nixos/modules/services/admin/meshcentral.nix
@@ -2,12 +2,12 @@
   config,
   pkgs,
   lib,
+  utils,
   ...
 }:
 let
   cfg = config.services.meshcentral;
   configFormat = pkgs.formats.json { };
-  configFile = configFormat.generate "meshcentral-config.json" cfg.settings;
 in
 with lib;
 {
@@ -22,6 +22,10 @@ with lib;
         - [simple sample configuration](https://github.com/Ylianst/MeshCentral/blob/master/sample-config.json)
         - [complex sample configuration](https://github.com/Ylianst/MeshCentral/blob/master/sample-config-advanced.json)
         - [Old homepage with documentation link](https://www.meshcommander.com/meshcentral2)
+
+        Options containing secret data should be set to an attribute set
+        containing the attribute `_secret` - a string pointing to a file
+        containing the value the option should be set to.
       '';
       type = types.submodule {
         freeformType = configFormat.type;
@@ -43,10 +47,16 @@ with lib;
     systemd.services.meshcentral = {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/meshcentral --datapath /var/lib/meshcentral --configfile ${configFile}";
+        # Run ExecStartPre as root to ensure access to secret files given dynamic user is turned on
+        ExecStartPre = "+${pkgs.writeShellScript "meshcentral-pre-start" (utils.genJqSecretsReplacementSnippet cfg.settings "/run/meshcentral/config.json")}";
+        ExecStart = "${cfg.package}/bin/meshcentral --datapath /var/lib/meshcentral --configfile /run/meshcentral/config.json";
         DynamicUser = true;
         StateDirectory = "meshcentral";
+        StateDirectoryMode = "0700";
         CacheDirectory = "meshcentral";
+        CacheDirectoryMode = "0700";
+        RuntimeDirectory = "meshcentral";
+        RuntimeDirectoryMode = "0700";
       };
     };
   };
