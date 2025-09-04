From: "Leni Aniva" <a@leni.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/concourse: camel case options
Date: Thu, 04 Sep 2025 04:55:40 +0000
Message-ID: <440052.patch.452eb6c51717@nixpkgs.nixlore.dev>
In-Reply-To: <440052@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052/commits/452eb6c517176ba1b916e7128959d0b76ac481c5
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/concourse/web.nix  | 59 ++++++++-----------
 .../concourse/worker.nix                      | 50 ++++++++--------
 nixos/tests/concourse.nix                     | 28 ++++-----
 3 files changed, 65 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
index 9820a0494d38..f34bc3fbbc56 100644
--- a/nixos/modules/services/continuous-integration/concourse/web.nix
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -5,12 +5,12 @@
   ...
 }:
 let
-  cfg = config.services.concourse-web;
+  cfg = config.services.concourse.web;
 in
 {
   meta.maintainers = with lib.maintainers; [ lenianiva ];
 
-  options.services.concourse-web = {
+  options.services.concourse.web = {
     enable = lib.mkEnableOption "A container-based automation system written in Go. (The web server part)";
     package = lib.mkPackageOption pkgs [ "concourse" "executable" ] { };
     user = lib.mkOption {
@@ -18,52 +18,47 @@ in
       default = "concourse";
       description = "User account under which concourse runs.";
     };
-    session-signing-key = lib.mkOption {
+    sessionSigningKey = lib.mkOption {
       type = lib.types.nullOr lib.types.str;
       default = null;
       description = "Path to session signing private key";
     };
-    auto-restart = lib.mkOption {
+    autoRestart = lib.mkOption {
       type = lib.types.bool;
       default = true;
       description = "Automatically restart failed servers";
     };
     network = {
-      peer-address = lib.mkOption {
+      peerAddress = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "Address to reach this `web` node from another `web` node";
       };
-      bind-port = lib.mkOption {
+      bindPort = lib.mkOption {
         type = lib.types.int;
         default = 8080;
         description = "Web interface bind port";
       };
-      external-url = lib.mkOption {
+      externalUrl = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "URL visible from the outside accessible by Concourse users";
       };
-      api-max-conns = lib.mkOption {
+      apiMaxConns = lib.mkOption {
         type = lib.types.int;
         default = 10;
         description = "Maximum number of API connections";
       };
-      backend-max-conns = lib.mkOption {
+      backendMaxConns = lib.mkOption {
         type = lib.types.int;
         default = 50;
         description = "Maximum number of backend connections";
       };
-      cluster-name = lib.mkOption {
+      clusterName = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "Name of this cluster";
       };
-      p2p-volume-streaming = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Set to true to let the workers use p2p volume streaming.";
-      };
     };
     postgres = {
       host = lib.mkOption {
@@ -99,21 +94,21 @@ in
       };
     };
     tsa = {
-      bind-ip = lib.mkOption {
+      bindIP = lib.mkOption {
         type = lib.types.str;
         default = "0.0.0.0";
         description = "TSA binding ip";
       };
-      bind-port = lib.mkOption {
+      bindPort = lib.mkOption {
         type = lib.types.nullOr lib.types.int;
         default = 2222;
         description = "TSA binding port";
       };
-      host-key = lib.mkOption {
+      hostKey = lib.mkOption {
         type = lib.types.str;
         description = "Path to TSA host key";
       };
-      authorized-keys = lib.mkOption {
+      authorizedKeys = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "Path to TSA authorized keys";
@@ -174,7 +169,7 @@ in
           ConfigurationDirectory = "concourse-web";
           EnvironmentFile = cfg.environmentFile;
           ExecStart = "${cfg.package}/bin/concourse web ${cfg.args}";
-          Restart = if cfg.auto-restart then "on-failure" else "no";
+          Restart = if cfg.autoRestart then "on-failure" else "no";
           RestartSec = 15;
           CapabilityBoundingSet = "";
           # Security
@@ -202,25 +197,23 @@ in
           SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
         };
         environment = {
-          CONCOURSE_BIND_PORT = toString cfg.network.bind-port;
-          CONCOURSE_PEER_ADDRESS = cfg.network.peer-address;
-          CONCOURSE_EXTERNAL_URL = cfg.network.external-url;
-          CONCOURSE_API_MAX_CONNS = lib.mapNullable toString cfg.network.api-max-conns;
-          CONCOURSE_BACKEND_MAX_CONNS = lib.mapNullable toString cfg.network.backend-max-conns;
-          CONCOURSE_CLUSTER_NAME = cfg.network.cluster-name;
+          CONCOURSE_BIND_PORT = toString cfg.network.bindPort;
+          CONCOURSE_PEER_ADDRESS = cfg.network.peerAddress;
+          CONCOURSE_EXTERNAL_URL = cfg.network.externalUrl;
+          CONCOURSE_API_MAX_CONNS = lib.mapNullable toString cfg.network.apiMaxConns;
+          CONCOURSE_BACKEND_MAX_CONNS = lib.mapNullable toString cfg.network.backendMaxConns;
+          CONCOURSE_CLUSTER_NAME = cfg.network.clusterName;
 
           CONCOURSE_POSTGRES_PORT = toString cfg.postgres.port;
           CONCOURSE_POSTGRES_SOCKET = cfg.postgres.socket;
           CONCOURSE_POSTGRES_DATABASE = cfg.postgres.database;
           CONCOURSE_POSTGRES_USER = cfg.postgres.user;
           CONCOURSE_POSTGRES_PASSWORD = cfg.postgres.password;
-          CONCOURSE_SESSION_SIGNING_KEY = cfg.session-signing-key;
-          CONCOURSE_TSA_BIND_IP = cfg.tsa.bind-ip;
-          CONCOURSE_TSA_BIND_PORT = toString cfg.tsa.bind-port;
-          CONCOURSE_TSA_HOST_KEY = cfg.tsa.host-key;
-          CONCOURSE_TSA_AUTHORIZED_KEYS = cfg.tsa.authorized-keys;
-
-          CONCOURSE_ENABLE_P2P_VOLUME_STREAMING = toString cfg.network.p2p-volume-streaming;
+          CONCOURSE_SESSION_SIGNING_KEY = cfg.sessionSigningKey;
+          CONCOURSE_TSA_BIND_IP = cfg.tsa.bindIP;
+          CONCOURSE_TSA_BIND_PORT = toString cfg.tsa.bindPort;
+          CONCOURSE_TSA_HOST_KEY = cfg.tsa.hostKey;
+          CONCOURSE_TSA_AUTHORIZED_KEYS = cfg.tsa.authorizedKeys;
         }
         // cfg.environment;
       };
diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index 72336316d22d..9f78af6cb79d 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -5,14 +5,14 @@
   ...
 }:
 let
-  cfg = config.services.concourse-worker;
+  cfg = config.services.concourse.worker;
   useContainerd = cfg.runtime.type == "containerd";
   useGuardian = cfg.runtime.type == "guardian";
 in
 {
   meta.maintainers = with lib.maintainers; [ lenianiva ];
 
-  options.services.concourse-worker = {
+  options.services.concourse.worker = {
     enable = lib.mkEnableOption "A container-based automation system written in Go. (The worker part)";
     package = lib.mkPackageOption pkgs [ "concourse" "executable" ] { };
     auto-restart = lib.mkOption {
@@ -30,12 +30,12 @@ in
       default = null;
       description = "Team for this worker";
     };
-    work-dir = lib.mkOption {
+    workDir = lib.mkOption {
       type = lib.types.str;
       default = "/var/lib/concourse";
       description = "Work directory, which should be backed by sufficient storage.";
     };
-    resource-types = lib.mkOption {
+    resourceTypes = lib.mkOption {
       type = lib.types.nullOr lib.types.str;
       default = null;
       description = "Path to advertised resource types";
@@ -46,27 +46,27 @@ in
         default = "127.0.0.1:2222";
         description = "Host";
       };
-      public-key = lib.mkOption {
+      publicKey = lib.mkOption {
         type = lib.types.str;
         description = "Public key";
       };
-      worker-private-key = lib.mkOption {
+      workerPrivateKey = lib.mkOption {
         type = lib.types.str;
         description = "Private key for this worker";
       };
     };
     p2p = {
-      bind-ip = lib.mkOption {
+      bindIP = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "IP for P2P Worker Volume Sharing";
       };
-      interface-name-pattern = lib.mkOption {
+      interfaceNamePattern = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "Regex to match a network interface";
       };
-      interface-family = lib.mkOption {
+      interfaceFamily = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = "4";
         description = "Set to 4 for IPv4 interface, 6 for IPv6";
@@ -87,12 +87,12 @@ in
         default = null;
         description = "Path to runtime server executable";
       };
-      dns-server = lib.mkOption {
+      dnsServer = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "DNS Server for the runtime";
       };
-      config = lib.mkOption {
+      configFile = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = "Path to a config file for the backend";
@@ -145,13 +145,13 @@ in
         ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;
         serviceConfig = {
           # Worker must be run as root, because it needs to launch containers
-          #WorkingDirectory = cfg.work-dir;
-          StateDirectory = cfg.work-dir;
+          #WorkingDirectory = cfg.workDir;
+          StateDirectory = cfg.workDir;
           StateDirectoryMode = "0777";
           #UMask = "0007";
           ConfigurationDirectory = "concourse-worker";
           EnvironmentFile = cfg.environmentFile;
-          ExecStart = "${cfg.package}/bin/concourse worker ${cfg.args}";
+          ExecStart = "${cfg.package.override { withWebUI = false; }}/bin/concourse worker ${cfg.args}";
           Restart = if cfg.auto-restart then "on-failure" else "no";
           RestartSec = 15;
 
@@ -189,32 +189,32 @@ in
           #SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
         };
         environment = {
-          CONCOURSE_WORK_DIR = cfg.work-dir;
+          CONCOURSE_WORK_DIR = cfg.workDir;
           CONCOURSE_TAG = cfg.tag;
           CONCOURSE_TEAM = cfg.team;
 
           CONCOURSE_TSA_HOST = cfg.tsa.host;
-          CONCOURSE_TSA_PUBLIC_KEY = cfg.tsa.public-key;
-          CONCOURSE_TSA_WORKER_PRIVATE_KEY = cfg.tsa.worker-private-key;
+          CONCOURSE_TSA_PUBLIC_KEY = cfg.tsa.publicKey;
+          CONCOURSE_TSA_WORKER_PRIVATE_KEY = cfg.tsa.workerPrivateKey;
 
-          CONCOURSE_BAGGAGECLAIM_BIND_IP = cfg.p2p.bind-ip;
-          CONCOURSE_BAGGAGECLAIM_P2P_INTERFACE_NAME_PATTERN = cfg.p2p.interface-name-pattern;
-          CONCOURSE_BAGGAGECLAIM_P2P_INTERFACE_FAMILY = cfg.p2p.interface-family;
+          CONCOURSE_BAGGAGECLAIM_BIND_IP = cfg.p2p.bindIP;
+          CONCOURSE_BAGGAGECLAIM_P2P_INTERFACE_NAME_PATTERN = cfg.p2p.interfaceNamePattern;
+          CONCOURSE_BAGGAGECLAIM_P2P_INTERFACE_FAMILY = cfg.p2p.interfaceFamily;
 
           CONCOURSE_RUNTIME = cfg.runtime.type;
-          CONCOURSE_RESOURCE_TYPES = lib.defaultTo "${pkgs.concourse.resource-types}" cfg.resource-types;
+          CONCOURSE_RESOURCE_TYPES = lib.defaultTo "${pkgs.concourse.resource-types}" cfg.resourceTypes;
         }
         // lib.ifEnable useContainerd {
           CONCOURSE_CONTAINERD_BIN = lib.defaultTo "${pkgs.containerd}/bin/containerd" cfg.runtime.bin;
           CONCOURSE_CONTAINERD_INIT_BIN = "${pkgs.concourse.init}/init";
-          CONCOURSE_CONTAINERD_CONFIG = cfg.runtime.config;
-          CONCOURSE_CONTAINERD_DNS_SERVER = cfg.runtime.dns-server;
+          CONCOURSE_CONTAINERD_CONFIG = cfg.runtime.configFile;
+          CONCOURSE_CONTAINERD_DNS_SERVER = cfg.runtime.dnsServer;
           CONCOURSE_CONTAINERD_CNI_PLUGINS_DIR = "${pkgs.cni-plugins}/bin";
         }
         // lib.ifEnable useGuardian {
           CONCOURSE_GARDEN_BIN = cfg.runtime.bin;
-          CONCOURSE_GARDEN_CONFIG = cfg.runtime.config;
-          CONCOURSE_GARDEN_DNS_SERVER = cfg.runtime.dns-server;
+          CONCOURSE_GARDEN_CONFIG = cfg.runtime.configFile;
+          CONCOURSE_GARDEN_DNS_SERVER = cfg.runtime.dnsServer;
         }
         // cfg.environment;
       };
diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
index 20c30f9d863f..77d4a05bc729 100644
--- a/nixos/tests/concourse.nix
+++ b/nixos/tests/concourse.nix
@@ -115,7 +115,7 @@ in
       { config, pkgs, ... }:
       {
         users = {
-          users.${config.services.concourse-web.user} = {
+          users.${config.services.concourse.web.user} = {
             description = "Concourse service";
             isSystemUser = true;
             group = "staff";
@@ -132,20 +132,20 @@ in
         };
         services = {
           openssh.enable = true;
-          concourse-web = {
+          concourse.web = {
             enable = true;
             postgres = {
               inherit database password;
               user = username;
             };
-            auto-restart = false;
-            network.bind-port = serverPort;
-            session-signing-key = "${session-signing-key}";
+            autoRestart = false;
+            network.bindPort = serverPort;
+            sessionSigningKey = "${session-signing-key}";
             tsa = {
-              bind-ip = "0.0.0.0";
-              bind-port = serverTSAPort;
-              host-key = "${tsa-host-key}";
-              authorized-keys = "${worker-key-pub}";
+              bindIP = "0.0.0.0";
+              bindPort = serverTSAPort;
+              hostKey = "${tsa-host-key}";
+              authorizedKeys = "${worker-key-pub}";
             };
             environment = {
               CONCOURSE_ADD_LOCAL_USER = "${ccusername}:${ccpassword}";
@@ -200,21 +200,21 @@ in
       { config, pkgs, ... }:
       {
         services = {
-          concourse-worker = {
+          concourse.worker = {
             enable = true;
             auto-restart = false;
             tsa = {
               host = "${ip.server}:${toString serverTSAPort}";
-              public-key = "${tsa-host-key-pub}";
-              worker-private-key = "${worker-key}";
+              publicKey = "${tsa-host-key-pub}";
+              workerPrivateKey = "${worker-key}";
             };
             runtime = {
               type = "containerd";
               #config = "${guardian-config}";
             };
             environment = {
-              CONCOURSE_BIND_IP = "127.0.0.1";
-              CONCOURSE_BIND_PORT = "9001";
+              #CONCOURSE_BIND_IP = "127.0.0.1";
+              #CONCOURSE_BIND_PORT = "9001";
               #CONCOURSE_GARDEN_EXTERNAL_IP = ip.worker;
               CONCOURSE_CONTAINERD_EXTERNAL_IP = ip.worker;
               #CONCOURSE_CONTAINERD_DNS_PROXY_ENABLE = "true";
