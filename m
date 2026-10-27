From: "Jorrit van der Heide" <jorrit+git@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gatus: drop CAP_NET_RAW, which ICMP checks don't use
Date: Tue, 27 Oct 2026 08:15:46 +0000
Message-ID: <579580.patch.89e228d9d0f6@nixpkgs.nixlore.dev>
In-Reply-To: <579580@nixpkgs.nixlore.dev>
References: <579580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579580/commits/89e228d9d0f6b6f0702b0928c628d9e6ea5539ef
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit granted CAP_NET_RAW for ICMP endpoints, but Gatus only opens
raw sockets when it runs as root (ShouldRunPingerAsPrivileged checks
the effective UID), and the unit is a DynamicUser. Otherwise it pings
through unprivileged ICMP sockets, which NixOS allows for every group
by default (net.ipv4.ping_group_range in network-interfaces.nix). With
ping_group_range closed, ICMP checks fail even with the capability.

So the capability was never used. Empty the bounding set, and add an
ICMP endpoint to the VM test.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/monitoring/gatus.nix |  7 ++++---
 nixos/tests/gatus.nix                       | 18 ++++++++++++++++++
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/gatus.nix b/nixos/modules/services/monitoring/gatus.nix
index 3251fa961f5f..44f55d576666 100644
--- a/nixos/modules/services/monitoring/gatus.nix
+++ b/nixos/modules/services/monitoring/gatus.nix
@@ -117,9 +117,10 @@ in
         StateDirectory = "gatus";
         SyslogIdentifier = "gatus";
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-        # see https://github.com/prometheus-community/pro-bing#linux
-        AmbientCapabilities = "CAP_NET_RAW";
-        CapabilityBoundingSet = "CAP_NET_RAW";
+        # As a non-root user, Gatus pings through unprivileged ICMP sockets,
+        # which need no CAP_NET_RAW. net.ipv4.ping_group_range allows them.
+        # See https://github.com/prometheus-community/pro-bing#linux
+        CapabilityBoundingSet = "";
         NoNewPrivileges = true;
       };
 
diff --git a/nixos/tests/gatus.nix b/nixos/tests/gatus.nix
index 8f679226f067..faa465d0a53f 100644
--- a/nixos/tests/gatus.nix
+++ b/nixos/tests/gatus.nix
@@ -22,13 +22,31 @@
                 "[STATUS] == 200"
               ];
             }
+            {
+              name = "ping";
+              url = "icmp://127.0.0.1";
+              interval = "1s";
+              conditions = [
+                "[CONNECTED] == true"
+              ];
+            }
           ];
         };
       };
     };
 
   testScript = ''
+    import datetime as dt
+    import json
+
     machine.wait_for_unit("gatus.service")
     machine.wait_until_succeeds("curl -s http://localhost:8080/metrics | grep go_info", timeout=60)
+
+    with subtest("ICMP checks work without CAP_NET_RAW"):
+      def ping_succeeded(_):
+        statuses = json.loads(machine.succeed("curl -sf http://localhost:8080/api/v1/endpoints/statuses"))
+        results = next((s["results"] for s in statuses if s["name"] == "ping"), [])
+        return len(results) > 0 and all(r["success"] for r in results)
+      retry(ping_succeeded, timeout=dt.timedelta(seconds=60))
   '';
 }
