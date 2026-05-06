From: "cookiebaker444" <jerrysheng94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] nixos/grafana: fix dependencies of grafana-image-renderer.service
Date: Wed, 06 May 2026 22:22:27 +0000
Message-ID: <517462.patch.969d140726c1@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/969d140726c15fddeca24bb9681bf28b37255262
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it depends on grafana
---
 nixos/modules/services/monitoring/grafana-image-renderer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
index aa43e38c621e..04a786f18064 100644
--- a/nixos/modules/services/monitoring/grafana-image-renderer.nix
+++ b/nixos/modules/services/monitoring/grafana-image-renderer.nix
@@ -202,6 +202,8 @@ in
       callback_url = "http://${config.services.grafana.settings.server.http_addr}:${toString config.services.grafana.settings.server.http_port}";
     };
 
+    systemd.services.grafana.before = [ "grafana-image-renderer.service" ];
+
     services.grafana-image-renderer.settings = {
       browser.timezone = lib.mkIf (config.time.timeZone != null) (lib.mkDefault config.time.timeZone);
     };
