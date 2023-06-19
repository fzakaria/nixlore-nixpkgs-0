From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 19 Jun 2023 10:28:39 +0000
Message-ID: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557/commits/930af89577aaf516aadb3d8a4a87f355f230ed03
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a top-level file nixos-version.json, and an option to have nixos-version
read this file from /run/current-system instead, of hard-coding all the values in the script.
When configured as such, this avoids rebuilding every derivation that depends on the system path
every time that the nixpkgs or configuration revision hash changes.
For my config, this change reduced the amount of derivations that need to be
rebuild after a trivial config change from 42 to 9.
---
 .../modules/installer/tools/nixos-version.sh  | 16 ++--
 nixos/modules/installer/tools/tools.nix       | 80 +++++++++++--------
 nixos/modules/system/activation/top-level.nix | 28 +++++++
 3 files changed, 83 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index 39e34a3718cb..eef9ba957c5d 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -7,25 +7,25 @@ case "$1" in
     exit 1
     ;;
   --hash|--revision)
-    if ! [[ @revision@ =~ ^[0-9a-f]+$ ]]; then
+    revision="$(jq --raw-output '.nixpkgsRevision // "null"' < @nixosVersionJson@)"
+    if [ "$revision" == "null" ]; then
       echo "$0: Nixpkgs commit hash is unknown" >&2
       exit 1
     fi
-    echo "@revision@"
+    echo "$revision"
     ;;
   --configuration-revision)
-    if [[ "@configurationRevision@" =~ "@" ]]; then
+    revision="$(jq --raw-output '.configurationRevision // "null"' < @nixosVersionJson@)"
+    if [ "$revision" == "null" ]; then
       echo "$0: configuration revision is unknown" >&2
       exit 1
     fi
-    echo "@configurationRevision@"
+    echo "$revision"
     ;;
   --json)
-    cat <<EOF
-@json@
-EOF
+    cat @nixosVersionJson@
     ;;
   *)
-    echo "@version@ (@codeName@)"
+    jq --raw-output '.nixosVersion + " (" + .nixosCodeName + ")"' < @nixosVersionJson@
     ;;
 esac
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index cce8f546fa0f..6482b2aba591 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -51,7 +51,7 @@ in
 
     system.disableInstallerTools = mkOption {
       internal = true;
-      type = types.bool;
+      type = lib.types.bool;
       default = false;
       description = lib.mdDoc ''
         Disable nixos-rebuild, nixos-generate-config, nixos-installer
@@ -61,39 +61,55 @@ in
       '';
     };
 
-    system.installerTools = lib.mkOption {
-      internal = true;
-      type = lib.types.attrsOf (lib.types.submodule ({ name, config, lib, ... }: {
-        options = {
-          name = lib.mkOption {
-            type = lib.types.str;
-            description = lib.mdDoc ''
-              the name of the package
-            '';
-          };
+    system.installerTools = {
+      nixos-version.selfContained = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether nixos-version is a self-contained script with a static reference
+          to the info it provides.
+          The alternative is to always read this info from /run/current-system.
 
-          enable = lib.mkEnableOption (lib.mdDoc "the package as part of the installer tools.");
+          The reason for not making nixos-version self-contained, is that doing so
+          causes a lot of rebuilds whenever the info contained in the JSON file,
+          like the nixpkgs revision hash, changes.
+        '';
+      };
 
-          package = lib.mkOption {
-            type = lib.types.package;
-            description = lib.mdDoc ''
-              the derivation providing the package
-            '';
+      tools = lib.mkOption {
+        internal = true;
+        type = lib.types.attrsOf (lib.types.submodule ({ name, config, lib, ... }: {
+          options = {
+            name = lib.mkOption {
+              type = lib.types.str;
+              description = lib.mdDoc ''
+                the name of the package
+              '';
+            };
+
+            enable = lib.mkEnableOption (lib.mdDoc "the package as part of the installer tools.");
+
+            package = lib.mkOption {
+              type = lib.types.package;
+              description = lib.mdDoc ''
+                the derivation providing the package
+              '';
+            };
           };
-        };
 
-        config.name = lib.mkDefault name;
-      }));
+          config.name = lib.mkDefault name;
+        }));
+      };
     };
   };
 
   config =
     let
