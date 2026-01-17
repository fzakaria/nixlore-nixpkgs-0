From: "Sylvester Roos" <sylvester@sylvesterroos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/immich: include DB port in Postgres DB_URL for unix socket
Date: Sat, 17 Jan 2026 15:27:23 +0000
Message-ID: <481056.patch.34990f95f837@nixpkgs.nixlore.dev>
In-Reply-To: <481056@nixpkgs.nixlore.dev>
References: <481056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481056/commits/34990f95f837687e21c7ba28b421a4e52ad2f74a
X-GitHub-Login: sylvesterroos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows configuring the port of the unix socket using the already
defined `port` option. This is useful when the main Postgres instance is
running on a non-standard port.
---
 nixos/modules/services/web-apps/immich.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index fc80faf73504..3199c2475115 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -377,7 +377,9 @@ in
       let
         postgresEnv =
           if isPostgresUnixSocket then
-            { DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}"; }
+            {
+              DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}&port=${toString cfg.database.port}";
+            }
           else
             {
               DB_HOSTNAME = cfg.database.host;
