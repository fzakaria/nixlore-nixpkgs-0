From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lk-jwt-service: update configuration options to align with upstream project
Date: Sun, 02 Aug 2026 09:22:39 +0000
Message-ID: <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367/commits/6bc4cc7845f3f4c4d85e731c56bc49efaf51cb6b
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/matrix/lk-jwt-service.nix        | 167 +++++++++++++++---
 1 file changed, 144 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
index 6adc0465e9df..aac451b376f5 100644
--- a/nixos/modules/services/matrix/lk-jwt-service.nix
+++ b/nixos/modules/services/matrix/lk-jwt-service.nix
@@ -4,41 +4,158 @@
   pkgs,
   ...
 }:
+
 let
   cfg = config.services.lk-jwt-service;
+
+  # Environment variables that point to a file and should be routed through systemd's LoadCredential= mechanism.
+  credentialVars = [
+    "LIVEKIT_KEY_FILE"
+    "LIVEKIT_KEY_FROM_FILE"
+    "LIVEKIT_SECRET_FROM_FILE"
+  ];
+
+  # Returns the credentialVars that have actually been set
+  activeCredentialVars = lib.filter (name: cfg.environment.${name} != null) credentialVars;
+
+  # Create a mapping of credentials for systemd to load
+  LoadCredential = map (name: "${name}:${cfg.environment.${name}}") activeCredentialVars;
+
+  # Replace old attributes with prefixed credentials paths
+  environment =
+    (removeAttrs cfg.environment credentialVars)
+    // lib.genAttrs activeCredentialVars (name: "%d/${name}");
 in
 {
   meta.maintainers = [ lib.maintainers.quadradical ];
+
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "lk-jwt-service" "port" ]
+      [ "services" "lk-jwt-service" "environment" "LIVEKIT_JWT_PORT" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "lk-jwt-service" "keyFile" ]
+      [ "services" "lk-jwt-service" "environment" "LIVEKIT_KEY_FILE" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "lk-jwt-service" "livekitUrl" ]
+      [ "services" "lk-jwt-service" "environment" "LIVEKIT_URL" ]
+    )
+  ];
+
   options.services.lk-jwt-service = {
     enable = lib.mkEnableOption "lk-jwt-service";
+
     package = lib.mkPackageOption pkgs "lk-jwt-service" { };
 
-    livekitUrl = lib.mkOption {
-      type = lib.types.strMatching "^wss?://.*";
-      example = "wss://example.com/livekit/sfu";
+    environment = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.str;
+        options = {
+          LIVEKIT_URL = lib.mkOption {
+            type = lib.types.strMatching "^wss?://.*";
+            example = "wss://example.com/livekit/sfu";
+            description = ''
+              The public websocket URL for LiveKit.
+
+              The scheme must be either `wss://` (recommended) or `ws://` (insecure).
+            '';
+          };
+          LIVEKIT_KEY_FILE = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            example = "/run/secrets/lk-jwt-service.key";
+            description = ''
+              Path to a file containing the LiveKit key/secret pair in
+              `key: secret` form.
+
+              When set, the file is passed to the service via systemd's
+              `LoadCredential=` mechanism, so the path does not need to be
+              readable by the service's dynamic user directly.
+            '';
+          };
+          LIVEKIT_KEY_FROM_FILE = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            example = "/run/secrets/lk-jwt-service.key-id";
+            description = ''
+              Path to a file containing only the LiveKit API key.
+
+              When set, the file is passed to the service via systemd's
+              `LoadCredential=` mechanism.
+            '';
+          };
+          LIVEKIT_SECRET_FROM_FILE = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            example = "/run/secrets/lk-jwt-service.secret";
+            description = ''
+              Path to a file containing only the LiveKit API secret.
+
+              When set, the file is passed to the service via systemd's
+              `LoadCredential=` mechanism.
+            '';
+          };
+          LIVEKIT_JWT_BIND = lib.mkOption {
+            type = lib.types.strMatching ".*:[0-9]+";
+            default = ":8080";
+            example = "127.0.0.1:8080";
+            description = ''
+              Address to bind the server to, in `host:port` form.
+
+              The host part may be omitted to bind on all interfaces (for example, `:8080`).
+
+              This replaces the upstream `LIVEKIT_JWT_PORT` variable, which has been deprecated.
+            '';
+          };
+          LIVEKIT_FULL_ACCESS_HOMESERVERS = lib.mkOption {
+            type = lib.types.either (lib.types.enum [ "*" ]) (lib.types.listOf lib.types.str);
+
+            default = "*";
+            apply = value: if builtins.isList value then lib.concatStringsSep "," value else value;
+
+            example = [
+              "example.com"
+              "matrix.org"
+            ];
+
+            description = ''
+              Homeservers whose users are allowed full access to the LiveKit JWT
+              service.
+
+              Set to `"*"` (the default) to allow all homeservers, or provide a
+              list of homeserver names to restrict access.
+            '';
+          };
+        };
+      };
+      default = { };
       description = ''
-        The public websocket URL for livekit.
-        The proto needs to be either  `wss://` (recommended) or `ws://` (insecure).
+        Environment variables for configuring lk-jwt-service.
+        This field will end up public in /nix/store, for secret values (such as `LIVEKIT_KEY` and `LIVEKIT_SECRET`) use `environmentFile`.
+
+        See <https://github.com/element-hq/lk-jwt-service#%EF%B8%8F-configuration> for available options.
       '';
     };
 
-    keyFile = lib.mkOption {
-      type = lib.types.path;
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/lk-jwt-service.env";
       description = ''
-        Path to a file containing the credential mapping (`<keyname>: <secret>`) to access LiveKit.
+        Path to an environment file for lk-jwt-service.
 
-        Example:
-        `lk-jwt-service: f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE`
+        Use this file to supply secret configuration such as `LIVEKIT_KEY`
+        and `LIVEKIT_SECRET`. The file must contain lines in the form
+        `KEY=value` and should be managed by a secret store such as
+        sops-nix or agenix, so that its contents do not end up in the
+        Nix store.
 
-        For more information, see <https://github.com/element-hq/lk-jwt-service#configuration>.
+        See <https://github.com/element-hq/lk-jwt-service#%EF%B8%8F-configuration>
+        for available variables.
       '';
     };
-
-    port = lib.mkOption {
-      type = lib.types.port;
-      default = 8080;
-      description = "Port that lk-jwt-service should listen on.";
-    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -48,14 +165,12 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
-      environment = {
-        LIVEKIT_URL = cfg.livekitUrl;
-        LIVEKIT_JWT_BIND = ":${toString cfg.port}";
-        LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
-      };
+
+      inherit environment;
 
       serviceConfig = {
-        LoadCredential = [ "livekit-secrets:${cfg.keyFile}" ];
+        EnvironmentFile = cfg.environmentFile;
+        inherit LoadCredential;
         ExecStart = lib.getExe cfg.package;
         DynamicUser = true;
         LockPersonality = true;
@@ -87,5 +202,11 @@ in
         UMask = "077";
       };
     };
+
+    warnings = lib.optional (cfg.environment ? LIVEKIT_JWT_PORT) ''
+      `services.lk-jwt-service.environment.LIVEKIT_JWT_PORT` is set, but this environment variable is deprecated upstream.
+
+      Use `services.lk-jwt-service.environment.LIVEKIT_JWT_BIND` instead.
+    '';
   };
 }
