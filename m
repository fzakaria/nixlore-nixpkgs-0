From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/loki: remove no longer needed example config patching
Date: Tue, 02 Dec 2025 19:11:24 +0000
Message-ID: <467232.patch.f8b7edbed573@nixpkgs.nixlore.dev>
In-Reply-To: <467232@nixpkgs.nixlore.dev>
References: <467232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467232/commits/f8b7edbed573fe59ead295b3b5d12ff66e7af366
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved enable_multi_variant_queries to the correct config
section in v3.6.0.

(cherry picked from commit b8e7b088a2fe9d301242fa70db5e315bef43c167)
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