-      installerTools = lib.filterAttrs (_: tool: tool.enable) config.system.installerTools;
+      installerTools = lib.filterAttrs (_: tool: tool.enable) config.system.installerTools.tools;
     in
     lib.mkIf (config.nix.enable && !config.system.disableInstallerTools) {
 
-      system.installerTools = {
+      system.installerTools.tools = {
         nixos-build-vms = {
           enable = true;
           package = makeProg {
@@ -138,7 +154,7 @@ in
             nix = config.nix.package.out;
             path = makeBinPath [
               pkgs.jq
-              config.system.installerTools.nixos-enter.package
+              config.system.installerTools.tools.nixos-enter.package
               pkgs.util-linuxMinimal
             ];
           };
@@ -160,15 +176,13 @@ in
             name = "nixos-version";
             src = ./nixos-version.sh;
             inherit (pkgs) runtimeShell;
-            inherit (config.system.nixos) version codeName revision;
-            inherit (config.system) configurationRevision;
-            json = builtins.toJSON ({
-              nixosVersion = config.system.nixos.version;
-            } // optionalAttrs (config.system.nixos.revision != null) {
-              nixpkgsRevision = config.system.nixos.revision;
-            } // optionalAttrs (config.system.configurationRevision != null) {
-              configurationRevision = config.system.configurationRevision;
-            });
+            path = [
+              pkgs.jq
+            ];
+            nixosVersionJson =
+              if config.system.installerTools.nixos-version.selfContained
+              then "${config.system.nixosVersionJson}"
+              else "/run/current-system/nixos-version.json";
           };
         };
       };
@@ -280,7 +294,7 @@ in
         lib.attrValues (lib.mapAttrs (_: tool: tool.package) installerTools);
 
       documentation.man.man-db.skipPackages =
-        lib.mkIf (installerTools ? nixos-version) [ config.system.installerTools.nixos-version.package ];
+        lib.mkIf (installerTools ? nixos-version) [ config.system.installerTools.tools.nixos-version.package ];
 
       system.build = lib.mapAttrs (_: drv: drv.package) installerTools;
     };
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 07c2e05ce374..aa38defa842d 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -54,6 +54,7 @@ let
 
       echo -n "systemd ${toString config.systemd.package.interfaceVersion}" > $out/init-interface-version
       echo -n "$nixosLabel" > $out/nixos-version
+      ln -s "${config.system.nixosVersionJson}" $out/nixos-version.json
       echo -n "${config.boot.kernelPackages.stdenv.hostPlatform.system}" > $out/system
 
       ${config.system.systemBuilderCommands}
@@ -159,6 +160,33 @@ in
       };
     };
 
+    system.nixosVersionJsonData = lib.mkOption {
+      type = (pkgs.formats.json {}).type;
+      internal = true;
+      default = {
+        nixosVersion = config.system.nixos.version;
+      } // optionalAttrs (config.system.nixos.codeName != null) {
+        nixosCodeName = config.system.nixos.codeName;
+      } // optionalAttrs (config.system.nixos.revision != null) {
+        nixpkgsRevision = config.system.nixos.revision;
+      } // optionalAttrs (config.system.configurationRevision != null) {
+        configurationRevision = config.system.configurationRevision;
+      };
+      description = lib.mdDoc ''
+        The data to be included in the top-level nixos-version.json file
+        that can be used by nixos-version and other external tools.
+      '';
+    };
+
+    system.nixosVersionJson = lib.mkOption {
+      type = lib.types.package;
+      internal = true;
+      default = (pkgs.formats.json {}).generate "nixos-version.json" config.system.nixosVersionJsonData;
+      description = lib.mdDoc ''
+        The derivation that generates the top-level nixos-version.json file
+        that can be used by nixos-version and other external tools.
+      '';
+    };
 
     system.copySystemConfiguration = mkOption {
       type = types.bool;
