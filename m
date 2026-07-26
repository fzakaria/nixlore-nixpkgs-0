From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 01:14:24 +0000
Message-ID: <545814.patch.38458de56fe4@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814/commits/38458de56fe43005701b7c4509e7a2c76899c286
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2611.section.md   |   5 +
 nixos/modules/module-list.nix                 |   2 +
 .../services/networking/freenet-core.md       |  26 +++
 .../services/networking/freenet-core.nix      | 188 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/freenet-core.nix                  |  23 +++
 pkgs/by-name/fr/freenet-core/package.nix      |   8 +-
 8 files changed, 258 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/networking/freenet-core.md
 create mode 100644 nixos/modules/services/networking/freenet-core.nix
 create mode 100644 nixos/tests/freenet-core.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index f46a3c58de6c..ec111cb45a82 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -89,6 +89,12 @@
   "module-services-cliproxyapi-authentication-management-api": [
     "index.html#module-services-cliproxyapi-authentication-management-api"
   ],
+  "module-services-freenet-core": [
+    "index.html#module-services-freenet-core"
+  ],
+  "module-services-freenet-core-quick-start": [
+    "index.html#module-services-freenet-core-quick-start"
+  ],
   "module-services-keycloak-unix-socket": [
     "index.html#module-services-keycloak-unix-socket"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 7bfb43ae3aa1..b4a846b058b3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,11 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
+- [Freenet](https://freenet.org/), a peer-to-peer platform for decentralized
+  applications, is now available as
+  [services.freenet-core](#opt-services.freenet-core.enable). The `-core`
+  suffix distinguishes it from the existing Java/Hyphanet service.
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Zerobyte](https://github.com/nicotsx/zerobyte), backup automation for self-hosters built on top of restic, with a web interface to schedule, manage and monitor encrypted backups. Available as [services.zerobyte](#opt-services.zerobyte.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa64e6e20686..64ff9f5b77d1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1245,6 +1245,8 @@
   ./services/networking/firezone/relay.nix
   ./services/networking/firezone/server.nix
   ./services/networking/flannel.nix
+  ./services/networking/freenet-core.nix
+  ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
   ./services/networking/frp.nix
   ./services/networking/frr.nix
diff --git a/nixos/modules/services/networking/freenet-core.md b/nixos/modules/services/networking/freenet-core.md
new file mode 100644
index 000000000000..564819de926a
--- /dev/null
+++ b/nixos/modules/services/networking/freenet-core.md
@@ -0,0 +1,26 @@
+# Freenet {#module-services-freenet-core}
+
+[Freenet](https://freenet.org/) is a peer-to-peer platform for decentralized
+applications.
+
+## Quick start {#module-services-freenet-core-quick-start}
+
+```nix
+{
+  services.freenet-core = {
+    enable = true;
+    openFirewall = true;
+  };
+}
+```
+
+This starts a Freenet node, opens its peer-to-peer UDP port, and makes the web
+interface available at <http://127.0.0.1:7509/>.
+
+The web interface only listens on the loopback address by default. Set
+{option}`services.freenet-core.websocketAddress` explicitly to expose it to
+other hosts.
+
+Freenet's built-in updater is disabled because the package is managed by Nix.
+The module creates the configured data, configuration, and log directories with
+permissions restricted to the service user.
diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
new file mode 100644
index 000000000000..c8b943b024a5
--- /dev/null
+++ b/nixos/modules/services/networking/freenet-core.nix
@@ -0,0 +1,188 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.freenet-core;
+
+  command = [
+    (lib.getExe cfg.package)
+    "network"
+    "--disable-auto-update"
+    "--config-dir=${cfg.configDir}"
+    "--data-dir=${cfg.dataDir}"
+    "--log-dir=${cfg.logDir}"
+    "--network-address=${cfg.networkAddress}"
+    "--network-port=${toString cfg.networkPort}"
+    "--ws-api-address=${cfg.websocketAddress}"
+    "--ws-api-port=${toString cfg.websocketPort}"
+  ]
+  ++ cfg.extraArgs;
+in
+{
+  options.services.freenet-core = {
+    enable = lib.mkEnableOption "Freenet node";
+
+    package = lib.mkPackageOption pkgs "freenet-core" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "freenet-core";
+      example = "freenet";
+      description = "User account under which Freenet runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "freenet-core";
+      example = "freenet";
+      description = "Group under which Freenet runs.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/freenet-core";
+      example = "/srv/freenet-core";
+      description = "Directory used to store Freenet node data.";
+    };
+
+    configDir = lib.mkOption {
+      type = lib.types.path;
+      default = "${cfg.dataDir}/config";
+      defaultText = lib.literalExpression ''"''${config.services.freenet-core.dataDir}/config"'';
+      example = "/srv/freenet-core/config";
+      description = "Directory used to store Freenet configuration.";
+    };
+
+    logDir = lib.mkOption {
+      type = lib.types.path;
+      default = "${cfg.dataDir}/logs";
+      defaultText = lib.literalExpression ''"''${config.services.freenet-core.dataDir}/logs"'';
+      example = "/var/log/freenet-core";
+      description = "Directory used to store Freenet logs.";
+    };
+
+    networkAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "::";
+      example = "0.0.0.0";
+      description = "Address on which the Freenet peer-to-peer transport listens.";
+    };
+
+    networkPort = lib.mkOption {
+      type = lib.types.port;
+      default = 31337;
+      example = 31338;
+      description = "UDP port on which the Freenet peer-to-peer transport listens.";
+    };
+
+    websocketAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "::1";
+      description = "Address on which the Freenet HTTP and WebSocket API listens.";
+    };
+
+    websocketPort = lib.mkOption {
+      type = lib.types.port;
+      default = 7509;
+      example = 7510;
+      description = "TCP port on which the Freenet HTTP and WebSocket API listens.";
+    };
+
+    nice = lib.mkOption {
+      type = lib.types.ints.between (-20) 19;
+      default = 10;
+      example = 5;
+      description = "Nice level for the Freenet process.";
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        RUST_LOG = "freenet=debug";
+      };
+      description = "Environment variables passed to the Freenet process.";
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--telemetry-enabled"
+        "--total-bandwidth-limit=10000000"
+      ];
+      description = "Additional command-line arguments passed to Freenet.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = "Whether to open the Freenet peer-to-peer UDP port in the firewall.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.networkPort ];
+
+    systemd.tmpfiles.settings."10-freenet-core" = {
+      ${cfg.dataDir}.d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0700";
+      };
+      ${cfg.configDir}.d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0700";
+      };
+      ${cfg.logDir}.d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0700";
+      };
+    };
+
+    systemd.services.freenet-core = {
+      description = "Freenet node";
+      documentation = [ "https://freenet.org/" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.environment;
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs command;
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+        Nice = cfg.nice;
+        UMask = "0077";
+        Restart = "on-failure";
+        RestartSec = 10;
+        TimeoutStopSec = 45;
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "freenet-core") {
+      freenet-core = {
+        isSystemUser = true;
+        group = cfg.group;
+        description = "Freenet node user";
+        home = cfg.dataDir;
+        createHome = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "freenet-core") {
+      freenet-core = { };
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.LisaScheers ];
+  meta.doc = ./freenet-core.md;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 538af4363980..b26b068b3df9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -718,6 +718,7 @@ in
     inherit runTest;
     forgejoPackage = pkgsLinux.forgejo-lts;
   };
+  freenet-core = runTest ./freenet-core.nix;
   freescout = import ./freescout {
     inherit runTest;
   };
diff --git a/nixos/tests/freenet-core.nix b/nixos/tests/freenet-core.nix
new file mode 100644
index 000000000000..62ca03e08d4c
--- /dev/null
+++ b/nixos/tests/freenet-core.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+
+{
+  name = "freenet-core";
+
+  meta.maintainers = [ lib.maintainers.LisaScheers ];
+
+  nodes.machine.services.freenet-core = {
+    enable = true;
+    extraArgs = [
+      "--skip-load-from-network"
+      "--is-gateway"
+      "--public-network-address=127.0.0.1"
+      "--public-network-port=31337"
+    ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("freenet-core.service")
+    machine.wait_for_open_port(7509)
+    machine.succeed("curl --fail http://127.0.0.1:7509/")
+  '';
+}
diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
index fa3ec386d8e7..e3db06756ebf 100644
--- a/pkgs/by-name/fr/freenet-core/package.nix
+++ b/pkgs/by-name/fr/freenet-core/package.nix
@@ -8,6 +8,7 @@
   versionCheckHook,
   rustc,
   nix-update-script,
+  nixosTests,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "freenet-core";
@@ -39,7 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # worth trying to skip specific ones
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) freenet-core;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Peer-to-peer platform for decentralized applications";
