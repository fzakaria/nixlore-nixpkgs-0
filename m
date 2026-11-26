From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/oxidized: reload on config changes
Date: Thu, 26 Nov 2026 15:01:27 +0000
Message-ID: <593676.patch.533b56ad7517@nixpkgs.nixlore.dev>
In-Reply-To: <593676@nixpkgs.nixlore.dev>
References: <593676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593676/commits/533b56ad751792aacb7390c310b55732386e8c77
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/oxidized.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index 35c3e2d3070f..d6c9496b48c5 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -20,6 +20,9 @@ let
         # unquote Ruby YAML tags into YAML scalars
         sed -i -E "s/'(!ruby\/[^']*)'/\1/g" "$out"
       '';
+
+  configFile =
+    if cfg.settings != null then toYamlFile "oxidized.yaml" cfg.settings else cfg.configFile;
 in
 {
   options.services.oxidized = {
@@ -171,8 +174,7 @@ in
       isSystemUser = true;
     };
 
-    environment.etc."oxidized/config".source =
-      if cfg.settings != null then toYamlFile "oxidized.yaml" cfg.settings else cfg.configFile;
+    environment.etc."oxidized/config".source = configFile;
 
     systemd.tmpfiles.settings."10-oxidized" = {
       "${cfg.dataDir}" = {
@@ -223,9 +225,18 @@ in
     systemd.services.oxidized = {
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      reloadTriggers = [
+        configFile
+      ]
+      ++ lib.optionals (cfg.userConfigFile != null) [ cfg.userConfigFile ];
 
       serviceConfig = {
         ExecStart = lib.getExe cfg.package;
+        ExecReload = toString [
+          "${lib.getExe' pkgs.util-linux "kill"}"
+          "-HUP"
+          "$MAINPID"
+        ];
         User = cfg.user;
         Group = cfg.group;
         UMask = "0077";
