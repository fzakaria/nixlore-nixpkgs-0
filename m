From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-exporters: fix dns when using systemd-resolved
Date: Mon, 28 Sep 2026 13:20:49 +0000
Message-ID: <567874.patch.746fc38c6c4a@nixpkgs.nixlore.dev>
In-Reply-To: <567874@nixpkgs.nixlore.dev>
References: <567874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567874/commits/746fc38c6c4a50d2ec1797c59e85c2082b7397aa
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/exporters.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 60322a3f6b70..6fe432dd8c53 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -379,7 +379,8 @@ let
           serviceConfig.RestrictAddressFamilies = [
             "AF_INET"
             "AF_INET6"
-          ];
+          ]
+          ++ lib.optionals config.services.resolved.enable [ "AF_UNIX" ];
           serviceConfig.RestrictNamespaces = true;
           serviceConfig.RestrictRealtime = true;
           serviceConfig.RestrictSUIDSGID = true;
