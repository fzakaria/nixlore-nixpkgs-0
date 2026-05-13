From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 06:11:02 +0000
Message-ID: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655/commits/a60a97b67477507edc0c1065b5eb7257359aced6
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a declarative `services.bazarr.settings` option. Values are emitted
as `DYNACONF_*` environment variables at startup, overriding any value
Bazarr previously wrote to `config.yaml`. Secret values use the
`_secret` marker to load contents from a file via systemd's
`LoadCredential=`, with the start script reading them from
`$CREDENTIALS_DIRECTORY`. The previous `services.bazarr.listenPort`
option is moved to `services.bazarr.settings.general.port` via
`mkRenamedOptionModule`.
---
 nixos/modules/services/misc/bazarr.nix | 152 ++++++++++++++++++++++---
 1 file changed, 137 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 6d798b4213ef..f6064efcc965 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -6,8 +6,82 @@
 }:
 let
   cfg = config.services.bazarr;
+
+  secretType = lib.types.attrTag {
+    _secret = lib.mkOption {
+      type = lib.types.either lib.types.externalPath (lib.types.listOf lib.types.externalPath);
+    };
+  };
+  secretCheck =
+    v:
+    secretType.check v
+    || lib.isList v && lib.any secretCheck v
+    || lib.isAttrs v && lib.any secretCheck (lib.attrValues v);
+  settingsType =
+    lib.types.oneOf [
+      secretType
+      (lib.types.attrsOf settingsType)
+      (lib.types.addCheck lib.types.json (v: !secretCheck v))
+    ]
+    // {
+      description = "${lib.types.json.description}, where an attribute value may instead be an ${secretType.description}";
+    };
+
+  settings = lib.pipe cfg.settings [
+    (lib.mapAttrsToListRecursiveCond (_: as: !secretType.check as) lib.nameValuePair)
+    (lib.partition ({ value, ... }: secretType.check value))
+  ];
+  secretSettings = map ({ name, value }: lib.nameValuePair name value._secret) settings.right;
+
+  envName = name: "DYNACONF_${lib.join "__" name}";
+  environment = lib.pipe settings.wrong [
+    (map ({ name, value }: lib.nameValuePair (envName name) "@json ${lib.toJSON value}"))
+    lib.listToAttrs
+  ];
+
+  mapSecret =
+    f:
+    { name, value }:
+    let
+      id = lib.join "." name;
+    in
+    if lib.isList value then lib.imap0 (i: f "${id}.${toString i}") value else f id value;
+
+  secretFiles = lib.flip lib.pipe [
+    (mapSecret (id: _: "--rawfile ${id} $CREDENTIALS_DIRECTORY/${id}"))
+    toString
+  ];
+  secretTemplate = lib.flip lib.pipe [
+    (mapSecret (id: _: id))
+    lib.toJSON
+    lib.escapeShellArg
+  ];
+  secretScript = lib.concatMapStrings (
+    setting@{ name, ... }:
+    ''
+      ${envName name}="@json $(
+        ${lib.getExe pkgs.jq} --compact-output \
+        ${secretFiles setting} \
+        '(.. | strings) |= ($ARGS.named[.] | trim)' \
+        <<<${secretTemplate setting}
+      )"
+      export ${envName name}
+    ''
+  ) secretSettings;
+
+  credentials = lib.pipe secretSettings [
+    (map (mapSecret (id: value: "${id}:${value}")))
+    lib.flatten
+  ];
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "bazarr" "listenPort" ]
+      [ "services" "bazarr" "settings" "general" "port" ]
+    )
+  ];
+
   options = {
     services.bazarr = {
       enable = lib.mkEnableOption "bazarr, a subtitle manager for Sonarr and Radarr";
@@ -26,12 +100,6 @@ in
         description = "Open ports in the firewall for the bazarr web interface.";
       };
 
-      listenPort = lib.mkOption {
-        type = lib.types.port;
-        default = 6767;
-        description = "Port on which the bazarr web interface should listen";
-      };
-
       user = lib.mkOption {
         type = lib.types.str;
         default = "bazarr";
@@ -43,6 +111,54 @@ in
         default = "bazarr";
         description = "Group under which bazarr runs.";
       };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsType;
+          options = {
+            analytics.enabled = lib.mkEnableOption "sending anonymous usage statistics to Bazarr's developers";
+
+            general = {
+              auto_update = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                readOnly = true;
+                description = ''
+                  Whether Bazarr self-updates.
+                  Always `false`, because the package is managed by Nix.
+                '';
+              };
+
+              port = lib.mkOption {
+                type = lib.types.port;
+                default = 6767;
+                description = "Port on which the Bazarr web interface listens.";
+              };
+            };
+          };
+        };
+        default = { };
+        description = ''
+          Bazarr configuration.
+          Settings are emitted as `DYNACONF_*` environment variables at startup,
+          overriding any value previously written by Bazarr's web UI to `config.yaml`.
+
+          Use `_secret` to load values from files via systemd's `LoadCredential=`.
+          Secret contents are exported into Bazarr's environment at service start,
+          as either a string or a list of strings.
+        '';
+        example = {
+          general = {
+            instance_name = "NixOS Bazarr";
+            port = 12345;
+          };
+          auth.apikey._secret = "/run/secrets/bazarr-apikey";
+          translator.gemini_keys._secret = [
+            "/run/secrets/bazarr-gemini-key-0"
+            "/run/secrets/bazarr-gemini-key-1"
+          ];
+        };
+      };
     };
   };
 
@@ -57,32 +173,38 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
+      inherit environment;
+      script = ''
+        ${secretScript}
+        exec ${lib.getExe cfg.package} ${
+          lib.cli.toCommandLineShellGNU { } {
+            config = cfg.dataDir;
+            no-update = true;
+          }
+        }
+      '';
+
       serviceConfig = {
-        Type = "simple";
+        Type = "exec";
         User = cfg.user;
         Group = cfg.group;
         SyslogIdentifier = "bazarr";
-        ExecStart = pkgs.writeShellScript "start-bazarr" ''
-          ${cfg.package}/bin/bazarr \
-            --config '${cfg.dataDir}' \
-            --port ${toString cfg.listenPort} \
-            --no-update True
-        '';
         Restart = "on-failure";
         KillSignal = "SIGINT";
         SuccessExitStatus = "0 156";
+        LoadCredential = credentials;
       };
       unitConfig.RequiresMountsFor = [ cfg.dataDir ];
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.listenPort ];
+      allowedTCPPorts = [ cfg.settings.general.port ];
     };
 
     users.users = lib.mkIf (cfg.user == "bazarr") {
       bazarr = {
+        inherit (cfg) group;
         isSystemUser = true;
-        group = cfg.group;
         home = cfg.dataDir;
       };
     };
