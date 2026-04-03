From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tdarr: Add mising serverIP options and documentation
Date: Fri, 03 Apr 2026 04:18:51 +0000
Message-ID: <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201/commits/8c66bf04962d2c5fdfa0f63acbc6521cd54ae514
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tdarr/node.nix | 36 ++++++++++++++++++++
 nixos/modules/services/misc/tdarr/tdarr.md | 38 ++++++++++++++++++----
 2 files changed, 68 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/tdarr/node.nix b/nixos/modules/services/misc/tdarr/node.nix
index 0980f14184e9..63f7e0c326b2 100644
--- a/nixos/modules/services/misc/tdarr/node.nix
+++ b/nixos/modules/services/misc/tdarr/node.nix
@@ -87,6 +87,42 @@ in
 
                 This is the recommended way to specify the server location.
                 When running a local server, the default value is correct.
+                For a remote server set this to e.g. `"http://192.168.1.100:8266"`.
+              '';
+            };
+
+            serverIP = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1";
+              defaultText = lib.literalExpression ''"127.0.0.1"'';
+              description = ''
+                IP address of the Tdarr server.
+
+                Although deprecated in favour of
+                {option}`services.tdarr.nodes.<name>.serverURL`, the node
+                binary still reads this field for internal API calls such as
+                `/api/v2/update-node`.  Without it the node falls back to the
+                compiled-in default of `0.0.0.0` and cannot reach the server.
+
+                Set this to the same host as {option}`serverURL`.  For a remote
+                server this should be the server's IP address, e.g.
+                `"192.168.1.100"`.
+              '';
+              example = "192.168.1.100";
+            };
+
+            serverPort = lib.mkOption {
+              type = lib.types.port;
+              default = cfg.server.serverPort;
+              defaultText = lib.literalExpression "config.services.tdarr.server.serverPort";
+              description = ''
+                Port of the Tdarr server API.
+
+                Although deprecated in favour of
+                {option}`services.tdarr.nodes.<name>.serverURL`, the node
+                binary still reads this field for internal API calls.  Must
+                match the port in {option}`serverURL` and the server's
+                {option}`services.tdarr.server.serverPort`.
               '';
             };
 
diff --git a/nixos/modules/services/misc/tdarr/tdarr.md b/nixos/modules/services/misc/tdarr/tdarr.md
index eb878eaddc85..a3081a966d38 100644
--- a/nixos/modules/services/misc/tdarr/tdarr.md
+++ b/nixos/modules/services/misc/tdarr/tdarr.md
@@ -2,7 +2,7 @@
 
 *Source:* {file}`modules/services/misc/tdarr`
 
-*Upstream documentation:* <https://docs.tdarr.io/\>
+*Upstream documentation:* <https://docs.tdarr.io/>
 
 [Tdarr](https://tdarr.io) is a distributed transcoding system for automating media library transcoding operations using FFmpeg and HandBrake. It provides a web interface for managing transcoding nodes and configuring media processing pipelines.
 
@@ -43,6 +43,8 @@ To run node(s) connecting to a remote server:
 {
   services.tdarr.nodes.worker1 = {
     serverURL = "http://192.168.1.100:8266";
+    serverIP = "192.168.1.100";
+    serverPort = 8266;
     environmentFile = "/run/secrets/tdarr-node-env";
     # /run/secrets/tdarr-node-env contains:
     # apiKey=tapi_your_api_key_here
@@ -50,6 +52,12 @@ To run node(s) connecting to a remote server:
 }
 ```
 
+::: {.note}
+`serverIP` and `serverPort` must match the host and port in `serverURL`.
+Although these fields are deprecated upstream in favour of `serverURL`, the node binary still uses them for internal API calls.
+Without them the node falls back to `0.0.0.0` and cannot reach the server.
+:::
+
 ## Authentication {#module-services-tdarr-authentication}
 
 Authentication should be enabled for any installation accessible beyond localhost. Secrets are passed via environment files to avoid leaking them into the Nix store:
@@ -168,10 +176,8 @@ Path translators enable cross-mount-point file access by mapping server paths to
 ```
 
 ::: {.note}
-`pathTranslators` cannot be set via environment variables (a tdarr upstream
-limitation), so they are written to the node's JSON config file.  The module
-writes all node settings to this file to prevent tdarr from resetting
-`pathTranslators` to its empty default on startup.
+`pathTranslators` cannot be set via environment variables (a tdarr upstream limitation), so they are written to the node's JSON config file.
+The module writes all node settings to this file to prevent tdarr from resetting `pathTranslators` to its empty default on startup.
 :::
 
 ## Networking {#module-services-tdarr-networking}
@@ -199,6 +205,18 @@ writes all node settings to this file to prevent tdarr from resetting
 }
 ```
 
+When using a custom server port, update nodes accordingly:
+
+```nix
+{
+  services.tdarr.nodes.main = {
+    serverURL = "http://192.168.1.100:9266";
+    serverIP = "192.168.1.100";
+    serverPort = 9266;
+  };
+}
+```
+
 ### IPv6 Support {#module-services-tdarr-networking-ipv6}
 
 Enable dual-stack networking for IPv4 and IPv6 support:
@@ -273,6 +291,8 @@ Tdarr's distributed architecture allows running nodes on separate machines from
 {
   services.tdarr.nodes.remote-worker = {
     serverURL = "http://192.168.1.100:8266";
+    serverIP = "192.168.1.100";
+    serverPort = 8266;
     environmentFile = "/run/secrets/tdarr-node-env";
     workers = {
       transcodeCPU = 4;
@@ -283,5 +303,11 @@ Tdarr's distributed architecture allows running nodes on separate machines from
 ```
 
 ::: {.note}
-Ensure the server's firewall allows incoming connections on the configured ports. Both server and nodes must have access to the same media and transcode cache paths (for mapped nodes).
+`serverIP` and `serverPort` must be set alongside `serverURL` for remote nodes.
+Even though these fields are deprecated upstream, the node binary uses them for
+internal API calls and will attempt `0.0.0.0` if they are absent.
+
+Ensure the server's firewall allows incoming connections on the configured
+ports. Both server and nodes must have access to the same media and transcode
+cache paths (for mapped nodes).
 :::
