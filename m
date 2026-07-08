From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/beszel-hub: fix "unknown command" for migration
Date: Wed, 08 Jul 2026 12:19:49 +0000
Message-ID: <539583.patch.9e0f254624b3@nixpkgs.nixlore.dev>
In-Reply-To: <539583@nixpkgs.nixlore.dev>
References: <539583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539583/commits/9e0f254624b39de52dc89bac625cda416b255368
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The beszel hub cli moved the subcommand `history-sync` to its subcomand
`migrate`. This PR reflects this change and fixes an `unknown command`
error when the subcommand is executed.
---
 nixos/modules/services/monitoring/beszel-hub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
index 8028d13c39d3..88bfddd255df 100644
--- a/nixos/modules/services/monitoring/beszel-hub.nix
+++ b/nixos/modules/services/monitoring/beszel-hub.nix
@@ -71,7 +71,7 @@ in
       serviceConfig = {
         ExecStartPre = [
           "${cfg.package}/bin/beszel-hub migrate up"
-          "${cfg.package}/bin/beszel-hub history-sync"
+          "${cfg.package}/bin/beszel-hub migrate history-sync"
         ];
         ExecStart = ''
           ${cfg.package}/bin/beszel-hub serve --http='${cfg.host}:${toString cfg.port}'
