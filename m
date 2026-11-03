From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keepalived: add options for track_file in vrrp instances
Date: Tue, 03 Nov 2026 19:48:30 +0000
Message-ID: <582805.patch.caf46c9b903c@nixpkgs.nixlore.dev>
In-Reply-To: <582805@nixpkgs.nixlore.dev>
References: <582805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582805/commits/caf46c9b903c2375b9932ff1a3c2fcd54c493e27
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this lets you control instance weights from file contents, similar to vrrp scripts and their exit codes
---
 .../networking/keepalived/default.nix         | 57 ++++++++++++++++++-
 .../keepalived/vrrp-file-options.nix          | 45 +++++++++++++++
 .../keepalived/vrrp-instance-options.nix      |  7 +++
 3 files changed, 107 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/networking/keepalived/vrrp-file-options.nix

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 6c4a44ca6c72..4a27cd316588 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -19,6 +19,7 @@ let
     }
 
     ${vrrpScriptStr}
+    ${vrrpTrackFileStr}
     ${vrrpInstancesStr}
     ${cfg.extraConfig}
   '';
@@ -51,6 +52,19 @@ let
     '') vrrpScripts
   );
 
+  vrrpTrackFileStr = concatStringsSep "\n" (
+    map (f: ''
+      track_file ${f.name} {
+        file "${f.file}"
+        weight ${toString f.weight}${optionalString f.reverse " reverse"}
+        ${optionalString (f.init.value != null) (
+          "init_file ${toString f.init.value}" + optionalString f.init.overwrite " overwrite"
+        )}
+        ${f.extraConfig}
+      }
+    '') vrrpTrackFiles
+  );
+
   vrrpInstancesStr = concatStringsSep "\n" (
     map (i: ''
       vrrp_instance ${i.name} {
@@ -82,6 +96,12 @@ let
           }
         ''}
 
+        ${optionalString (builtins.length i.trackFiles > 0) ''
+          track_file {
+            ${concatStringsSep "\n" i.trackFiles}
+          }
+        ''}
+
         ${optionalString (builtins.length i.trackInterfaces > 0) ''
           track_interface {
             ${concatStringsSep "\n" i.trackInterfaces}
@@ -111,6 +131,14 @@ let
     // config
   ) cfg.vrrpScripts;
 
+  vrrpTrackFiles = mapAttrsToList (
+    name: config:
+    {
+      inherit name;
+    }
+    // config
+  ) cfg.vrrpTrackFiles;
+
   vrrpInstances = mapAttrsToList (
     iName: iConfig:
     {
@@ -144,7 +172,8 @@ let
       }
     ]
     ++ flatten (map (virtualIpAssertions i.name) i.virtualIps)
-    ++ flatten (map (vrrpScriptAssertion i.name) i.trackScripts);
+    ++ flatten (map (vrrpScriptAssertion i.name) i.trackScripts)
+    ++ flatten (map (vrrpTrackFileAssertion i.name) i.trackFiles);
 
   virtualIpAssertions = vrrpName: ip: [
     {
@@ -158,6 +187,16 @@ let
     message = "services.keepalived.vrrpInstances.${vrrpName} trackscript ${scriptName} is not defined in services.keepalived.vrrpScripts.";
   };
 
+  vrrpTrackFileAssertion = vrrpName: fileName: {
+    assertion = builtins.hasAttr fileName cfg.vrrpTrackFiles;
+    message = "services.keepalived.vrrpInstances.${vrrpName} trackfile ${fileName} is not defined in services.keepalived.vrrpTrackFiles.";
+  };
+
+  vrrpTrackFileOverwriteAssertion = f: {
+    assertion = f.init.overwrite -> f.init.value != null;
+    message = "services.keepalived.vrrpTrackFiles.${f.name}.init.overwrite requires services.keepalived.vrrpTrackFiles.${f.name}.init.value to be set";
+  };
+
   pidFile = "/run/keepalived.pid";
 
 in
@@ -276,6 +315,18 @@ in
         description = "Declarative vrrp script config";
       };
 
+      vrrpTrackFiles = mkOption {
+        type = types.attrsOf (
+          types.submodule (
+            import ./vrrp-file-options.nix {
+              inherit lib;
+            }
+          )
+        );
+        default = { };
+        description = "Declarative vrrp track_file config";
+      };
+
       vrrpInstances = mkOption {
         type = types.attrsOf (
           types.submodule (
@@ -323,7 +374,9 @@ in
 
   config = mkIf cfg.enable {
 
-    assertions = flatten (map vrrpInstanceAssertions vrrpInstances);
+    assertions =
+      flatten (map vrrpInstanceAssertions vrrpInstances)
+      ++ map vrrpTrackFileOverwriteAssertion vrrpTrackFiles;
 
     networking.firewall = lib.mkIf cfg.openFirewall (
       if config.networking.nftables.enable then
diff --git a/nixos/modules/services/networking/keepalived/vrrp-file-options.nix b/nixos/modules/services/networking/keepalived/vrrp-file-options.nix
new file mode 100644
index 000000000000..b821c5982d44
--- /dev/null
+++ b/nixos/modules/services/networking/keepalived/vrrp-file-options.nix
@@ -0,0 +1,45 @@
+{ lib }:
+
+with lib;
+with lib.types;
+{
+  options = {
+    file = mkOption {
+      type = str;
+      example = "/run/maintenance";
+      description = "(Path of) The file to track. File content is interpreted as a number. Note that you probably don't want this to live in keepalived's RuntimeDirectory.";
+    };
+
+    weight = mkOption {
+      type = int;
+      default = 0;
+      description = "Multiply the file's value by this factor. If zero, any non-zero number in the file means FAULT.";
+    };
+
+    reverse = lib.mkOption {
+      type = bool;
+      default = false;
+      description = "Negate the file's value before applying.";
+    };
+
+    init = {
+      value = lib.mkOption {
+        type = nullOr int;
+        default = null;
+        example = 0;
+        description = "Create the file with this value on startup.";
+      };
+      overwrite = lib.mkOption {
+        type = bool;
+        default = false;
+        description = "Write init.value even if the file already exists.";
+      };
+    };
+
+    extraConfig = mkOption {
+      type = lines;
+      default = "";
+      description = "Extra lines to be added verbatim to the track_file section.";
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
index 8f1799efcb55..fe9a46f7e58c 100644
--- a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
+++ b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
@@ -123,6 +123,13 @@ with lib;
       description = "List of script names to invoke for health tracking.";
     };
 
+    trackFiles = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "maintenance" ];
+      description = "List of track_file names to monitor for health tracking.";
+    };
+
     trackInterfaces = mkOption {
       type = types.listOf types.str;
       default = [ ];
