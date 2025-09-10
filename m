From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/syncthing: don't override existing devices or folders unless asked
Date: Wed, 10 Sep 2025 16:41:20 +0000
Message-ID: <441818.patch.1f18a119a28b@nixpkgs.nixlore.dev>
In-Reply-To: <441818@nixpkgs.nixlore.dev>
References: <441818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441818/commits/1f18a119a28bd1f75b1c63ae8745a588120008eb
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into this issue where `overrideFolders` is false, but
existing folders get overridden anyway because they get re-created on
startup which resets any prior config done through the GUI.

This changeset updates the `syncthing-init` service so that existing
devices or folders are first queried through the API, and if
overrideFolders (or overrideDevices) is false, then only missing folders
or devices are created and existing entries are left unmodified.
---
 .../modules/services/networking/syncthing.nix | 77 ++++++++++++-------
 1 file changed, 51 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 17b86a41fdf7..2d3a78ceade3 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -121,14 +121,14 @@ let
         {
           # The attributes below are the only ones that are different for devices /
           # folders.
-          devs = {
+          device = {
             new_conf_IDs = map (v: v.id) devices;
             GET_IdAttrName = "deviceID";
             override = cfg.overrideDevices;
             conf = devices;
             baseAddress = curlAddressArgs "/rest/config/devices";
           };
-          dirs = {
+          folder = {
             new_conf_IDs = map (v: v.id) folders;
             GET_IdAttrName = "id";
             override = cfg.overrideFolders;
@@ -142,9 +142,19 @@ let
           # identical to both folders and devices.
           (mapAttrs (
             conf_type: s:
+            ''
+              declare -A existing_${conf_type}_ids
+              # work around expansion issues by building an array first and then
+              # always going through a variable for keys instead of immediate values:
+              declare -a array
+              eval "array=($(curl -X GET ${s.baseAddress} | ${jq} --raw-output '.[].${s.GET_IdAttrName} | @sh'))"
+              for id in "''${array[@]}"; do
+                existing_${conf_type}_ids["$id"]=1;
+              done
+            ''
             # We iterate the `conf` list now, and run a curl -X POST command for each, that
             # should update that device/folder only.
-            lib.pipe s.conf [
+            + lib.pipe s.conf [
               # Quoting https://docs.syncthing.net/rest/config.html:
               #
               # > PUT takes an array and POST a single object. In both cases if a
@@ -165,9 +175,10 @@ let
                   };
                   injectSecretsJqCmd =
                     {
-                      # There are no secrets in `devs`, so no massaging needed.
-                      "devs" = "${jq} .";
-                      "dirs" =
+                      # There are no secrets in devices, so no massaging needed
+                      # when `conf_type` is "device".
+                      device = "${jq} .";
+                      folder =
                         let
                           folder = new_cfg;
                           devicesWithSecrets = lib.pipe folder.devices [
@@ -224,34 +235,48 @@ let
                         }";
                     }
                     .${conf_type};
+                  createItem = "${injectSecretsJqCmd} ${jsonPreSecretsFile} | curl --json @- -X POST ${s.baseAddress}";
                 in
-                ''
-                  ${injectSecretsJqCmd} ${jsonPreSecretsFile} | curl --json @- -X POST ${s.baseAddress}
-                ''
-                /*
-                  Check if we are configuring a folder which has ignore patterns.
-                  If it does, write the ignore patterns to the rest API.
-                */
+                (
+                  if s.override then
+                    ''
+                      printf "Overriding ${conf_type}: ${new_cfg.id}\n"
+                      ${createItem}
+                    ''
+                  else
+                    ''
+                      cfg_id=${lib.escapeShellArg new_cfg.id}
+                      if [[ ! -v existing_${conf_type}_ids["$cfg_id"] ]]; then
+                        printf "Creating ${conf_type}: %s\n" "$cfg_id"
+                        ${createItem}
+                      else
+                        printf "Not overriding ${conf_type}: %s already exists in Syncthing\n" "$cfg_id"
+                      fi
+                    ''
+                )
                 + lib.optionalString ((conf_type == "dirs") && (new_cfg.ignorePatterns != null)) ''
                   curl -d '{"ignore": ${builtins.toJSON new_cfg.ignorePatterns}}' -X POST ${s.ignoreAddress}?folder=${new_cfg.id}
                 ''
               ))
               (lib.concatStringsSep "\n")
             ]
-            /*
-              If we need to override devices/folders, we iterate all currently configured
-              IDs, via another `curl -X GET`, and we delete all IDs that are not part of
-              the Nix configured list of IDs
-            */
+            # If we need to override devices/folders, we iterate all currently
+            # configured IDs, and delete all IDs that are not part of the Nix
+            # configured list of IDs.
             + lib.optionalString s.override ''
-              stale_${conf_type}_ids="$(curl -X GET ${s.baseAddress} | ${jq} \
-                --argjson new_ids ${lib.escapeShellArg (builtins.toJSON s.new_conf_IDs)} \
-                --raw-output \
-                '[.[].${s.GET_IdAttrName}] - $new_ids | .[]'
-              )"
-              for id in ''${stale_${conf_type}_ids}; do
-                >&2 echo "Deleting stale device: $id"
-                curl -X DELETE ${s.baseAddress}/$id
+              declare -A new_${conf_type}_ids
+              # work around expansion issues by building an array first and then
+              # always going through a variable for keys instead of immediate values:
+              declare -a array
+              array=(${lib.escapeShellArgs s.new_conf_IDs})
+              for id in "''${array[@]}"; do
+                new_${conf_type}_ids["$id"]=1;
+              done
+              for existing_id in "''${!existing_${conf_type}_ids[@]}"; do
+                if [[ ! -v new_${conf_type}_ids["$existing_id"] ]]; then
+                  printf "Deleting stale ${conf_type}: %s\n" "$existing_id"
+                  curl -X DELETE ${s.baseAddress}/"$existing_id"
+                fi
               done
             ''
           ))
