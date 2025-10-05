From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: optimize syncthing-init.service
Date: Sun, 05 Oct 2025 13:12:40 +0000
Message-ID: <448845.patch.28406f7701d5@nixpkgs.nixlore.dev>
In-Reply-To: <448845@nixpkgs.nixlore.dev>
References: <448845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448845/commits/28406f7701d526b2bc9a4425e14c6c2f84e19c9f
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index c3baf59db455..da4c532d7ee9 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -76,21 +76,20 @@ let
     ''
       set -efu
 
-      # be careful not to leak secrets in the filesystem or in process listings
-      umask 0077
-
       curl() {
-          # get the api key by parsing the config.xml
-          while
-              ! ${pkgs.libxml2}/bin/xmllint \
-                  --xpath 'string(configuration/gui/apikey)' \
-                  ${cfg.configDir}/config.xml \
-                  >"$RUNTIME_DIRECTORY/api_key"
-          do sleep 1; done
-          (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
-          ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
-              --retry 1000 --retry-delay 1 --retry-all-errors \
-              "$@"
+        # get the api key by parsing the config.xml
+        until ST_API_KEY="$(${pkgs.libxml2}/bin/xmllint \
+          --xpath 'string(configuration/gui/apikey)' \
+          ${cfg.configDir}/config.xml)" \
+          && [ -n "$ST_API_KEY" ]; do
+          sleep 1
+        done
+
+        ${pkgs.curl}/bin/curl --fail-with-body -sSLk \
+          -H @<(printf 'X-API-Key: %s\n' "$ST_API_KEY") \
+          --retry 60 --retry-delay 1 \
+          --retry-connrefused --retry-all-errors \
+          "$@"
       }
     ''
     +
@@ -246,7 +245,7 @@ let
           "guiPasswordFile"
         ])
         (map (subOption: ''
-          curl -X PUT -d ${
+          curl -X PUT --json ${
             lib.escapeShellArg (builtins.toJSON cleanedConfig.${subOption})
           } ${curlAddressArgs "/rest/config/${subOption}"}
         ''))
@@ -255,8 +254,11 @@ let
     +
       # Now we hash the contents of guiPasswordFile and use the result to update the gui password
       (lib.optionalString (cfg.guiPasswordFile != null) ''
-        ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" > "$RUNTIME_DIRECTORY/password_bcrypt"
-        curl -X PATCH --variable "pw_bcrypt@$RUNTIME_DIRECTORY/password_bcrypt" --expand-json '{ "password": "{{pw_bcrypt}}" }' ${curlAddressArgs "/rest/config/gui"}
+        pw_bcrypt="$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}")"
+        curl -X PATCH \
+          --variable pw_bcrypt@<(printf %s "$pw_bcrypt") \
+          --expand-json '{ "password": "{{pw_bcrypt}}" }' \
+          ${curlAddressArgs "/rest/config/gui"}
       '')
     + ''
       # restart Syncthing if required
@@ -954,14 +956,13 @@ in
       };
       syncthing-init = mkIf (cleanedConfig != { }) {
         description = "Syncthing configuration updater";
-        requisite = [ "syncthing.service" ];
+        wantedBy = [ "syncthing.service" ];
+        partOf = [ "syncthing.service" ];
         after = [ "syncthing.service" ];
-        wantedBy = [ "multi-user.target" ];
 
         serviceConfig = {
           User = cfg.user;
           RemainAfterExit = true;
-          RuntimeDirectory = "syncthing-init";
           Type = "oneshot";
           ExecStart = updateConfig;
         };
