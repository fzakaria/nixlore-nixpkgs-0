From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/freenet-core: address review feedback
Date: Sun, 26 Jul 2026 01:14:25 +0000
Message-ID: <545814.patch.9c3c096a7739@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814/commits/9c3c096a7739d51fdc89c6552b4d64e7e58541c0
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../manual/release-notes/rl-2611.section.md   |   9 +-
 .../services/networking/freenet-core.md       |  10 +-
 .../services/networking/freenet-core.nix      | 142 +++++++++---------
 nixos/tests/freenet-core.nix                  |  14 +-
 pkgs/by-name/fr/freenet-core/package.nix      |   2 +-
 5 files changed, 89 insertions(+), 88 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b4a846b058b3..2426392dea33 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,10 +32,11 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
-- [Freenet](https://freenet.org/), a peer-to-peer platform for decentralized
-  applications, is now available as
-  [services.freenet-core](#opt-services.freenet-core.enable). The `-core`
-  suffix distinguishes it from the existing Java/Hyphanet service.
+- The ground-up Rust implementation of [Freenet](https://freenet.org/), formerly
+  called Locutus, is now available as
+  [services.freenet-core](#opt-services.freenet-core.enable). It is not
+  compatible with [Hyphanet](https://www.hyphanet.org/), the Java project
+  formerly named Freenet, which remains available as `services.freenet`.
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
diff --git a/nixos/modules/services/networking/freenet-core.md b/nixos/modules/services/networking/freenet-core.md
index 564819de926a..4a087b3a9ccd 100644
--- a/nixos/modules/services/networking/freenet-core.md
+++ b/nixos/modules/services/networking/freenet-core.md
@@ -17,10 +17,16 @@ applications.
 This starts a Freenet node, opens its peer-to-peer UDP port, and makes the web
 interface available at <http://127.0.0.1:7509/>.
 
+Nodes connect through existing gateways by default. To operate a publicly
+reachable gateway instead, enable
+{option}`services.freenet-core.gateway.enable` and set
+{option}`services.freenet-core.gateway.publicAddress`. The advertised public
+port defaults to the peer-to-peer listener port.
+
 The web interface only listens on the loopback address by default. Set
 {option}`services.freenet-core.websocketAddress` explicitly to expose it to
 other hosts.
 
 Freenet's built-in updater is disabled because the package is managed by Nix.
-The module creates the configured data, configuration, and log directories with
-permissions restricted to the service user.
+The service runs as a dynamic user. systemd manages its private state in
+{file}`/var/lib/freenet-core` and logs in {file}`/var/log/freenet-core`.
diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
index c8b943b024a5..c0acad1f8923 100644
--- a/nixos/modules/services/networking/freenet-core.nix
+++ b/nixos/modules/services/networking/freenet-core.nix
@@ -7,19 +7,27 @@
 
 let
   cfg = config.services.freenet-core;
+  stateDir = "/var/lib/freenet-core";
+  configDir = "${stateDir}/config";
+  logDir = "/var/log/freenet-core";
 
   command = [
     (lib.getExe cfg.package)
     "network"
     "--disable-auto-update"
-    "--config-dir=${cfg.configDir}"
-    "--data-dir=${cfg.dataDir}"
-    "--log-dir=${cfg.logDir}"
+    "--config-dir=${configDir}"
+    "--data-dir=${stateDir}"
+    "--log-dir=${logDir}"
     "--network-address=${cfg.networkAddress}"
     "--network-port=${toString cfg.networkPort}"
     "--ws-api-address=${cfg.websocketAddress}"
     "--ws-api-port=${toString cfg.websocketPort}"
   ]
+  ++ lib.optionals cfg.gateway.enable [
+    "--is-gateway"
+    "--public-network-address=${cfg.gateway.publicAddress}"
+    "--public-network-port=${toString cfg.gateway.publicPort}"
+  ]
   ++ cfg.extraArgs;
 in
 {
@@ -28,43 +36,6 @@ in
 
     package = lib.mkPackageOption pkgs "freenet-core" { };
 
-    user = lib.mkOption {
-      type = lib.types.str;
-      default = "freenet-core";
-      example = "freenet";
-      description = "User account under which Freenet runs.";
-    };
-
-    group = lib.mkOption {
-      type = lib.types.str;
-      default = "freenet-core";
-      example = "freenet";
-      description = "Group under which Freenet runs.";
-    };
-
-    dataDir = lib.mkOption {
-      type = lib.types.path;
-      default = "/var/lib/freenet-core";
-      example = "/srv/freenet-core";
-      description = "Directory used to store Freenet node data.";
-    };
-
-    configDir = lib.mkOption {
-      type = lib.types.path;
-      default = "${cfg.dataDir}/config";
-      defaultText = lib.literalExpression ''"''${config.services.freenet-core.dataDir}/config"'';
-      example = "/srv/freenet-core/config";
-      description = "Directory used to store Freenet configuration.";
-    };
-
-    logDir = lib.mkOption {
-      type = lib.types.path;
-      default = "${cfg.dataDir}/logs";
-      defaultText = lib.literalExpression ''"''${config.services.freenet-core.dataDir}/logs"'';
-      example = "/var/log/freenet-core";
-      description = "Directory used to store Freenet logs.";
-    };
-
     networkAddress = lib.mkOption {
       type = lib.types.str;
       default = "::";
@@ -79,6 +50,23 @@ in
       description = "UDP port on which the Freenet peer-to-peer transport listens.";
     };
 
+    gateway = {
+      enable = lib.mkEnableOption "Freenet gateway mode";
+
+      publicAddress = lib.mkOption {
+        type = lib.types.str;
+        example = "198.51.100.10";
+        description = "Publicly reachable address advertised by this gateway.";
+      };
+
+      publicPort = lib.mkOption {
+        type = lib.types.port;
+        default = cfg.networkPort;
+        defaultText = lib.literalExpression "config.services.freenet-core.networkPort";
+        description = "Publicly reachable UDP port advertised by this gateway.";
+      };
+    };
+
     websocketAddress = lib.mkOption {
       type = lib.types.str;
       default = "127.0.0.1";
@@ -130,57 +118,61 @@ in
   config = lib.mkIf cfg.enable {
     networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.networkPort ];
 
-    systemd.tmpfiles.settings."10-freenet-core" = {
-      ${cfg.dataDir}.d = {
-        user = cfg.user;
-        group = cfg.group;
-        mode = "0700";
-      };
-      ${cfg.configDir}.d = {
-        user = cfg.user;
-        group = cfg.group;
-        mode = "0700";
-      };
-      ${cfg.logDir}.d = {
-        user = cfg.user;
-        group = cfg.group;
-        mode = "0700";
-      };
-    };
-
     systemd.services.freenet-core = {
       description = "Freenet node";
       documentation = [ "https://freenet.org/" ];
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = cfg.environment;
+      environment = {
+        HOME = stateDir;
+      }
+      // cfg.environment;
       serviceConfig = {
+        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${configDir}";
         ExecStart = lib.escapeShellArgs command;
-        User = cfg.user;
-        Group = cfg.group;
-        WorkingDirectory = cfg.dataDir;
+        User = "freenet-core";
+        DynamicUser = true;
+        StateDirectory = "freenet-core";
+        StateDirectoryMode = "0700";
+        LogsDirectory = "freenet-core";
+        LogsDirectoryMode = "0700";
+        WorkingDirectory = stateDir;
         Nice = cfg.nice;
+        LimitNOFILE = 65536;
         UMask = "0077";
         Restart = "on-failure";
+        # Exit 42 also signals a fatal listener failure and must remain restartable.
+        RestartPreventExitStatus = [ 43 ];
         RestartSec = 10;
         TimeoutStopSec = 45;
-      };
-    };
 
-    users.users = lib.mkIf (cfg.user == "freenet-core") {
-      freenet-core = {
-        isSystemUser = true;
-        group = cfg.group;
-        description = "Freenet node user";
-        home = cfg.dataDir;
-        createHome = true;
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
       };
     };
-
-    users.groups = lib.mkIf (cfg.group == "freenet-core") {
-      freenet-core = { };
-    };
   };
 
   meta.maintainers = [ lib.maintainers.LisaScheers ];
diff --git a/nixos/tests/freenet-core.nix b/nixos/tests/freenet-core.nix
index 62ca03e08d4c..431385b7cc1e 100644
--- a/nixos/tests/freenet-core.nix
+++ b/nixos/tests/freenet-core.nix
@@ -7,17 +7,19 @@
 
   nodes.machine.services.freenet-core = {
     enable = true;
-    extraArgs = [
-      "--skip-load-from-network"
-      "--is-gateway"
-      "--public-network-address=127.0.0.1"
-      "--public-network-port=31337"
-    ];
+    gateway = {
+      enable = true;
+      publicAddress = "127.0.0.1";
+    };
+    extraArgs = [ "--skip-load-from-network" ];
   };
 
   testScript = ''
     machine.wait_for_unit("freenet-core.service")
     machine.wait_for_open_port(7509)
     machine.succeed("curl --fail http://127.0.0.1:7509/")
+    machine.succeed("test $(systemctl show freenet-core.service -P DynamicUser) = yes")
+    machine.succeed("test -d /var/lib/freenet-core")
+    machine.succeed("test -d /var/log/freenet-core")
   '';
 }
diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
index e3db06756ebf..b49393ab9ee1 100644
--- a/pkgs/by-name/fr/freenet-core/package.nix
+++ b/pkgs/by-name/fr/freenet-core/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-n+Tj1zrCzAZ/7k+ZK9Wbw1L9xXZhkrOtGudZFvcDdPo=";
 
-  # No upstream fix exists yet; avoid embedding the build machine's wall-clock time.
+  # No upstream fix exists yet; see https://github.com/freenet/freenet-core/issues/4935.
   patches = [ ./use-source-date-epoch.patch ];
 
   cargoBuildFlags = [ "--package=freenet" ];
