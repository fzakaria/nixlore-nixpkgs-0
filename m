From: "byte-sized-emi" <emilia.git@byte-sized.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cloudflared: add configFile option and nixos test
Date: Sun, 22 Feb 2026 16:50:45 +0000
Message-ID: <493082.patch.21fd469e994e@nixpkgs.nixlore.dev>
In-Reply-To: <493082@nixpkgs.nixlore.dev>
References: <493082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493082/commits/21fd469e994ee6c7acd95df530bdef8b80d14daa
X-GitHub-Login: byte-sized-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/cloudflared.nix       | 89 +++++++++++--------
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/cloudflared.nix                   | 54 +++++++++++
 3 files changed, 106 insertions(+), 38 deletions(-)
 create mode 100644 nixos/tests/cloudflared.nix

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index ecd9fe79e623..e2691d0b03e6 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -179,6 +179,47 @@ let
       '';
     };
   };
+
+  configFiles = lib.mapAttrs (
+    name: tunnel:
+    let
+      filterConfig = lib.attrsets.filterAttrsRecursive (
+        _: v:
+        !builtins.elem v [
+          null
+          [ ]
+          { }
+        ]
+      );
+
+      filterIngressSet = lib.filterAttrs (_: v: builtins.typeOf v == "set");
+      filterIngressStr = lib.filterAttrs (_: v: builtins.typeOf v == "string");
+
+      ingressesSet = filterIngressSet tunnel.ingress;
+      ingressesStr = filterIngressStr tunnel.ingress;
+
+      fullConfig = filterConfig {
+        tunnel = name;
+        credentials-file = "/run/credentials/cloudflared-tunnel-${name}.service/credentials.json";
+        warp-routing = filterConfig tunnel.warp-routing;
+        originRequest = filterConfig tunnel.originRequest;
+        ingress =
+          (map (
+            key:
+            {
+              hostname = key;
+            }
+            // lib.getAttr key (filterConfig (filterConfig ingressesSet))
+          ) (lib.attrNames ingressesSet))
+          ++ (map (key: {
+            hostname = key;
+            service = lib.getAttr key ingressesStr;
+          }) (lib.attrNames ingressesStr))
+          ++ [ { service = tunnel.default; } ];
+      };
+    in
+    pkgs.writeText "cloudflared-${name}.yml" (builtins.toJSON fullConfig)
+  ) config.services.cloudflared.tunnels;
 in
 {
   imports = [
@@ -275,6 +316,12 @@ in
                 example = "http_status:404";
               };
 
+              configFile = lib.mkOption {
+                type = lib.types.path;
+                readOnly = true;
+                default = configFiles.${name};
+              };
+
               ingress = lib.mkOption {
                 type =
                   with lib.types;
@@ -358,42 +405,7 @@ in
     systemd.services = lib.mapAttrs' (
       name: tunnel:
       let
-        filterConfig = lib.attrsets.filterAttrsRecursive (
-          _: v:
-          !builtins.elem v [
-            null
-            [ ]
-            { }
-          ]
-        );
-
-        filterIngressSet = lib.filterAttrs (_: v: builtins.typeOf v == "set");
-        filterIngressStr = lib.filterAttrs (_: v: builtins.typeOf v == "string");
-
-        ingressesSet = filterIngressSet tunnel.ingress;
-        ingressesStr = filterIngressStr tunnel.ingress;
-
-        fullConfig = filterConfig {
-          tunnel = name;
-          credentials-file = "/run/credentials/cloudflared-tunnel-${name}.service/credentials.json";
-          warp-routing = filterConfig tunnel.warp-routing;
-          originRequest = filterConfig tunnel.originRequest;
-          ingress =
-            (map (
-              key:
-              {
-                hostname = key;
-              }
-              // lib.getAttr key (filterConfig (filterConfig ingressesSet))
-            ) (lib.attrNames ingressesSet))
-            ++ (map (key: {
-              hostname = key;
-              service = lib.getAttr key ingressesStr;
-            }) (lib.attrNames ingressesStr))
-            ++ [ { service = tunnel.default; } ];
-        };
-
-        mkConfigFile = pkgs.writeText "cloudflared.yml" (builtins.toJSON fullConfig);
+        configFile = configFiles.${name};
         certFile = if (tunnel.certificateFile != null) then tunnel.certificateFile else cfg.certificateFile;
       in
       lib.nameValuePair "cloudflared-tunnel-${name}" {
@@ -414,13 +426,14 @@ in
           ]
           ++ (lib.optional (certFile != null) "cert.pem:${certFile}");
 
-          ExecStart = "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile} --no-autoupdate run";
+          ExecStartPre = "${cfg.package}/bin/cloudflared tunnel --config=${configFile} --no-autoupdate ingress validate";
+          ExecStart = "${cfg.package}/bin/cloudflared tunnel --config=${configFile} --no-autoupdate run";
           Restart = "on-failure";
           DynamicUser = true;
         };
 
         environment = {
-          TUNNEL_ORIGIN_CERT = lib.mkIf (certFile != null) ''%d/cert.pem'';
+          TUNNEL_ORIGIN_CERT = lib.mkIf (certFile != null) "%d/cert.pem";
           TUNNEL_EDGE_IP_VERSION = tunnel.edgeIPVersion;
         };
       }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c26c0d48644c..3500e5a934dc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -370,6 +370,7 @@ in
   };
   cloud-init = runTest ./cloud-init.nix;
   cloud-init-hostname = runTest ./cloud-init-hostname.nix;
+  cloudflared = runTest ./cloudflared.nix;
   cloudlog = runTest ./cloudlog.nix;
   cntr = import ./cntr.nix {
     inherit (pkgs) lib;
diff --git a/nixos/tests/cloudflared.nix b/nixos/tests/cloudflared.nix
new file mode 100644
index 000000000000..bafc69f9c543
--- /dev/null
+++ b/nixos/tests/cloudflared.nix
@@ -0,0 +1,54 @@
+{ pkgs, ... }:
+{
+  name = "cloudflared";
+
+  nodes.machine = _: {
+    services.cloudflared = {
+      enable = true;
+      tunnels."00000000-0000-0000-0000-000000000000" = {
+        # set all available options, to make sure they exist and are properly formatted.
+        credentialsFile = "/tmp/test";
+        certificateFile = "/tmp/cert.pem";
+        default = "http_status:404";
+        originRequest = {
+          tlsTimeout = "30s";
+          tcpKeepAlive = "30s";
+          proxyType = "socks";
+          proxyPort = 1055;
+          proxyAddress = "127.0.0.1";
+          originServerName = "example.com";
+          noTLSVerify = false;
+          noHappyEyeballs = false;
+          keepAliveTimeout = "1m30s";
+          keepAliveConnections = 100;
+          httpHostHeader = "example.com";
+          disableChunkedEncoding = false;
+          connectTimeout = "30s";
+          caPool = "/tmp/ca.pem";
+          matchSNItoHost = true;
+          http2Origin = true;
+        };
+        ingress = {
+          "example.com" = "http://localhost:8080";
+        };
+      };
+    };
+  };
+
+  testScript =
+    {
+      nodes,
+      ...
+    }:
+    let
+      cloudflared = pkgs.lib.getExe pkgs.cloudflared;
+    in
+    ''
+      start_all()
+
+      # Verify the generated configs are valid.
+      machine.succeed("test -n \"$(${cloudflared} tunnel --config ${
+        nodes.machine.services.cloudflared.tunnels."00000000-0000-0000-0000-000000000000".configFile
+      } ingress validate | grep OK)\"")
+    '';
+}
