From: =?utf-8?b?Sm9zw6ktUGF1bCBELg==?= <44802527+godelized@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Wed, 27 Aug 2025 20:42:48 +0000
Message-ID: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667/commits/b574e175e39bdadc3836b278d40116d4e5a45b6e
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/anubis.md  |  28 ++
 nixos/modules/services/networking/anubis.nix |  58 +++-
 nixos/tests/anubis.nix                       | 274 ++++++++++++++-----
 3 files changed, 284 insertions(+), 76 deletions(-)

diff --git a/nixos/modules/services/networking/anubis.md b/nixos/modules/services/networking/anubis.md
index 533ece7bfbd3..af5d3cf997bc 100644
--- a/nixos/modules/services/networking/anubis.md
+++ b/nixos/modules/services/networking/anubis.md
@@ -8,6 +8,34 @@ between a reverse proxy and the service to be protected.
 This module is designed to use Unix domain sockets as the socket paths can be automatically configured for multiple
 instances, but TCP sockets are also supported.
 
+Configuring multiple instances may look like the following.
+
+Notes:
+
+- Each instance as its runtime directory set to `anubis/anubis-<instance name>`.
+- When a single instance is declared with unix sockets, the runtime directory `anubis` is allowed for backward
+  compatibility.
+
+```nix
+{
+  services.anubis.instances."instance-1" = {
+    # Runtime directory: "anubis/anubis-instance-1".
+    settings = {
+      BIND = "/run/anubis/anubis-instance-1/anubis.sock";
+      TARGET = "http://localhost:8001";
+    };
+  };
+
+  services.anubis.instances."instance-2" = {
+    # Runtime directory: "anubis/anubis-instance-2".
+    settings = {
+      BIND = "/run/anubis/anubis-instance-2/anubis.sock";
+      TARGET = "http://localhost:8002";
+    };
+  };
+}
+```
+
 A minimal configuration with [nginx](#opt-services.nginx.enable) may look like the following:
 
 ```nix
diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index 968595d303d1..cb1ca0ee293e 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -12,6 +12,28 @@ let
   enabledInstances = lib.filterAttrs (_: conf: conf.enable) cfg.instances;
   instanceName = name: if name == "" then "anubis" else "anubis-${name}";
 
+  unixAddr = network: addr: lib.strings.optionalString (network == "unix") addr;
+  unixSocketAddrs =
+    settings:
+    lib.filter (x: x != "") [
+      (unixAddr settings.BIND_NETWORK settings.BIND)
+      (unixAddr settings.METRICS_BIND_NETWORK settings.METRICS_BIND)
+    ];
+
+  runtimeDirectoryPrefix = name: "/run/anubis/${instanceName name}/";
+  instanceUsesUnixSockets = instance: lib.length (unixSocketAddrs instance.settings) > 0;
+  instanceUsesDedicatedRuntimeDirectory =
+    name: instance:
+    lib.any (lib.hasPrefix (runtimeDirectoryPrefix name)) (unixSocketAddrs instance.settings);
+  useDedicatedRuntimeDirectory =
+    # Set when:
+    # - Multiple instances are configured to use unix sockets.
+    # - At least one instance uses the new runtime directory prefix: /run/anubis/anubis-<instance name>.
+    lib.count instanceUsesUnixSockets (lib.attrValues enabledInstances) > 1
+    || lib.any (attrs: instanceUsesDedicatedRuntimeDirectory attrs.name attrs.value) (
+      lib.attrsToList enabledInstances
+    );
+
   commonSubmodule =
     isDefault:
     let
@@ -185,6 +207,7 @@ let
         default = "/run/anubis/${instanceName name}.sock";
         description = ''
           The address that Anubis listens to. See Go's [`net.Listen`](https://pkg.go.dev/net#Listen) for syntax.
+          Use the prefix ${runtimeDirectoryPrefix "<instance name>"} when configuring multiple instances.
 
           Defaults to Unix domain sockets. To use TCP sockets, set this to a TCP address and `BIND_NETWORK` to `"tcp"`.
         '';
@@ -196,6 +219,7 @@ let
         description = ''
           The address Anubis' metrics server listens to. See Go's [`net.Listen`](https://pkg.go.dev/net#Listen) for
           syntax.
+          Use the prefix ${runtimeDirectoryPrefix "<instance name>"} when configuring multiple instances.
 
           The metrics server is enabled by default and may be disabled. However, due to implementation details, this is
           only possible by setting a command line flag. See {option}`services.anubis.defaultOptions.extraFlags` for an
@@ -245,6 +269,25 @@ in
   };
 
   config = lib.mkIf (enabledInstances != { }) {
+    warnings = [
+      "RuntimeDirectory is going to be migrated from `anubis` to `anubis/anubis-<instance name>`, update BIND and METRICS_BIND to ${runtimeDirectoryPrefix "<instance name>"} if using unix sockets"
+    ];
+
+    assertions =
+      let
+        validInstanceUnixSocketAddrs =
+          { name, value }:
+          lib.all (lib.hasPrefix (runtimeDirectoryPrefix name)) (unixSocketAddrs value.settings);
+      in
+      [
+        {
+          assertion =
+            !useDedicatedRuntimeDirectory
+            || lib.all validInstanceUnixSocketAddrs (lib.attrsToList enabledInstances);
+          message = "use the prefix ${runtimeDirectoryPrefix "<instance name>"} in BIND and METRICS_BIND when configuring multiple instances";
+        }
+      ];
+
     users.users = lib.mkIf (cfg.defaultOptions.user == "anubis") {
       anubis = {
         isSystemUser = true;
@@ -288,19 +331,14 @@ in
             (lib.singleton (lib.getExe cfg.package)) ++ instance.extraFlags
           );
           RuntimeDirectory =
-            if
-              lib.any (lib.hasPrefix "/run/anubis") (
-                with instance.settings;
-                [
-                  BIND
-                  METRICS_BIND
-                ]
-              )
-            then
+            if useDedicatedRuntimeDirectory then
+              "anubis/${instanceName name}"
+            else if instanceUsesUnixSockets instance then
+              # `dedicatedRuntimeDirectory = false`: /run/anubis may still be used.
+              # Warning: `anubis` will be deprecated eventually.
               "anubis"
             else
               null;
-
           # hardening
           NoNewPrivileges = true;
           CapabilityBoundingSet = null;
diff --git a/nixos/tests/anubis.nix b/nixos/tests/anubis.nix
index 761c31d6b8c6..b2b3b2f8fa82 100644
--- a/nixos/tests/anubis.nix
+++ b/nixos/tests/anubis.nix
@@ -1,4 +1,36 @@
 { lib, ... }:
+let
+  legacyBotPolicyJSON = ''
+    {
+      "bots": [
+        {
+          "import": "(data)/bots/_deny-pathological.yaml"
+        },
+        {
+          "import": "(data)/meta/ai-block-aggressive.yaml"
+        },
+        {
+          "import": "(data)/crawlers/_allow-good.yaml"
+        },
+        {
+          "import": "(data)/bots/aggressive-brazilian-scrapers.yaml"
+        },
+        {
+          "import": "(data)/common/keep-internet-working.yaml"
+        },
+        {
+          "name": "generic-browser",
+          "user_agent_regex": "Mozilla|Opera",
+          "action": "CHALLENGE"
+        }
+      ],
+      "dnsbl": false,
+      "status_codes": {
+        "CHALLENGE": 200,
+        "DENY": 200
+      }
+    }'';
+in
 {
   name = "anubis";
   meta.maintainers = with lib.maintainers; [
@@ -7,57 +39,75 @@
     ryand56
   ];
 
-  nodes.machine =
+  nodes.machineLegacy =
     { config, pkgs, ... }:
     {
       services.anubis = {
         defaultOptions = {
-          # Get default botPolicy
-          botPolicy = lib.importJSON "${config.services.anubis.package.src}/data/botPolicies.json";
+          botPolicy = builtins.fromJSON legacyBotPolicyJSON;
           settings = {
             DIFFICULTY = 3;
             USER_DEFINED_DEFAULT = true;
           };
         };
-        instances = {
-          "".settings = {
-            TARGET = "http://localhost:8080";
-            DIFFICULTY = 5;
-            USER_DEFINED_INSTANCE = true;
-          };
 
-          "tcp" = {
-            user = "anubis-tcp";
-            group = "anubis-tcp";
-            settings = {
-              TARGET = "http://localhost:8080";
-              BIND = ":9000";
-              BIND_NETWORK = "tcp";
-              METRICS_BIND = ":9001";
-              METRICS_BIND_NETWORK = "tcp";
-            };
-          };
+        instances."".settings = {
+          TARGET = "http://localhost:8080";
+          DIFFICULTY = 5;
+          USER_DEFINED_INSTANCE = true;
+        };
 
-          "unix-upstream" = {
-            group = "nginx";
-            settings.TARGET = "unix:///run/nginx/nginx.sock";
+        instances."tcp" = {
+          user = "anubis-tcp";
+          group = "anubis-tcp";
+          settings = {
+            TARGET = "http://localhost:8080";
+            BIND = "127.0.0.1:9000";
+            BIND_NETWORK = "tcp";
+            METRICS_BIND = "127.0.0.1:9001";
+            METRICS_BIND_NETWORK = "tcp";
           };
+        };
+      };
 
-          "botPolicy-default" = {
-            botPolicy = null;
-            settings.TARGET = "http://localhost:8080";
-          };
+      users.users.nginx.extraGroups = [ config.users.groups.anubis.name ];
+      services.nginx = {
+        enable = true;
+        recommendedProxySettings = true;
+        virtualHosts."basic.localhost".locations = {
+          "/".proxyPass = "http://unix:${config.services.anubis.instances."".settings.BIND}";
+          "/metrics".proxyPass = "http://unix:${config.services.anubis.instances."".settings.METRICS_BIND}";
+        };
+
+        virtualHosts."tcp.localhost".locations = {
+          "/".proxyPass = "http://${config.services.anubis.instances."tcp".settings.BIND}";
+          "/metrics".proxyPass = "http://${config.services.anubis.instances."tcp".settings.METRICS_BIND}";
+        };
 
-          "botPolicy-file" = {
-            settings = {
-              TARGET = "http://localhost:8080";
-              POLICY_FNAME = "/etc/anubis-botPolicy.json";
-            };
+        # emulate an upstream with nginx, listening on tcp and unix sockets.
+        virtualHosts."upstream.localhost" = {
+          default = true; # make nginx match this vhost for `localhost`
+          listen = [
+            { addr = "unix:/run/nginx/nginx.sock"; }
+            {
+              addr = "localhost";
+              port = 8080;
+            }
+          ];
+          locations."/" = {
+            tryFiles = "$uri $uri/index.html =404";
+            root = pkgs.runCommand "anubis-test-upstream" { } ''
+              mkdir $out
+              echo "it works" >> $out/index.html
+            '';
           };
         };
       };
+    };
 
-      # Empty json for testing
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
       environment.etc."anubis-botPolicy.json".text = lib.generators.toJSON { } {
         bots = [
           {
@@ -68,8 +118,73 @@
         ];
       };
 
+      services.anubis = {
+        defaultOptions = {
+          botPolicy = builtins.fromJSON legacyBotPolicyJSON;
+          settings = {
+            DIFFICULTY = 3;
+            USER_DEFINED_DEFAULT = true;
+          };
+        };
+
+        instances."".settings = {
+          TARGET = "http://localhost:8080";
+          DIFFICULTY = 5;
+          USER_DEFINED_INSTANCE = true;
+          BIND = "/run/anubis/anubis/anubis.sock";
+          METRICS_BIND = "/run/anubis/anubis/anubis-metrics.sock";
+        };
+
+        instances."tcp" = {
+          user = "anubis-tcp";
+          group = "anubis-tcp";
+          settings = {
+            TARGET = "http://localhost:8080";
+            BIND = "127.0.0.1:9000";
+            BIND_NETWORK = "tcp";
+            METRICS_BIND = "127.0.0.1:9001";
+            METRICS_BIND_NETWORK = "tcp";
+          };
+        };
+
+        instances."another-unix-listen" = {
+          settings = {
+            TARGET = "http://localhost:8080";
+            BIND = "/run/anubis/anubis-another-unix-listen/anubis.sock";
+            METRICS_BIND = "/run/anubis/anubis-another-unix-listen/anubis-metrics.sock";
+          };
+        };
+
+        instances."unix-upstream" = {
+          group = "nginx";
+          settings = {
+            BIND = "/run/anubis/anubis-unix-upstream/anubis.sock";
+            METRICS_BIND = "/run/anubis/anubis-unix-upstream/anubis-metrics.sock";
+            TARGET = "unix:///run/nginx/nginx.sock";
+          };
+        };
+
+        instances."botPolicy-default" = {
+          botPolicy = null;
+          settings = {
+            TARGET = "http://localhost:8080";
+            BIND = "/run/anubis/anubis-botPolicy-default/anubis.sock";
+            METRICS_BIND = "/run/anubis/anubis-botPolicy-default/anubis-metrics.sock";
+          };
+        };
+
+        instances."botPolicy-file" = {
+          settings = {
+            TARGET = "http://localhost:8080";
+            POLICY_FNAME = "/etc/anubis-botPolicy.json";
+            BIND = "/run/anubis/anubis-botPolicy-file/anubis.sock";
+            METRICS_BIND = "/run/anubis/anubis-botPolicy-file/anubis-metrics.sock";
+          };
+        };
+      };
+
       # support
-      users.users.nginx.extraGroups = [ config.services.anubis.defaultOptions.group ];
+      users.users.nginx.extraGroups = [ config.users.groups.anubis.name ];
       services.nginx = {
         enable = true;
         recommendedProxySettings = true;
@@ -79,12 +194,21 @@
         };
 
         virtualHosts."tcp.localhost".locations = {
-          "/".proxyPass = "http://localhost:9000";
-          "/metrics".proxyPass = "http://localhost:9001";
+          "/".proxyPass = "http://${config.services.anubis.instances."tcp".settings.BIND}";
+          "/metrics".proxyPass = "http://${config.services.anubis.instances."tcp".settings.METRICS_BIND}";
+        };
+
+        virtualHosts."another-unix-listen".locations = {
+          "/".proxyPass = "http://unix:${
+            config.services.anubis.instances."another-unix-listen".settings.BIND
+          }";
+          "/metrics".proxyPass = "http://unix:${
+            config.services.anubis.instances."another-unix-listen".settings.METRICS_BIND
+          }";
         };
 
         virtualHosts."unix.localhost".locations = {
-          "/".proxyPass = "http://unix:${config.services.anubis.instances.unix-upstream.settings.BIND}";
+          "/".proxyPass = "http://unix:${config.services.anubis.instances."unix-upstream".settings.BIND}";
         };
 
         # emulate an upstream with nginx, listening on tcp and unix sockets.
@@ -109,43 +233,61 @@
     };
 
   testScript = ''
-    for unit in ["nginx", "anubis", "anubis-tcp", "anubis-unix-upstream"]:
-      machine.wait_for_unit(unit + ".service")
+    with subtest("Legacy anubis service configuration: supports only a single RuntimeDirectory"):
+      for unit in ["nginx", "anubis", "anubis-tcp"]:
+        machineLegacy.wait_for_unit(unit + ".service")
+
+      machineLegacy.wait_for_open_unix_socket("/run/anubis/anubis.sock")
+      machineLegacy.wait_for_open_unix_socket("/run/anubis/anubis-metrics.sock")
+
+      # Default unix socket mode with 1 instance listening on unix sockets.
+      machineLegacy.succeed('curl -f http://localhost:8080 | grep "it works"')
+      machineLegacy.succeed('curl -f http://basic.localhost | grep "it works"')
+      machineLegacy.succeed('curl -f http://basic.localhost -H "User-Agent: Mozilla" | grep anubis')
+      machineLegacy.succeed('curl -f http://basic.localhost/metrics | grep anubis_challenges_issued')
+
+      # TCP mode.
+      machineLegacy.succeed('curl -f http://tcp.localhost -H "User-Agent: Mozilla" | grep anubis')
+      machineLegacy.succeed('curl -f http://tcp.localhost/metrics | grep anubis_challenges_issued')
+
+    with subtest("Dedicated RuntimeDirectory"):
+      for unit in ["nginx", "anubis", "anubis-another-unix-listen", "anubis-tcp", "anubis-unix-upstream"]:
+        machine.wait_for_unit(unit + ".service")
 
-    for port in [9000, 9001]:
-      machine.wait_for_open_port(port)
+      for port in [9000, 9001]:
+        machine.wait_for_open_port(port)
 
-    for instance in ["anubis", "anubis-unix-upstream"]:
-      machine.wait_for_open_unix_socket(f"/run/anubis/{instance}.sock")
-      machine.wait_for_open_unix_socket(f"/run/anubis/{instance}-metrics.sock")
+      machine.wait_for_open_unix_socket("/run/anubis/anubis/anubis.sock")
+      machine.wait_for_open_unix_socket("/run/anubis/anubis/anubis-metrics.sock")
+      for instance in ["another-unix-listen", "unix-upstream"]:
+        machine.wait_for_open_unix_socket(f"/run/anubis/anubis-{instance}/anubis.sock")
+        machine.wait_for_open_unix_socket(f"/run/anubis/anubis-{instance}/anubis-metrics.sock")
 
-    # Default unix socket mode
-    machine.succeed('curl -f http://basic.localhost | grep "it works"')
-    machine.succeed('curl -f http://basic.localhost -H "User-Agent: Mozilla" | grep anubis')
-    machine.succeed('curl -f http://basic.localhost/metrics | grep anubis_challenges_issued')
+      machine.succeed('curl -f http://basic.localhost | grep "it works"')
+      machine.succeed('curl -f http://basic.localhost -H "User-Agent: Mozilla" | grep anubis')
+      machine.succeed('curl -f http://basic.localhost/metrics | grep anubis_challenges_issued')
 
-    # TCP mode
-    machine.succeed('curl -f http://tcp.localhost -H "User-Agent: Mozilla" | grep anubis')
-    machine.succeed('curl -f http://tcp.localhost/metrics | grep anubis_challenges_issued')
+      machine.succeed('curl -f http://another-unix-listen.localhost -H "User-Agent: Mozilla" | grep anubis')
+      machine.succeed('curl -f http://another-unix-listen.localhost/metrics | grep anubis_challenges_issued')
 
-    # Upstream is a unix socket mode
-    machine.succeed('curl -f http://unix.localhost/index.html | grep "it works"')
+      # Upstream is a unix socket mode.
+      machine.succeed('curl -f http://unix.localhost/index.html | grep "it works"')
 
-    # Default user-defined environment variables
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "USER_DEFINED_DEFAULT"')
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "USER_DEFINED_DEFAULT"')
+      # Default user-defined environment variables.
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "USER_DEFINED_DEFAULT"')
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "USER_DEFINED_DEFAULT"')
 
-    # Instance-specific user-specified environment variables
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "USER_DEFINED_INSTANCE"')
-    machine.fail('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "USER_DEFINED_INSTANCE"')
+      # Instance-specific user-specified environment variables.
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "USER_DEFINED_INSTANCE"')
+      machine.fail('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "USER_DEFINED_INSTANCE"')
 
-    # Make sure defaults don't overwrite themselves
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "DIFFICULTY=5"')
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "DIFFICULTY=3"')
+      # Make sure defaults don't overwrite themselves.
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "DIFFICULTY=5"')
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "DIFFICULTY=3"')
 
-    # Check correct BotPolicy settings are applied
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "POLICY_FNAME=/nix/store"')
-    machine.fail('cat /run/current-system/etc/systemd/system/anubis-botPolicy-default.service | grep "POLICY_FNAME="')
-    machine.succeed('cat /run/current-system/etc/systemd/system/anubis-botPolicy-file.service | grep "POLICY_FNAME=/etc/anubis-botPolicy.json"')
+      # Check correct BotPolicy settings are applied
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "POLICY_FNAME=/nix/store"')
+      machine.fail('cat /run/current-system/etc/systemd/system/anubis-botPolicy-default.service | grep "POLICY_FNAME="')
+      machine.succeed('cat /run/current-system/etc/systemd/system/anubis-botPolicy-file.service | grep "POLICY_FNAME=/etc/anubis-botPolicy.json"')
   '';
 }
