From: "Nite" <n1t3@n1t3.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xray: add extraSettingsFiles option
Date: Sat, 12 Sep 2026 13:51:29 +0000
Message-ID: <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
In-Reply-To: <562600@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600/commits/5fe62cc2d98a8cdb2e9044059a7d924d92be1676
X-GitHub-Login: n1t3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 129 +++++++++++++++++++--
 1 file changed, 119 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 2346601364b0..64fe69df7d92 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -7,6 +7,76 @@
 
 with lib;
 
+let
+  validFormats = [
+    "json"
+    "yaml"
+    "yml"
+    "toml"
+  ];
+  extraSettingFileSubmodule = types.submodule (
+    { config, ... }: {
+      options = {
+        path = mkOption {
+          type = types.path;
+          description = ''
+            The absolute path to the configuration file.
+
+            xray selects the parser from the file extension, so files ending in
+            `.json`, `.yaml`, `.yml` or `.toml` are read as JSON, YAML or TOML
+            respectively. When the file comes from a secret manager, make sure
+            the secret's path keeps the extension or explicitly specify
+            extension using `format`.
+
+            xray prepends `outbounds` elements to the beginning unless filename
+            contains `tail`. When the file comes from a secret manager, make
+            sure the secret's path keeps the filename or explicitly specify
+            behavior using `tail`.
+
+            See <https://xtls.github.io/en/config/features/multiple.html>.
+          '';
+        };
+        tail = mkOption {
+          type = types.bool;
+          defaultText = literalMD "Auto-detected based on the `path` filename.";
+          default = hasInfix "tail" (toLower (baseNameOf config.path));
+
+          description = ''
+            Whether outbounds rules must be appended to the end.
+
+            xray prepends `outbounds` elements to the beginning unless filename
+            contains `tail`.
+
+            See <https://xtls.github.io/en/config/features/multiple.html>.
+          '';
+        };
+        format = mkOption {
+          type = types.enum validFormats;
+          defaultText = literalMD "Auto-detected based on the `path` extension.";
+          default =
+            let
+              extension = last (splitString "." config.path);
+            in
+            if elem extension validFormats then
+              extension
+            else
+              throw "Couldn't auto-detect format for ${config.path}, please specify `format` explicitly.";
+          description = ''
+            The format of the configuration file.
+
+            xray selects the parser from the file extension, so files ending in
+            `.json`, `.yaml`, `.yml` or `.toml` are read as JSON, YAML or TOML
+            respectively. When the file comes from a secret manager, make sure
+            the secret's path keeps the extension or explicitly specify
+            extension using `format`.
+
+            See <https://xtls.github.io/en/config/features/multiple.html>.
+          '';
+        };
+      };
+    }
+  );
+in
 {
   options = {
 
@@ -41,6 +111,34 @@ with lib;
         '';
       };
 
+      extraSettingFiles = mkOption {
+        type = types.listOf (
+          types.coercedTo (types.either types.str types.path) (path: {
+            inherit path;
+          }) extraSettingFileSubmodule
+        );
+        default = [ ];
+        example = [
+          "/run/xray-secrets/vless-inbounds-1.json"
+          "/run/xray-secrets/vless-inbounds-2-tail.yml"
+          {
+            path = "/run/xray-secrets/append-outbound-to-the-end.json";
+            tail = true;
+          }
+          {
+            path = "/run/xray-secrets/file-with-incorrect.extension";
+            format = "json";
+          }
+        ];
+
+        description = ''
+          Additional settings files used to configure xray. Later files update
+          or override previous settings.
+
+          See <https://xtls.github.io/en/config/features/multiple.html>.
+        '';
+      };
+
       settings = mkOption {
         type = types.nullOr (types.attrsOf types.unspecified);
         default = null;
@@ -89,15 +187,21 @@ with lib;
         if cfg.settingsFile == null then
           "json"
         else
-          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile))
-            (warn "Invalid file extension for Xray config file" "json")
-            [
-              "json"
-              "yaml"
-              "yml"
-              "toml"
-            ];
+          findFirst (
+            ext: hasSuffix ".${ext}" (toString cfg.settingsFile)
+          ) (warn "Invalid file extension for Xray config file" "json") validFormats;
 
+      allSettingsFiles = [
+        {
+          path = settingsFile;
+          credentialFile = "config.${settingsExtension}";
+        }
+      ]
+      ++ (imap0 (index: item: {
+        inherit (item) path;
+        # prefixes only matter if configs are passed via `-confdir`
+        credentialFile = "config-extra-${toString index}${optionalString item.tail "-tail"}.${item.format}";
+      }) cfg.extraSettingFiles);
     in
     mkIf cfg.enable {
       assertions = [
@@ -112,9 +216,14 @@ with lib;
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
-          ExecStart = "${cfg.package}/bin/xray -config \"\${CREDENTIALS_DIRECTORY}\"/config.${settingsExtension}";
+          ExecStart = lib.concatStringsSep " " (
+            [
+              "${cfg.package}/bin/xray"
+            ]
+            ++ (map (x: "-config \"\${CREDENTIALS_DIRECTORY}\"/${x.credentialFile}") allSettingsFiles)
+          );
           DynamicUser = true;
-          LoadCredential = "config.${settingsExtension}:${settingsFile}";
+          LoadCredential = map (x: "${x.credentialFile}:${x.path}") allSettingsFiles;
           CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           NoNewPrivileges = true;
