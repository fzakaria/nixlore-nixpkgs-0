From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/loki: remove no longer needed example config patching
Date: Wed, 26 Nov 2025 17:45:07 +0000
Message-ID: <465320.patch.b8e7b088a2fe@nixpkgs.nixlore.dev>
In-Reply-To: <465320@nixpkgs.nixlore.dev>
References: <465320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465320/commits/b8e7b088a2fe9d301242fa70db5e315bef43c167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved enable_multi_variant_queries to the correct config
section in v3.6.0.
---
 nixos/tests/loki.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/tests/loki.nix b/nixos/tests/loki.nix
index 1c67b0e7f7f2..3b2e29e3443c 100644
--- a/nixos/tests/loki.nix
+++ b/nixos/tests/loki.nix
@@ -10,15 +10,7 @@
     {
       services.loki = {
         enable = true;
-
-        # FIXME: revert to original file when upstream fix released
-        #  https://github.com/grafana/loki/issues/16990
-        #  https://github.com/grafana/loki/issues/17736
-        # configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
-        configFile = pkgs.runCommand "patched-loki-cfg.yml" { } ''
-          substitute "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml" "$out" \
-            --replace-fail "enable_multi_variant_queries: true" ""
-        '';
+        configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
       };
       services.promtail = {
         enable = true;
