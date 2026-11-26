From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.prometheus-exporters.nut: init
Date: Thu, 26 Nov 2026 23:01:12 +0000
Message-ID: <593896.patch.ca9d7893c502@nixpkgs.nixlore.dev>
In-Reply-To: <593896@nixpkgs.nixlore.dev>
References: <593896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593896/commits/ca9d7893c5025f921247e3250fe4bd2368ef0663
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 nixos/tests/prometheus-exporters.nix          | 46 ++++++++++++++++++-
 .../pr/prometheus-nut-exporter/package.nix    |  3 ++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 6383f1b54cfd..8aec9efa6a74 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1249,6 +1249,50 @@ let
           };
       };
 
+    nut =
+      { pkgs, ... }:
+      {
+        maintainers = [ lib.maintainers.booxter ];
+        exporterConfig = {
+          enable = true;
+        };
+        metricProvider = {
+          power.ups = {
+            enable = true;
+            upsmon.enable = false;
+            upsd.listen = [ { address = "127.0.0.1"; } ];
+            ups.test = {
+              driver = "dummy-ups";
+              port = "${pkgs.writeText "test-ups.dev" ''
+                battery.charge: 42
+                ups.status: OL
+              ''}";
+            };
+          };
+        };
+        exporterTest = ''
+          wait_for_unit("upsd.service")
+          wait_for_unit("upsdrv.service")
+          wait_for_unit("prometheus-nut-exporter.service")
+          wait_for_open_port(9199)
+          wait_until_succeeds(
+              "curl -sSf http://localhost:9199/ups_metrics | grep '^network_ups_tools_battery_charge 42$'"
+          )
+          succeed(
+              "curl -sSf http://localhost:9199/ups_metrics | grep '^network_ups_tools_ups_status{flag=\"OL\"} 1$'"
+          )
+
+          systemctl("stop upsd.service")
+          succeed(
+              "curl -sS --max-time 10 -o /dev/null -w '%{http_code}' http://localhost:9199/ups_metrics | grep '^500$'"
+          )
+          systemctl("start upsd.service")
+          wait_until_succeeds(
+              "curl -sSf http://localhost:9199/ups_metrics | grep '^network_ups_tools_battery_charge 42$'"
+          )
+        '';
+      };
+
     pgbouncer =
       { pkgs, lib, ... }:
       {
@@ -2164,7 +2208,7 @@ lib.mapAttrs (
         ${nodeName}.shutdown()
       '';
 
-      meta.maintainers = [ ];
+      meta.maintainers = testConfig.maintainers or [ ];
     }
   ))
 ) exporterTests
diff --git a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
index 6edc92ca6ee1..d59ab3baf9ad 100644
--- a/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nut-exporter/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGoModule rec {
@@ -17,6 +18,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-cMZ4GSal03LIZi7ESr/sQx8zLHNepOTZGEEsdvsNhec=";
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) nut; };
+
   meta = {
     description = "Prometheus exporter for Network UPS Tools";
     mainProgram = "nut_exporter";
