From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixosTests.syncthing*: use pkgs in test environment
Date: Tue, 29 Sep 2026 12:45:08 +0000
Message-ID: <568245.patch.1b2b8464d541@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/1b2b8464d5412f31fae1b76d6a3b287c6edd3f1b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When defining the NixOS test VMs and containers used for Syncthing NixOS
tests, have `pkgs` passed as a module argument to the VM/container
definition module, rather than inherited from the host environment, to
avoid tests failing due to (say) the host being Darwin and therefore
having very different executables to the emulated NixOS test
environments.

This is mostly a trivial change, although it required some more
refactoring for syncthing-many-devices, as that test dynamically builds
a slightly complicated test script run on the host controller but
running commands inside the guests.
---
 nixos/tests/syncthing/guiPassword.nix     |   4 +-
 nixos/tests/syncthing/guiPasswordFile.nix |   4 +-
 nixos/tests/syncthing/main.nix            |   2 +-
 nixos/tests/syncthing/many-devices.nix    | 103 ++++++++++++----------
 nixos/tests/syncthing/relay.nix           |   2 +-
 5 files changed, 62 insertions(+), 53 deletions(-)

diff --git a/nixos/tests/syncthing/guiPassword.nix b/nixos/tests/syncthing/guiPassword.nix
index ab802b68f6c0..7356499f661d 100644
--- a/nixos/tests/syncthing/guiPassword.nix
+++ b/nixos/tests/syncthing/guiPassword.nix
@@ -1,10 +1,10 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "syncthing-guiPassword";
   meta.maintainers = with lib.maintainers; [ nullcube ];
   enableOCR = true;
 
