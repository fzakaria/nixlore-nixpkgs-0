From: "Juliapixel" <git@juliapixel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/broadcast-box: refactor service module to work with newest version
Date: Fri, 10 Jul 2026 01:04:07 +0000
Message-ID: <540165.patch.4f62edb580e2@nixpkgs.nixlore.dev>
In-Reply-To: <540165@nixpkgs.nixlore.dev>
References: <540165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540165/commits/4f62edb580e23ec2baa9058ea1354419d33633c6
X-GitHub-Login: Juliapixel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of broadcast-box requires directories for logs and state.

Also replaces wrongly named non-functioning UDP mux port environment variables.
---
 .../modules/services/video/broadcast-box.nix  | 191 +++++++++++++-----
 1 file changed, 138 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
index 2038ca02ea37..4551bd1158c9 100644
--- a/nixos/modules/services/video/broadcast-box.nix
+++ b/nixos/modules/services/video/broadcast-box.nix
@@ -7,14 +7,17 @@
 let
   inherit (lib)
     mkIf
+    mkMerge
     mkEnableOption
     mkPackageOption
     mkOption
+    isInt
+    isString
     attrNames
     types
     match
     optional
-    optionals
+    boolToString
     toInt
     last
     splitString
@@ -33,14 +36,15 @@ let
   addressToPort = address: toInt (last (splitString ":" address));
   httpPort = cfg.web.port;
   tcpMuxPort = addressToPort settings.TCP_MUX_ADDRESS;
-  httpRedirect = settings.ENABLE_HTTP_REDIRECT or (settings.HTTPS_REDIRECT_PORT != null);
+  httpRedirect = settings.ENABLE_HTTP_REDIRECT;
+  loggingEnabled = settings.LOGGING_ENABLED != false;
 
   udpPorts =
     optional (settings.UDP_MUX_PORT != null) settings.UDP_MUX_PORT
-    ++ optional (settings.UDP_WHEP_PORT != null) settings.UDP_WHEP_PORT
-    ++ optional (settings.UDP_WHIP_PORT != null) settings.UDP_WHIP_PORT;
+    ++ optional (settings.UDP_MUX_PORT_WHEP != null) settings.UDP_MUX_PORT_WHEP
+    ++ optional (settings.UDP_MUX_PORT_WHIP != null) settings.UDP_MUX_PORT_WHIP;
   tcpPorts = optional (settings.TCP_MUX_ADDRESS != null) tcpMuxPort;
-  webPorts = [ httpPort ] ++ optional httpRedirect settings.HTTPS_REDIRECT_PORT;
+  webPorts = [ httpPort ] ++ optional httpRedirect (addressToPort settings.HTTPS_REDIRECT_PORT);
 in
 {
   options.services.broadcast-box = {
@@ -66,20 +70,21 @@ in
         '';
       };
 
-      openFirewall = mkEnableOption ''
-        opening the HTTP server port and, if enabled, the HTTPS redirect server
-        port in the firewall.
-      '';
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to open the HTTP server port and, if enabled, the HTTPS redirect server
+        port in the firewall.";
+      };
     };
 
-    openFirewall = mkEnableOption ''
-      opening WebRTC traffic ports in the firewall. Randomly selected ports
-      will not be opened.
-    '';
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to open WebRTC traffic ports in the firewall. Randomly selected ports will not be opened.";
+    };
 
     settings = mkOption {
-      visible = "shallow";
-
       type = types.submodule {
         freeformType =
           with types;
@@ -90,47 +95,104 @@ in
               str
             ])
           );
