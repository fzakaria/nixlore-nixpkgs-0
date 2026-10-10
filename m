From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/nar-serve: add `maxConcurrency` and `metricsAddress` options
Date: Sat, 10 Oct 2026 20:30:09 +0000
Message-ID: <572590.patch.13395822f16c@nixpkgs.nixlore.dev>
In-Reply-To: <572590@nixpkgs.nixlore.dev>
References: <572590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572590/commits/13395822f16c9634ed66a3408e3c9f3e75cf1da8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maxConcurrency` bounds how many requests walk an archive at the same time,
which is what bounds the CPU use of the service. `metricsAddress` starts a
second listener that serves the Prometheus metrics of the instance.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01UtSRxzsgQhNzbA1i1AR8Qk
(cherry picked from commit a657c4bb83ec3b118adfa73ebf1e15450c9bd10c)
---
 .../modules/services/networking/nar-serve.nix | 30 +++++++++++++++++++
 nixos/tests/nar-serve.nix                     |  6 ++++
 2 files changed, 36 insertions(+)

diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
index 33bb692b5de8..207ee3168e96 100644
--- a/nixos/modules/services/networking/nar-serve.nix
+++ b/nixos/modules/services/networking/nar-serve.nix
@@ -53,6 +53,34 @@ in
           Useful to preview static websites where paths are absolute.
         '';
       };
+
+      maxConcurrency = mkOption {
+        type = types.ints.unsigned;
+        default = 0;
+        description = ''
+          How many requests can walk an archive at the same time.
+
+          Decompressing a NAR up to the wanted file is the whole cost of a
+          request, thus this is what bounds the CPU use of the service.
+          Requests over the limit wait for a free slot, they are not refused.
+
+          Zero does not limit anything.
+        '';
+      };
+
+      metricsAddress = mkOption {
+        type = types.str;
+        default = "";
+        example = "127.0.0.1:9464";
+        description = ''
+          Address to serve Prometheus metrics from, as `host:port`.
+
+          The metrics get their own listener, thus they can stay on an address
+          that is not the one the service answers the world from.
+
+          An empty string does not serve metrics.
+        '';
+      };
     };
   };
 
@@ -65,6 +93,8 @@ in
       environment.PORT = toString cfg.port;
       environment.NAR_CACHE_URL = cfg.cacheURL;
       environment.DOMAIN = cfg.domain;
+      environment.MAX_CONCURRENCY = toString cfg.maxConcurrency;
+      environment.METRICS_ADDR = cfg.metricsAddress;
 
       serviceConfig = {
         Restart = "always";
diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
index 867c8538b9f7..e2451cbff82f 100644
--- a/nixos/tests/nar-serve.nix
+++ b/nixos/tests/nar-serve.nix
@@ -16,6 +16,8 @@
           # https://cache.nixos.org
           cacheURL = "http://localhost/";
           domain = "example.com";
+          maxConcurrency = 2;
+          metricsAddress = "127.0.0.1:9464";
         };
         environment.systemPackages = [
           pkgs.hello
@@ -51,5 +53,9 @@
     server.succeed(
         'curl -o hello-subdomain -f -H "Host: {}.example.com" http://localhost:8383/bin/hello'.format(drvHash)
     )
+
+    # `metricsAddress` reports what the instance did, on its own listener
+    server.succeed("curl -sf -o metrics http://127.0.0.1:9464/metrics")
+    server.succeed("grep -q '^nar_serve_requests_total' metrics")
   '';
 }
