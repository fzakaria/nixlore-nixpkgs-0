From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/prometheus-exporters/fail2ban: test web auth
Date: Wed, 26 Aug 2026 11:50:05 +0000
Message-ID: <556710.patch.6077cbcbeef2@nixpkgs.nixlore.dev>
In-Reply-To: <556710@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710/commits/6077cbcbeef2e00874f6521749469c417216f775
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus-exporters.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 075ec023b109..1fd10192a3e6 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -472,11 +472,13 @@ let
       };
 
     fail2ban =
-      { ... }:
+      { pkgs, ... }:
       {
         exporterConfig = {
           enable = true;
           exitOnError = true;
+          username = "fail2ban-web";
+          passwordFile = pkgs.writeText "fail2ban-password" "hunter2";
         };
         metricProvider = {
           services.fail2ban.enable = true;
@@ -485,7 +487,9 @@ let
           wait_for_unit("fail2ban.service")
           wait_for_unit("prometheus-fail2ban-exporter.service")
           wait_for_open_port(9191)
-          succeed("curl -sSf http://localhost:9191/metrics | grep 'f2b_errors'")
+
+          fail("curl -sSf http://localhost:9191/metrics")
+          succeed("curl -sSf --user fail2ban-web:hunter2 http://localhost:9191/metrics | grep 'f2b_errors'")
         '';
       };
 
