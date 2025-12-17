From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/thanos: use RFC42 Prometheus options
Date: Wed, 17 Dec 2025 18:34:36 +0000
Message-ID: <471743.patch.90a6416ce56b@nixpkgs.nixlore.dev>
In-Reply-To: <471743@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743/commits/90a6416ce56bdd45583cc8dfd9b64857b46bb2a8
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/thanos.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
index 550e00040817..086cb9433408 100644
--- a/nixos/modules/services/monitoring/thanos.nix
+++ b/nixos/modules/services/monitoring/thanos.nix
@@ -814,13 +814,13 @@ in
         {
           assertion =
             !(
-              config.services.prometheus.globalConfig.external_labels == null
-              || config.services.prometheus.globalConfig.external_labels == { }
+              config.services.prometheus.settings.global.external_labels == null
+              || config.services.prometheus.settings.global.external_labels == { }
             );
           message =
             "services.thanos.sidecar requires uniquely identifying external labels "
             + "to be configured in the Prometheus server. "
-            + "Please set services.prometheus.globalConfig.external_labels.";
+            + "Please set services.prometheus.settings.global.external_labels.";
         }
       ];
       systemd.services.thanos-sidecar = {