-        options = {
-          TCP_MUX_ADDRESS = mkOption {
-            type = with types; nullOr (strMatching ".*:[0-9]+");
-            default = null;
-          };
+        options =
+          let
+            bboxListOption = {
+              type = with types; nullOr (either str (listOf str));
+              apply = value: if value == null || isString value then value else concatStringsSep "|" value;
+            };
+          in
+          {
+            TCP_MUX_ADDRESS = mkOption {
+              type = with types; nullOr (strMatching ".*:[0-9]+");
+              description = "Address to serve WebRTC traffic over TCP.";
+              default = null;
+            };
 
-          DISABLE_STATUS = mkOption {
-            type = types.bool;
-            default = true;
-          };
+            DISABLE_STATUS = mkOption {
+              type = types.bool;
+              description = "Disables the status API endpoint.";
+              default = true;
+            };
 
-          UDP_MUX_PORT = mkOption {
-            type = with types; nullOr port;
-            default = null;
-          };
+            UDP_MUX_PORT = mkOption {
+              type = with types; nullOr port;
+              description = "Port to multiplex all UDP traffic. Uses random port by default.";
+              default = null;
+            };
 
-          UDP_WHEP_PORT = mkOption {
-            type = with types; nullOr port;
-            default = null;
-          };
+            UDP_MUX_PORT_WHEP = mkOption {
+              type = with types; nullOr port;
+              description = "Port to multiplex WHEP traffic only.";
+              default = null;
+            };
 
-          UDP_WHIP_PORT = mkOption {
-            type = with types; nullOr port;
-            default = null;
-          };
+            UDP_MUX_PORT_WHIP = mkOption {
+              type = with types; nullOr port;
+              description = "Port to multiplex WHIP traffic only.";
+              default = null;
+            };
 
-          ENABLE_HTTP_REDIRECT = mkOption {
-            type = types.bool;
-            default = false;
-          };
+            ENABLE_HTTP_REDIRECT = mkOption {
+              type = types.bool;
+              description = "Enables automatic redirection from HTTP to HTTPS.";
+              default = false;
+            };
+
+            HTTPS_REDIRECT_PORT = mkOption {
+              type =
+                with types;
+                nullOr (oneOf [
+                  port
+                  str
+                ]);
+              apply = value: if isInt value then ":${toString value}" else value;
+              default = null;
+              description = ''
+                Address the HTTPS redirect server binds to.
+              '';
+            };
+
+            LOGGING_ENABLED = mkOption {
+              type = with types; nullOr bool;
+              description = "Enables logging system.";
+              default = null;
+            };
+
+            STUN_SERVERS =
+              mkOption {
+                example = lib.literalExpression ''
+                  [
+                    "stun.cloudflare.com:3478"
+                    "192.168.1.101:3478"
+                  ]'';
+                description = "List of STUN servers separated by `|`.";
+                default = null;
+              }
+              // bboxListOption;
 
-          HTTPS_REDIRECT_PORT = mkOption {
-            type = with types; nullOr port;
-            default = if settings.ENABLE_HTTP_REDIRECT then 80 else null;
+            NETWORK_TYPES =
+              mkOption {
+                example = lib.literalExpression ''
+                  [
+                    "udp4"
+                    "udp6"
+                  ]'';
+                description = "List of network types to use delineated by `|`.";
+                default = null;
+              }
+              // bboxListOption;
+
+            NAT_1_TO_1_IP =
+              mkOption {
+                default = null;
+                description = "Manually specify IPs (like Public IP) to announce, delineated by `|`.";
+              }
+              // bboxListOption;
           };
-        };
       };
 
-      default = {
-        DISABLE_STATUS = true;
-      };
+      default = { };
 
       example = {
         DISABLE_STATUS = true;
@@ -203,16 +265,21 @@ in
 
       environment =
         (mapAttrs (
-          _: value:
+          key: value:
           if (builtins.typeOf value == "bool") then
-            if !value then null else "true"
+            # this is the only env variable that checks for "false"
+            if key == "LOGGING_ENABLED" then
+              boolToString value
+            else if !value then
+              null
+            else
+              "true"
           else if (builtins.typeOf value == "int") then
             toString value
           else
             value
         ) cfg.settings)
         // {
-          APP_ENV = "nixos";
           HTTP_ADDRESS = cfg.web.host + ":" + toString cfg.web.port;
         };
 
@@ -221,10 +288,25 @@ in
           priviledgedPort = any (p: p > 0 && p < 1024) (udpPorts ++ tcpPorts ++ webPorts);
         in
         {
-          ExecStart = "${getExe cfg.package}";
+          ExecStart =
+            let
+              serviceCfg = config.systemd.services.broadcast-box.serviceConfig;
+              isDefined = opt: serviceCfg ? ${opt} && serviceCfg.${opt} != null;
+              loggingDirectory = lib.optionalString (isDefined "LogsDirectory") "LOGGING_DIRECTORY=$LOGS_DIRECTORY";
+              stateDirectory = lib.optionalString (isDefined "StateDirectory") "STREAM_PROFILE_PATH=$STATE_DIRECTORY/profiles";
+              cmd = concatStringsSep " " [
+                loggingDirectory
+                stateDirectory
+                (getExe cfg.package)
+              ];
+            in
+            lib.mkAfter "${getExe pkgs.bash} -c '${cmd}'";
           Restart = "always";
           RestartSec = "10s";
 
+          LogsDirectory = mkIf ((!settings ? LOGGING_DIRECTORY) && loggingEnabled) "broadcast-box";
+          StateDirectory = mkIf (!settings ? STREAM_PROFILE_PATH) "broadcast-box";
+
           DynamicUser = true;
           LockPersonality = true;
           NoNewPrivileges = true;
@@ -265,8 +347,11 @@ in
     };
 
     networking.firewall = {
-      allowedTCPPorts = optionals cfg.openFirewall tcpPorts ++ optionals cfg.web.openFirewall webPorts;
-      allowedUDPPorts = optionals cfg.openFirewall udpPorts;
+      allowedTCPPorts = mkMerge [
+        (mkIf cfg.openFirewall tcpPorts)
+        (mkIf cfg.web.openFirewall webPorts)
+      ];
+      allowedUDPPorts = mkIf cfg.openFirewall udpPorts;
     };
   };
 
