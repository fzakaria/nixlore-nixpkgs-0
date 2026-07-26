From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/freenet-core: tighten service integration
Date: Sun, 26 Jul 2026 01:14:26 +0000
Message-ID: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814/commits/6d90761131fd30fc4f385310bbf8358966dc54a0
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Route the web-app cache through systemd's CacheDirectory and send service logs to the journal. Add the suggested syscall and address-family restrictions while documenting the JIT exception and NAT requirements.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../modules/services/networking/freenet-core.md | 17 +++++++++++++----
 .../services/networking/freenet-core.nix        | 13 +++++++++----
 nixos/tests/freenet-core.nix                    |  5 ++++-
 3 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/freenet-core.md b/nixos/modules/services/networking/freenet-core.md
index 4a087b3a9ccd..93c3d987fe96 100644
--- a/nixos/modules/services/networking/freenet-core.md
+++ b/nixos/modules/services/networking/freenet-core.md
@@ -17,11 +17,18 @@ applications.
 This starts a Freenet node, opens its peer-to-peer UDP port, and makes the web
 interface available at <http://127.0.0.1:7509/>.
 
-Nodes connect through existing gateways by default. To operate a publicly
-reachable gateway instead, enable
+Nodes connect through existing gateways by default and attempt UDP hole
+punching, so they do not normally need to accept unsolicited traffic from the
+public Internet. Symmetric NAT and carrier-grade NAT can still prevent direct
+connections.
+
+To operate a publicly reachable gateway instead, enable
 {option}`services.freenet-core.gateway.enable` and set
 {option}`services.freenet-core.gateway.publicAddress`. The advertised public
-port defaults to the peer-to-peer listener port.
+port defaults to the peer-to-peer listener port. The
+{option}`services.freenet-core.openFirewall` option only configures the NixOS
+host firewall; forward the advertised UDP port through any upstream router or
+NAT and ensure that the advertised address is publicly reachable.
 
 The web interface only listens on the loopback address by default. Set
 {option}`services.freenet-core.websocketAddress` explicitly to expose it to
@@ -29,4 +36,6 @@ other hosts.
 
 Freenet's built-in updater is disabled because the package is managed by Nix.
 The service runs as a dynamic user. systemd manages its private state in
-{file}`/var/lib/freenet-core` and logs in {file}`/var/log/freenet-core`.
+{file}`/var/lib/freenet-core` and its disposable web-application cache in
+{file}`/var/cache/freenet-core`. Service logs are available through
+`journalctl -u freenet-core`.
diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
index c0acad1f8923..7ae1716ab3e2 100644
--- a/nixos/modules/services/networking/freenet-core.nix
+++ b/nixos/modules/services/networking/freenet-core.nix
@@ -9,7 +9,7 @@ let
   cfg = config.services.freenet-core;
   stateDir = "/var/lib/freenet-core";
   configDir = "${stateDir}/config";
-  logDir = "/var/log/freenet-core";
+  cacheDir = "/var/cache/freenet-core";
 
   command = [
     (lib.getExe cfg.package)
@@ -17,7 +17,6 @@ let
     "--disable-auto-update"
     "--config-dir=${configDir}"
     "--data-dir=${stateDir}"
-    "--log-dir=${logDir}"
     "--network-address=${cfg.networkAddress}"
     "--network-port=${toString cfg.networkPort}"
     "--ws-api-address=${cfg.websocketAddress}"
@@ -125,7 +124,9 @@ in
       wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       environment = {
+        FREENET_LOG_TO_STDERR = "1";
         HOME = stateDir;
+        XDG_CACHE_HOME = cacheDir;
       }
       // cfg.environment;
       serviceConfig = {
@@ -135,8 +136,8 @@ in
         DynamicUser = true;
         StateDirectory = "freenet-core";
         StateDirectoryMode = "0700";
-        LogsDirectory = "freenet-core";
-        LogsDirectoryMode = "0700";
+        CacheDirectory = "freenet-core";
+        CacheDirectoryMode = "0700";
         WorkingDirectory = stateDir;
         Nice = cfg.nice;
         LimitNOFILE = 65536;
@@ -149,6 +150,8 @@ in
 
         CapabilityBoundingSet = "";
         LockPersonality = true;
+        # Freenet JIT-compiles WebAssembly contracts.
+        MemoryDenyWriteExecute = false;
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateTmp = true;
@@ -164,6 +167,7 @@ in
         ProtectSystem = "strict";
         RemoveIPC = true;
         RestrictAddressFamilies = [
+          "AF_UNIX"
           "AF_INET"
           "AF_INET6"
         ];
@@ -171,6 +175,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
       };
     };
   };
diff --git a/nixos/tests/freenet-core.nix b/nixos/tests/freenet-core.nix
index 431385b7cc1e..6a879924d8e0 100644
--- a/nixos/tests/freenet-core.nix
+++ b/nixos/tests/freenet-core.nix
@@ -19,7 +19,10 @@
     machine.wait_for_open_port(7509)
     machine.succeed("curl --fail http://127.0.0.1:7509/")
     machine.succeed("test $(systemctl show freenet-core.service -P DynamicUser) = yes")
+    machine.succeed("test $(systemctl show freenet-core.service -P MemoryDenyWriteExecute) = no")
+    machine.succeed("systemctl show freenet-core.service -P RestrictAddressFamilies | grep -w AF_UNIX")
     machine.succeed("test -d /var/lib/freenet-core")
-    machine.succeed("test -d /var/log/freenet-core")
+    machine.succeed("test -d /var/cache/freenet-core")
+    machine.succeed("journalctl -u freenet-core.service -o cat | grep INFO >/dev/null")
   '';
 }