-  nodes.machine = {
+  nodes.machine = { pkgs, ... }: {
     imports = [ ../common/x11.nix ];
     environment.systemPackages = with pkgs; [
       syncthing
diff --git a/nixos/tests/syncthing/guiPasswordFile.nix b/nixos/tests/syncthing/guiPasswordFile.nix
index b275e2c70fea..4bb2f387dad7 100644
--- a/nixos/tests/syncthing/guiPasswordFile.nix
+++ b/nixos/tests/syncthing/guiPasswordFile.nix
@@ -1,10 +1,10 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "syncthing-guiPasswordFile";
   meta.maintainers = with lib.maintainers; [ nullcube ];
   enableOCR = true;
 
-  nodes.machine = {
+  nodes.machine = { pkgs, ... }: {
     imports = [ ../common/x11.nix ];
     environment.systemPackages = with pkgs; [
       syncthing
diff --git a/nixos/tests/syncthing/main.nix b/nixos/tests/syncthing/main.nix
index 401e92805aa9..06ee1a13c796 100644
--- a/nixos/tests/syncthing/main.nix
+++ b/nixos/tests/syncthing/main.nix
@@ -4,7 +4,7 @@
   meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
 
   containers = rec {
-    a = {
+    a = { pkgs, ... }: {
       environment.systemPackages = with pkgs; [
         curl
         libxml2
diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 0825fabdc78f..7bfdce8aae4c 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -70,7 +70,7 @@ let
     ''
       print("Searching for a ${t} with id ${id}")
       configVal_${t} = machine.succeed(
-          "${pkgs.libxml2}/bin/xmllint "
+          "xmllint "
           "--xpath 'string(//${t}[@id=\"${id}\"]/@id)' ${configPath}"
       )
       print("${t}.id = {}".format(configVal_${t}))
@@ -87,7 +87,7 @@ let
     ''
       print("checking whether setting ${t}.${n} is set to ${v}")
       configVal_${t}_${n} = machine.succeed(
-          "${pkgs.libxml2}/bin/xmllint "
+          "xmllint "
           "--xpath 'string(/configuration/${t}/${n})' ${configPath}"
       )
       print("${t}.${n} = {}".format(configVal_${t}_${n}))
@@ -131,54 +131,63 @@ let
       id = "Delete Me";
     }
   ];
-  addDeviceToDeleteScript = pkgs.writers.writeBash "syncthing-add-device-to-delete.sh" ''
-    set -euo pipefail
-
-    export RUNTIME_DIRECTORY=/tmp
-
-    curl() {
-        # get the api key by parsing the config.xml
-        while
-            ! ${pkgs.libxml2}/bin/xmllint \
-                --xpath 'string(configuration/gui/apikey)' \
-                ${configPath} \
-                >"$RUNTIME_DIRECTORY/api_key"
-        do sleep 1; done
-
-        (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
-
-        ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
-            --retry 5 --retry-delay 1 --retry-all-errors \
-            "$@"
-    }
-    ${lib.concatMapStringsSep "\n" (obj: ''
-      curl -d ${
-        lib.escapeShellArg (
-          builtins.toJSON (
-            if obj.t == "device" then
-              {
-                deviceID = obj.id;
-                inherit (obj) name;
-              }
-            else if obj.t == "folder" then
-              {
-                inherit (obj) id;
-                path = "/var/lib/syncthing/${obj.id}";
-              }
-            else
-              throw "unsupported object type ${obj.t}"
-          )
-        )
-      } \
-        -X POST 127.0.0.1:8384/rest/config/${obj.t}s
-    '') IDsToDelete}
-  '';
 in
 {
   name = "syncthing-many-devices";
   meta.maintainers = with lib.maintainers; [ doronbehar ];
 
-  containers.machine = {
+  containers.machine = { lib, pkgs, ... }: {
+    environment.systemPackages =
+      let
+        addDeviceToDeleteScript = pkgs.writers.writeBashBin "syncthing-add-device-to-delete.sh" ''
+          set -euo pipefail
+
+          export RUNTIME_DIRECTORY=/tmp
+
+          curl() {
+              # get the api key by parsing the config.xml
+              while
+                  ! xmllint \
+                      --xpath 'string(configuration/gui/apikey)' \
+                      ${configPath} \
+                      >"$RUNTIME_DIRECTORY/api_key"
+              do sleep 1; done
+
+              (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
+
+              ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
+                  --retry 5 --retry-delay 1 --retry-all-errors \
+                  "$@"
+          }
+          ${lib.concatMapStringsSep "\n" (obj: ''
+            curl -d ${
+              lib.escapeShellArg (
+                builtins.toJSON (
+                  if obj.t == "device" then
+                    {
+                      deviceID = obj.id;
+                      inherit (obj) name;
+                    }
+                  else if obj.t == "folder" then
+                    {
+                      inherit (obj) id;
+                      path = "/var/lib/syncthing/${obj.id}";
+                    }
+                  else
+                    throw "unsupported object type ${obj.t}"
+                )
+              )
+            } \
+              -X POST 127.0.0.1:8384/rest/config/${obj.t}s
+          '') IDsToDelete}
+        '';
+      in
+      [
+        pkgs.initool
+        pkgs.libxml2
+        addDeviceToDeleteScript
+      ];
+
     services.syncthing = {
       enable = true;
       overrideDevices = true;
@@ -220,7 +229,7 @@ in
   ])
   + ''
     # Run the script on the machine
-    machine.succeed("${addDeviceToDeleteScript}")
+    machine.succeed("syncthing-add-device-to-delete.sh")
   ''
   + (checkSettingsToDelete {
     not = false;
@@ -242,7 +251,7 @@ in
     # Copy the systemd unit's bash script, to inspect it for debugging.
     mergeScript = machine.succeed(
         "systemctl cat syncthing-init.service | "
-        "${pkgs.initool}/bin/initool g - Service ExecStart --value-only"
+        "initool g - Service ExecStart --value-only"
     ).strip() # strip from new lines
     machine.copy_from_machine(mergeScript, "")
   '';
diff --git a/nixos/tests/syncthing/relay.nix b/nixos/tests/syncthing/relay.nix
index 43bf93a44743..50179937c48e 100644
--- a/nixos/tests/syncthing/relay.nix
+++ b/nixos/tests/syncthing/relay.nix
@@ -3,7 +3,7 @@
   name = "syncthing-relay";
   meta.maintainers = [ ];
 
-  containers.machine = {
+  containers.machine = { pkgs, ... }: {
     environment.systemPackages = [ pkgs.jq ];
     services.syncthing.relay = {
       enable = true;
