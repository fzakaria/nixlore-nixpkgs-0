From: "cookiebaker444" <jerrysheng94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/56] nixos/grafana: fix dependencies of grafana-image-renderer.service
Date: Tue, 22 Jul 2025 00:23:18 +0000
Message-ID: <427276.patch.564e41e91d9c@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/564e41e91d9c321583d49fe704fae560798f59ce
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it depends on grafana
---
 nixos/modules/services/monitoring/grafana-image-renderer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
index 9ec6cc9d97ae..db5a4ab0f1a4 100644
--- a/nixos/modules/services/monitoring/grafana-image-renderer.nix
+++ b/nixos/modules/services/monitoring/grafana-image-renderer.nix
@@ -124,6 +124,8 @@ in
       callback_url = "http://${config.services.grafana.settings.server.http_addr}:${toString config.services.grafana.settings.server.http_port}";
     };
 
+    systemd.services.grafana.before = [ "grafana-image-renderer.service" ];
+
     services.grafana-image-renderer.chromium = lib.mkDefault pkgs.chromium;
 
     services.grafana-image-renderer.settings = {
